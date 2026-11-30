-- Leads vindas da marcação online: etiqueta "Reunião jurídica" e passagem a Ganho quando o pagamento é confirmado.
alter table public.leads add column if not exists tag text check (tag is null or length(tag) <= 40);

create or replace function public.booking_start(p_name text, p_email text, p_phone text, p_ip_hash text, p_token uuid default null)
returns uuid
language plpgsql security definer set search_path = public as $$
declare
  b public.bookings;
  lid uuid;
  em text := lower(trim(p_email));
begin
  if not (select enabled from public.booking_settings where id = 1) then
    raise exception 'As marcações online estão temporariamente indisponíveis.';
  end if;
  if length(trim(coalesce(p_name, ''))) < 2 then raise exception 'Indique o seu nome.'; end if;
  if em !~ '^[^@\s]+@[^@\s]+\.[^@\s]+$' then raise exception 'Indique um e-mail válido.'; end if;

  -- Continuar um rascunho já existente (o visitante voltou ao passo 1)
  if p_token is not null then
    select * into b from public.bookings where public_token = p_token for update;
    if found and b.status in ('rascunho', 'expirado', 'pendente') and b.email = em then
      update public.bookings set name = trim(p_name), phone = nullif(trim(p_phone), '') where id = b.id;
      return b.public_token;
    end if;
  end if;

  -- Limite contra abusos: no máximo 8 pedidos por hora a partir do mesmo endereço
  if p_ip_hash is not null and (select count(*) from public.bookings
      where client_ip_hash = p_ip_hash and created_at > now() - interval '1 hour') >= 8 then
    raise exception 'Demasiados pedidos. Tente novamente mais tarde.';
  end if;

  select id into lid from public.leads
  where lower(email) = em and client_id is null and stage not in ('ganho', 'perdido')
  order by created_at desc limit 1;

  if lid is null then
    insert into public.leads (name, email, phone, source, stage, notes, tag, created_by)
    values (trim(p_name), em, nullif(trim(p_phone), ''), 'site', 'novo', 'Pedido de marcação de consulta no site.', 'Reunião jurídica', null)
    returning id into lid;
  else
    -- Nunca reescreve dados existentes: só completa o que falta
    update public.leads set phone = coalesce(phone, nullif(trim(p_phone), '')), tag = coalesce(tag, 'Reunião jurídica') where id = lid;
  end if;

  insert into public.bookings (lead_id, name, email, phone, client_ip_hash)
  values (lid, trim(p_name), em, nullif(trim(p_phone), ''), p_ip_hash)
  returning * into b;

  insert into public.notes (lead_id, author_id, kind, body)
  values (lid, null, 'sistema', 'Iniciou uma marcação de consulta no site (' || b.reference || ').');
  return b.public_token;
end $$;

create or replace function public.booking_mark_paid(p_session text, p_payment_intent text, p_amount int)
returns setof public.bookings
language plpgsql security definer set search_path = public as $$
declare
  b public.bookings;
  when_txt text;
begin
  select * into b from public.bookings where stripe_session_id = p_session for update;
  if not found or b.status in ('pago', 'conflito') then return; end if;
  if p_amount is distinct from b.amount_cents then
    raise exception 'Valor pago (%) diferente do esperado (%) na marcação %', p_amount, b.amount_cents, b.reference;
  end if;

  begin
    update public.bookings set status = 'pago', paid_at = now(), stripe_payment_intent = p_payment_intent
    where id = b.id returning * into b;
  exception when exclusion_violation then
    -- Pagamento tardio e o horário entretanto foi para outra pessoa: o escritório tem de reagendar
    update public.bookings set status = 'conflito', paid_at = now(), stripe_payment_intent = p_payment_intent
    where id = b.id returning * into b;
  end;

  when_txt := to_char(b.starts_at at time zone 'Europe/Lisbon', 'DD/MM/YYYY "às" HH24:MI');
  if b.lead_id is not null then
    update public.leads set tag = coalesce(tag, 'Reunião jurídica') where id = b.lead_id;
    if b.status = 'pago' then
      -- Quem paga deixa de ser lead em aberto: passa a Ganho com o valor da consulta
      update public.leads set stage = 'ganho', estimated_value = b.amount_cents / 100.0
      where id = b.lead_id and stage in ('novo', 'contactado', 'reuniao');
    else
      update public.leads set stage = 'reuniao' where id = b.lead_id and stage in ('novo', 'contactado');
    end if;
    insert into public.notes (lead_id, author_id, kind, body)
    values (b.lead_id, null, 'sistema',
      case when b.status = 'pago'
        then 'Consulta paga e marcada (' || b.reference || '): ' || when_txt || ', ' || b.mode::text || '.'
        else 'Pagamento recebido (' || b.reference || ') mas o horário de ' || when_txt || ' já estava ocupado — reagendar com o cliente.'
      end);
  end if;
  return next b;
end $$;

-- Marcações já existentes
update public.leads l set tag = 'Reunião jurídica'
where l.tag is null and exists (select 1 from public.bookings b where b.lead_id = l.id);

update public.leads l set stage = 'ganho',
  estimated_value = (select b.amount_cents / 100.0 from public.bookings b where b.lead_id = l.id and b.status = 'pago' order by b.paid_at desc limit 1)
where l.stage in ('novo', 'contactado', 'reuniao') and l.client_id is null
  and exists (select 1 from public.bookings b where b.lead_id = l.id and b.status = 'pago');
