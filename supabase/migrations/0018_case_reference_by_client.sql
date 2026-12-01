-- Referência do caso = Nº do cliente + "-" + nº sequencial do caso nesse cliente (4 dígitos).
-- Ex.: cliente nº 1 → 1-0001, 1-0002; cliente nº 3 → 3-0001.
-- Se o nº do cliente mudar, as referências dos seus casos acompanham.

alter table public.cases add column if not exists client_seq int;

-- Casos existentes: numerados por cliente, pela data de abertura
update public.cases k set client_seq = n.rn
from (select id, row_number() over (partition by client_id order by opened_at, created_at) as rn from public.cases) n
where n.id = k.id;

alter table public.cases alter column client_seq set not null;
create unique index if not exists cases_client_seq_key on public.cases (client_id, client_seq);

create or replace function public.case_ref(p_client uuid, p_seq int) returns text
language sql stable security definer set search_path = public as $$
  select c.number::text || '-' || lpad(p_seq::text, 4, '0') from public.clients c where c.id = p_client
$$;

-- Atribui o próximo nº do caso no cliente (bloqueia o cliente para não haver números repetidos)
create or replace function public.case_next_seq(p_client uuid) returns int
language plpgsql security definer set search_path = public as $$
declare nxt int;
begin
  perform 1 from public.clients where id = p_client for update;
  select coalesce(max(client_seq), 0) + 1 into nxt from public.cases where client_id = p_client;
  return nxt;
end $$;

create or replace function public.case_before_insert() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  new.client_seq := public.case_next_seq(new.client_id);
  new.reference := public.case_ref(new.client_id, new.client_seq);
  if new.responsible_id is null then new.responsible_id := auth.uid(); end if;
  return new;
end $$;

-- Caso passa para outro cliente: novo nº nesse cliente. A referência nunca é editada à mão.
create or replace function public.case_before_update_ref() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  if new.client_id is distinct from old.client_id then
    new.client_seq := public.case_next_seq(new.client_id);
  else
    new.client_seq := old.client_seq;
  end if;
  new.reference := public.case_ref(new.client_id, new.client_seq);
  return new;
end $$;
drop trigger if exists cases_before_update_ref on public.cases;
create trigger cases_before_update_ref before update of client_id, reference, client_seq on public.cases
  for each row execute function public.case_before_update_ref();

-- Nº do cliente alterado: atualiza as referências dos casos desse cliente
create or replace function public.clients_sync_case_refs() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  if new.number is distinct from old.number then
    update public.cases set reference = public.case_ref(client_id, client_seq) where client_id = new.id;
  end if;
  return null;
end $$;
drop trigger if exists clients_sync_case_refs on public.clients;
create trigger clients_sync_case_refs after update of number on public.clients
  for each row execute function public.clients_sync_case_refs();

-- Aplica o novo formato aos casos existentes
update public.cases set reference = public.case_ref(client_id, client_seq);

revoke execute on function public.case_ref(uuid, int), public.case_next_seq(uuid),
  public.case_before_update_ref(), public.clients_sync_case_refs() from public, anon, authenticated;
