-- Consulta cancelada pelo escritório: a lead passa a "Perdido" no Kanban (se não tiver outra consulta paga ativa).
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
    update public.leads set stage = 'perdido', lost_reason = 'Consulta ' || b.reference || ' cancelada pelo escritório'
    where id = b.lead_id and client_id is null and stage in ('novo', 'contactado', 'reuniao', 'ganho')
      and not exists (select 1 from public.bookings o where o.lead_id = b.lead_id and o.id <> b.id and o.status in ('pago', 'conflito'));
  end if;
  return next b;
end $$;

-- Cancelamentos já feitos pela equipa em consultas pagas
update public.leads l set stage = 'perdido', lost_reason = coalesce(l.lost_reason, 'Consulta cancelada pelo escritório')
where l.client_id is null and l.stage in ('novo', 'contactado', 'reuniao', 'ganho')
  and exists (select 1 from public.bookings b where b.lead_id = l.id and b.status = 'cancelado' and b.paid_at is not null)
  and not exists (select 1 from public.bookings o where o.lead_id = l.id and o.status in ('pago', 'conflito'));
