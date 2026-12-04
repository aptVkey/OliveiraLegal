-- Notas de honorários: página online com acompanhamento de leitura e pagamento por Stripe
-- • Cada nota tem um link secreto (/nota/<token>) para o cliente ver, descarregar o PDF e pagar.
-- • Regista-se: abertura do e-mail (indicativo), visitas à página, tempo de leitura, % de scroll,
--   dispositivo, local aproximado (cidade/país, sem guardar o IP), descargas do PDF e pagamento.
-- • O lado público só usa funções reservadas ao servidor (service_role); a equipa lê pela RLS.

alter table public.invoices
  add column if not exists public_token text unique
    default (replace(gen_random_uuid()::text, '-', '') || replace(gen_random_uuid()::text, '-', '')),
  add column if not exists paid_at timestamptz,
  add column if not exists paid_amount numeric(12,2),
  add column if not exists stripe_session_id text,
  add column if not exists stripe_payment_intent text;
update public.invoices set public_token = replace(gen_random_uuid()::text, '-', '') || replace(gen_random_uuid()::text, '-', '')
  where public_token is null;
alter table public.invoices alter column public_token set not null;

-- ── Visitas à página da nota ─────────────────────────────────────────────
create table if not exists public.fee_note_views (
  id             uuid primary key default gen_random_uuid(),
  invoice_id     uuid not null references public.invoices (id) on delete cascade,
  started_at     timestamptz not null default now(),
  last_seen_at   timestamptz not null default now(),
  active_seconds int not null default 0 check (active_seconds >= 0),
  max_scroll     int not null default 0 check (max_scroll between 0 and 100),
  origin         text,   -- email, pdf ou link
  device         text,   -- Computador, Telemóvel, Tablet
  browser        text,
  os             text,
  city           text,
  country        text
);
create index if not exists fee_note_views_invoice_idx on public.fee_note_views (invoice_id, started_at desc);

-- ── Acontecimentos (linha do tempo) ──────────────────────────────────────
create table if not exists public.fee_note_events (
  id         bigint generated always as identity primary key,
  invoice_id uuid not null references public.invoices (id) on delete cascade,
  view_id    uuid references public.fee_note_views (id) on delete set null,
  kind       text not null check (kind in ('enviada', 'email_aberto', 'visualizada', 'pdf_descarregado', 'pagamento_iniciado', 'paga')),
  origin     text,
  at         timestamptz not null default now()
);
create index if not exists fee_note_events_invoice_idx on public.fee_note_events (invoice_id, at desc);

alter table public.fee_note_views enable row level security;
alter table public.fee_note_events enable row level security;
drop policy if exists "ver visitas da nota" on public.fee_note_views;
drop policy if exists "ver eventos da nota" on public.fee_note_events;
create policy "ver visitas da nota" on public.fee_note_views for select to authenticated using (public.is_manager());
create policy "ver eventos da nota" on public.fee_note_events for select to authenticated using (public.is_manager());
revoke all on public.fee_note_views, public.fee_note_events from anon, authenticated;
grant select on public.fee_note_views, public.fee_note_events to authenticated;

-- Texto curto e limpo (vem do browser)
create or replace function public._fn_txt(p text, n int) returns text
language sql immutable as $$ select nullif(left(regexp_replace(coalesce(p, ''), '[[:cntrl:]]', '', 'g'), n), '') $$;

-- ── Funções do lado público (só o servidor as chama) ─────────────────────
-- Dados da nota para a página online e o PDF
create or replace function public.fee_note_public(p_token text) returns jsonb
language sql stable security definer set search_path = public as $$
  select jsonb_build_object(
    'id', i.id, 'number', i.number, 'status', i.status, 'total', i.total, 'vat_rate', i.vat_rate, 'notes', i.notes,
    'created_at', i.created_at, 'sent_at', i.sent_at, 'sent_to', i.sent_to, 'paid_at', i.paid_at, 'paid_amount', i.paid_amount,
    'public_token', i.public_token,
    'client', jsonb_build_object('id', c.id, 'name', c.name, 'nif', c.nif, 'address', c.address, 'email', c.email),
    'template', (select to_jsonb(b) - 'id' - 'updated_at' from public.billing_template b where b.id = 1),
    'entries', coalesce((
      select jsonb_agg(jsonb_build_object(
        'minutes', e.minutes, 'amount', e.amount, 'billable', e.billable, 'case_id', e.case_id, 'task_id', e.task_id,
        'case_reference', k.reference, 'case_title', k.title, 'task_title', t.title) order by e.started_at, e.id)
      from public.time_entries e
      left join public.cases k on k.id = e.case_id
      left join public.tasks t on t.id = e.task_id
      where e.invoice_id = i.id), '[]'::jsonb))
  from public.invoices i join public.clients c on c.id = i.client_id
  where length(p_token) >= 40 and i.public_token = p_token
$$;

-- Início de uma visita (chamado pelo browser depois de a página abrir: os robôs dos e-mails não contam)
create or replace function public.fee_note_view_start(p_token text, p_origin text, p_device text, p_browser text, p_os text, p_city text, p_country text)
returns uuid
language plpgsql security definer set search_path = public as $$
declare inv uuid; v uuid;
begin
  select id into inv from public.invoices where length(p_token) >= 40 and public_token = p_token;
  if inv is null then return null; end if;
  if (select count(*) from public.fee_note_views where invoice_id = inv) >= 500 then return null; end if;
  insert into public.fee_note_views (invoice_id, origin, device, browser, os, city, country)
  values (inv, public._fn_txt(p_origin, 20), public._fn_txt(p_device, 30), public._fn_txt(p_browser, 40),
          public._fn_txt(p_os, 40), public._fn_txt(p_city, 80), public._fn_txt(p_country, 4))
  returning id into v;
  insert into public.fee_note_events (invoice_id, view_id, kind, origin) values (inv, v, 'visualizada', public._fn_txt(p_origin, 20));
  return v;
end $$;

-- Tempo de leitura (no máx. 30 s por envio) e scroll máximo
create or replace function public.fee_note_heartbeat(p_token text, p_view uuid, p_seconds int, p_scroll int) returns void
language sql security definer set search_path = public as $$
  update public.fee_note_views v set
    active_seconds = least(v.active_seconds + least(greatest(coalesce(p_seconds, 0), 0), 30), 86400),
    max_scroll     = greatest(v.max_scroll, least(greatest(coalesce(p_scroll, 0), 0), 100)),
    last_seen_at   = now()
  from public.invoices i
  where v.id = p_view and i.id = v.invoice_id and length(p_token) >= 40 and i.public_token = p_token
    and v.last_seen_at > now() - interval '12 hours'
$$;

-- E-mail aberto (imagem do e-mail), PDF descarregado, pagamento iniciado
create or replace function public.fee_note_event(p_token text, p_kind text, p_view uuid, p_origin text) returns uuid
language plpgsql security definer set search_path = public as $$
declare inv uuid;
begin
  if p_kind not in ('email_aberto', 'pdf_descarregado', 'pagamento_iniciado') then return null; end if;
  select id into inv from public.invoices where length(p_token) >= 40 and public_token = p_token;
  if inv is null then return null; end if;
  if (select count(*) from public.fee_note_events where invoice_id = inv) >= 2000 then return inv; end if;
  -- A abertura do e-mail conta uma vez por hora (os programas de e-mail voltam a pedir a imagem)
  if p_kind = 'email_aberto' and exists (select 1 from public.fee_note_events
      where invoice_id = inv and kind = 'email_aberto' and at > now() - interval '1 hour') then return inv; end if;
  insert into public.fee_note_events (invoice_id, view_id, kind, origin)
  values (inv, (select id from public.fee_note_views where id = p_view and invoice_id = inv), p_kind, public._fn_txt(p_origin, 20));
  return inv;
end $$;

-- Pagamento confirmado pelo webhook do Stripe
create or replace function public.fee_note_mark_paid(p_invoice uuid, p_session text, p_payment_intent text, p_amount int) returns boolean
language plpgsql security definer set search_path = public as $$
begin
  update public.invoices set paid_at = now(), paid_amount = round(coalesce(p_amount, 0) / 100.0, 2),
    stripe_session_id = p_session, stripe_payment_intent = p_payment_intent
  where id = p_invoice and paid_at is null;
  if not found then return false; end if;
  insert into public.fee_note_events (invoice_id, kind, origin) values (p_invoice, 'paga', 'stripe');
  return true;
end $$;

-- Registo do envio (agora também na linha do tempo)
create or replace function public.mark_fee_note_sent(p_invoice uuid, p_to text) returns void
language plpgsql security definer set search_path = public as $$
begin
  if not public.is_manager() then raise exception 'Sem permissão para faturar'; end if;
  update public.invoices set sent_at = now(), sent_to = p_to where id = p_invoice and status <> 'anulada';
  if found then insert into public.fee_note_events (invoice_id, kind, origin) values (p_invoice, 'enviada', 'email'); end if;
end $$;

-- Uma nota já paga não pode ser anulada
create or replace function public.cancel_pre_invoice(p_invoice uuid) returns void
language plpgsql security definer set search_path = public as $$
begin
  if not public.is_manager() then raise exception 'Sem permissão para faturar'; end if;
  if (select status from public.invoices where id = p_invoice) = 'emitida' then
    raise exception 'Uma nota com fatura emitida não pode ser anulada aqui';
  end if;
  if (select paid_at from public.invoices where id = p_invoice) is not null then
    raise exception 'Esta nota já foi paga online: não pode ser anulada';
  end if;
  update public.time_entries set status = 'por_faturar', invoice_id = null where invoice_id = p_invoice;
  update public.invoices set status = 'anulada' where id = p_invoice;
end $$;

revoke execute on function public.fee_note_public(text), public.fee_note_view_start(text, text, text, text, text, text, text),
  public.fee_note_heartbeat(text, uuid, int, int), public.fee_note_event(text, text, uuid, text),
  public.fee_note_mark_paid(uuid, text, text, int), public._fn_txt(text, int)
  from public, anon, authenticated;
grant execute on function public.fee_note_public(text), public.fee_note_view_start(text, text, text, text, text, text, text),
  public.fee_note_heartbeat(text, uuid, int, int), public.fee_note_event(text, text, uuid, text),
  public.fee_note_mark_paid(uuid, text, text, int), public._fn_txt(text, int)
  to service_role;
