-- Nº de cliente editável: depois de um nº ser alterado à mão, o próximo nº automático
-- continua a seguir o maior existente (evita repetir um nº já usado).
create or replace function public.clients_sync_number_seq() returns trigger
language plpgsql security definer set search_path = public as $$
declare
  seq text := pg_get_serial_sequence('public.clients', 'number');
  top int;
begin
  select max(number) into top from public.clients;
  if seq is not null and top is not null then
    perform setval(seq, greatest(top, (select last_value from pg_sequences where schemaname || '.' || sequencename = seq)::int), true);
  end if;
  return null;
end $$;

drop trigger if exists clients_number_seq on public.clients;
create trigger clients_number_seq after insert or update of number on public.clients
  for each statement execute function public.clients_sync_number_seq();

revoke execute on function public.clients_sync_number_seq() from public, anon, authenticated;
