-- Cancelar uma consulta paga reembolsa automaticamente (Stripe) e avisa o cliente por e-mail.
alter table public.bookings add column if not exists refund_id text;
alter table public.bookings add column if not exists refunded_at timestamptz;

-- Cancelamento feito pelo servidor (depois do reembolso). Devolve a marcação só na primeira vez que fica cancelada.
create or replace function public.booking_cancel_by(p_id uuid, p_by uuid)
returns setof public.bookings
language plpgsql security definer set search_path = public as $$
declare b public.bookings;
begin
  select * into b from public.bookings where id = p_id for update;
  if not found then raise exception 'Marcação não encontrada'; end if;
  if b.status = 'cancelado' then return; end if;
  update public.bookings set status = 'cancelado', cancelled_at = now(), cancelled_by = p_by
  where id = p_id returning * into b;
  if b.lead_id is not null then
    insert into public.notes (lead_id, author_id, kind, body)
    values (b.lead_id, p_by, 'sistema', 'Marcação ' || b.reference || ' cancelada pela equipa.');
  end if;
  return next b;
end $$;

-- Regista o reembolso (idempotente)
create or replace function public.booking_record_refund(p_id uuid, p_refund text)
returns void
language plpgsql security definer set search_path = public as $$
declare b public.bookings;
begin
  select * into b from public.bookings where id = p_id for update;
  if not found or b.refunded_at is not null then return; end if;
  update public.bookings set refund_id = p_refund, refunded_at = now() where id = p_id;
  if b.lead_id is not null then
    insert into public.notes (lead_id, author_id, kind, body)
    values (b.lead_id, null, 'sistema',
      'Reembolso de ' || to_char(b.amount_cents / 100.0, 'FM999990D00') || ' € emitido ao cliente (' || b.reference || ').');
  end if;
end $$;

-- Dados para o e-mail de cancelamento
create or replace function public.booking_cancel_context(p_id uuid) returns jsonb
language sql stable security definer set search_path = public as $$
  select jsonb_build_object(
    'id', b.id, 'reference', b.reference, 'name', b.name, 'email', b.email,
    'mode', b.mode, 'area', a.name, 'startsAt', b.starts_at, 'endsAt', b.ends_at,
    'amountCents', b.amount_cents, 'currency', b.currency,
    'refunded', b.refunded_at is not null, 'paid', b.paid_at is not null,
    'notifyEmail', s.notify_email)
  from public.bookings b
  cross join public.booking_settings s
  left join public.practice_areas a on a.id = b.area_id
  where b.id = p_id and s.id = 1 and b.status = 'cancelado';
$$;

-- Só o servidor cancela (para o reembolso nunca ser contornado); a equipa deixa de chamar booking_cancel diretamente
revoke execute on function public.booking_cancel_by(uuid, uuid), public.booking_record_refund(uuid, text),
  public.booking_cancel_context(uuid) from public, anon, authenticated, service_role;
grant execute on function public.booking_cancel_by(uuid, uuid), public.booking_record_refund(uuid, text),
  public.booking_cancel_context(uuid) to service_role;
revoke execute on function public.booking_cancel(uuid) from public, anon, authenticated, service_role;
