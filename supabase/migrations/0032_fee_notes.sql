-- Notas de honorários
-- • A nota é criada escolhendo o cliente, os casos e as tarefas a incluir.
-- • Entram as horas faturáveis e as não faturáveis (estas a 0 €, mas com o tempo visível).
-- • O que não for escolhido continua "por faturar" para uma nota seguinte.
-- • Um modelo único (texto do PDF e do e-mail) configurado na Faturação.

-- ── Nota: IVA fixado na criação e registo do envio ao cliente ────────────
alter table public.invoices
  add column if not exists vat_rate numeric(5,2) not null default 0 check (vat_rate between 0 and 100),
  add column if not exists sent_at  timestamptz,
  add column if not exists sent_to  text;

-- ── Modelo da nota (PDF) e do e-mail ao cliente ─────────────────────────
create table if not exists public.billing_template (
  id             int primary key default 1 check (id = 1),
  office_details text not null default E'Margarida A. Oliveira\nAdvogada\nAlbufeira, Algarve',
  intro_text     text not null default 'Serviços jurídicos prestados no âmbito dos processos abaixo indicados.',
  footer_text    text not null default E'Pagamento por transferência bancária, indicando o número desta nota.\nIBAN: ',
  vat_rate       numeric(5,2) not null default 23 check (vat_rate between 0 and 100),
  email_subject  text not null default 'Nota de honorários {numero}',
  email_body     text not null default E'Exmo(a). Sr(a). {cliente},\n\nEnvio em anexo a nota de honorários {numero}, no valor de {total}, referente a: {casos}.\n\nFico ao dispor para qualquer esclarecimento.\n\nCom os melhores cumprimentos,\nMargarida A. Oliveira',
  reply_to       text check (reply_to is null or reply_to ~ '^[^@\s]+@[^@\s]+\.[^@\s]+$'),
  bcc            text check (bcc is null or bcc ~ '^[^@\s]+@[^@\s]+\.[^@\s]+$'),
  updated_at     timestamptz not null default now()
);
insert into public.billing_template default values on conflict (id) do nothing;

alter table public.billing_template enable row level security;
drop policy if exists "ver modelo da nota" on public.billing_template;
drop policy if exists "editar modelo da nota" on public.billing_template;
create policy "ver modelo da nota" on public.billing_template for select to authenticated using (public.is_manager());
create policy "editar modelo da nota" on public.billing_template for update to authenticated
  using (public.is_manager()) with check (public.is_manager());
revoke all on public.billing_template from anon;
grant select, update on public.billing_template to authenticated;

-- ── Tempo por faturar, por caso e tarefa (faturável e não faturável) ────
create or replace view public.unbilled_by_task with (security_invoker = true) as
select k.client_id, e.case_id, k.reference as case_reference, k.title as case_title,
  e.task_id, t.reference as task_reference, t.title as task_title,
  count(*)::int                                                  as entries,
  coalesce(sum(e.minutes), 0)::int                               as minutes,
  coalesce(sum(e.minutes) filter (where e.billable), 0)::int     as billable_minutes,
  coalesce(sum(e.amount), 0)                                     as amount
from public.time_entries e
join public.cases k on k.id = e.case_id
left join public.tasks t on t.id = e.task_id
where e.status = 'por_faturar' and e.ended_at is not null
group by k.client_id, e.case_id, k.reference, k.title, e.task_id, t.reference, t.title;

revoke all on public.unbilled_by_task from anon;
grant select on public.unbilled_by_task to authenticated;

-- ── Criar a nota com as tarefas escolhidas ───────────────────────────────
-- p_tasks: tarefas incluídas; p_cases: casos cujo tempo sem tarefa ("Outros serviços") é incluído
create or replace function public.create_fee_note(p_client uuid, p_tasks uuid[], p_cases uuid[], p_notes text default null)
returns uuid
language plpgsql security definer set search_path = public as $$
declare
  inv uuid;
  tot numeric;
  n   int;
  vat numeric;
begin
  if not public.is_manager() then raise exception 'Sem permissão para faturar'; end if;
  select vat_rate into vat from public.billing_template where id = 1;

  insert into public.invoices (client_id, number, notes, vat_rate)
  values (p_client, 'NH-' || to_char(current_date, 'YYYY') || '-' || lpad(nextval('public.invoice_seq')::text, 4, '0'),
          nullif(trim(p_notes), ''), coalesce(vat, 0))
  returning id into inv;

  update public.time_entries e set status = 'faturado', invoice_id = inv
  from public.cases k
  where k.id = e.case_id and k.client_id = p_client
    and e.status = 'por_faturar' and e.ended_at is not null
    and ((e.task_id is not null and e.task_id = any (coalesce(p_tasks, '{}')))
      or (e.task_id is null and e.case_id = any (coalesce(p_cases, '{}'))));
  get diagnostics n = row_count;
  if n = 0 then raise exception 'Escolha pelo menos uma tarefa com tempo por faturar'; end if;

  select coalesce(sum(amount), 0) into tot from public.time_entries where invoice_id = inv;
  update public.invoices set total = tot where id = inv;
  return inv;
end $$;

-- Registo do envio ao cliente (só quem fatura)
create or replace function public.mark_fee_note_sent(p_invoice uuid, p_to text) returns void
language plpgsql security definer set search_path = public as $$
begin
  if not public.is_manager() then raise exception 'Sem permissão para faturar'; end if;
  update public.invoices set sent_at = now(), sent_to = p_to where id = p_invoice and status <> 'anulada';
end $$;

revoke execute on function public.create_fee_note(uuid, uuid[], uuid[], text), public.mark_fee_note_sent(uuid, text) from public, anon;
grant execute on function public.create_fee_note(uuid, uuid[], uuid[], text), public.mark_fee_note_sent(uuid, text) to authenticated;
