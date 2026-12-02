-- Referência da tarefa = Ref. do caso + "-" + nº da tarefa nesse caso (4 dígitos).
-- Ex.: caso 2-0001 → tarefas 2-0001-0001, 2-0001-0002. Tarefas internas (sem caso): INT-0001.
-- O nº da tarefa pode ser alterado por quem edita a tarefa; a Ref. acompanha o caso.

alter table public.tasks add column if not exists seq int;
alter table public.tasks add column if not exists reference text;

-- Tarefas existentes: numeradas por caso, pela data de criação
update public.tasks t set seq = n.rn
from (select id, row_number() over (partition by case_id order by created_at, id) as rn from public.tasks) n
where n.id = t.id;

alter table public.tasks alter column seq set not null;
alter table public.tasks drop constraint if exists tasks_seq_range;
alter table public.tasks add constraint tasks_seq_range check (seq between 1 and 9999);
create unique index if not exists tasks_case_seq_key on public.tasks (case_id, seq) where case_id is not null;
create unique index if not exists tasks_internal_seq_key on public.tasks (seq) where case_id is null;

create or replace function public.task_ref(p_case uuid, p_seq int) returns text
language sql stable security definer set search_path = public as $$
  select coalesce((select k.reference from public.cases k where k.id = p_case), 'INT') || '-' || lpad(p_seq::text, 4, '0')
$$;

-- Próximo nº livre no caso (ou nas internas), com bloqueio para não haver repetidos
create or replace function public.task_next_seq(p_case uuid) returns int
language plpgsql security definer set search_path = public as $$
declare nxt int;
begin
  if p_case is null then
    perform pg_advisory_xact_lock(hashtext('tasks_internal_seq'));
  else
    perform 1 from public.cases where id = p_case for update;
  end if;
  select coalesce(max(seq), 0) + 1 into nxt from public.tasks where case_id is not distinct from p_case;
  return nxt;
end $$;

create or replace function public.task_before_insert_ref() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  new.seq := public.task_next_seq(new.case_id);
  new.reference := public.task_ref(new.case_id, new.seq);
  return new;
end $$;
drop trigger if exists tasks_before_insert_ref on public.tasks;
create trigger tasks_before_insert_ref before insert on public.tasks
  for each row execute function public.task_before_insert_ref();

-- Mudou de caso sem escolher nº: recebe o próximo livre no novo caso. A Ref. é sempre recalculada.
create or replace function public.task_before_update_ref() returns trigger
language plpgsql security definer set search_path = public as $$
declare edited boolean := new.seq is distinct from old.seq;
begin
  if new.case_id is distinct from old.case_id and not edited then
    new.seq := public.task_next_seq(new.case_id);
  elsif not edited then
    new.seq := old.seq;
  end if;
  new.reference := public.task_ref(new.case_id, new.seq);
  return new;
end $$;
drop trigger if exists tasks_before_update_ref on public.tasks;
create trigger tasks_before_update_ref before update of case_id, seq, reference on public.tasks
  for each row execute function public.task_before_update_ref();

-- A Ref. do caso mudou (nº do cliente, nº do caso ou outro cliente): as tarefas acompanham
create or replace function public.cases_sync_task_refs() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  update public.tasks set reference = public.task_ref(case_id, seq) where case_id = new.id;
  return null;
end $$;
drop trigger if exists cases_sync_task_refs on public.cases;
create trigger cases_sync_task_refs after update on public.cases
  for each row when (old.reference is distinct from new.reference)
  execute function public.cases_sync_task_refs();

-- Aplica às tarefas existentes
update public.tasks set reference = public.task_ref(case_id, seq);
alter table public.tasks alter column reference set not null;

revoke execute on function public.task_ref(uuid, int), public.task_next_seq(uuid), public.task_before_insert_ref(),
  public.task_before_update_ref(), public.cases_sync_task_refs() from public, anon, authenticated;
