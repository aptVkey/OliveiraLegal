-- Permite ao sócio editar o nº do caso (os 4 dígitos depois do nº do cliente na Ref.).
-- O nº do cliente continua a vir do cliente; a Ref. é sempre recalculada.

alter table public.cases drop constraint if exists cases_client_seq_range;
alter table public.cases add constraint cases_client_seq_range check (client_seq between 1 and 9999);

create or replace function public.case_before_update_ref() returns trigger
language plpgsql security definer set search_path = public as $$
declare
  socio boolean := coalesce(public.current_role() = 'socio', false);
  edited boolean := new.client_seq is distinct from old.client_seq;
begin
  if edited and not socio then
    raise exception 'Só um sócio pode alterar o nº do caso.' using errcode = '42501';
  end if;
  if new.client_id is distinct from old.client_id and not edited then
    new.client_seq := public.case_next_seq(new.client_id); -- mudou de cliente: próximo nº livre
  elsif not edited then
    new.client_seq := old.client_seq;
  end if;
  new.reference := public.case_ref(new.client_id, new.client_seq);
  return new;
end $$;

revoke execute on function public.case_before_update_ref() from public, anon, authenticated;
