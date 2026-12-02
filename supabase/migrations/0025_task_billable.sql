-- Tarefas faturáveis ou não faturáveis.
-- O tempo registado numa tarefa não faturável é sempre não faturável.
-- Ao mudar a tarefa, o tempo ainda por faturar dessa tarefa acompanha (o já faturado não muda).

alter table public.tasks add column if not exists billable boolean not null default true;

create or replace function public.time_entry_before_write() returns trigger
language plpgsql security definer set search_path = public as $$
declare
  inc int;
  raw numeric;
  task_case uuid;
  task_billable boolean;
  mgr boolean := public.is_manager();
begin
  -- Importação do dataLEX (só dentro de public.datalex_import, que exige sócio)
  if tg_op = 'INSERT' and coalesce(current_setting('app.datalex_import', true), '') = 'on'
     and public.current_role() = 'socio' then
    new.cost_rate := coalesce((select cost_rate from public.profiles where id = new.member_id), 0);
    new.paused_at := null;
    if new.case_id is null and new.billable then new.billable := false; end if;
    return new;
  end if;

  if tg_op = 'INSERT' then
    if new.member_id is null then new.member_id := auth.uid(); end if;
    if auth.uid() is not null and new.member_id <> auth.uid() and not mgr then
      raise exception 'Só pode registar tempo em seu nome';
    end if;
    new.rate := public.resolve_rate(new.member_id);
    new.cost_rate := coalesce((select cost_rate from public.profiles where id = new.member_id), 0);
    new.status := 'por_faturar';
    new.invoice_id := null;
  else
    if new.member_id <> old.member_id then
      raise exception 'Não é possível mudar o membro de um registo';
    end if;
    if auth.uid() is not null and not mgr then
      if old.status = 'faturado' then raise exception 'Registo já faturado: não pode ser alterado'; end if;
      new.rate := old.rate;
      new.cost_rate := old.cost_rate;
      new.status := old.status;
      new.invoice_id := old.invoice_id;
    end if;
  end if;

  -- Um registo terminado não fica em pausa
  if new.ended_at is not null then new.paused_at := null; end if;

  -- O tempo de uma tarefa conta sempre para o caso dessa tarefa,
  -- e o tempo de uma tarefa não faturável nunca é faturável
  if new.task_id is not null then
    select case_id, billable into task_case, task_billable from public.tasks where id = new.task_id;
    if task_case is not null then new.case_id := task_case; end if;
    if task_billable is false then new.billable := false; end if;
  end if;

  if new.case_id is null and new.billable then
    raise exception 'Horas faturáveis têm de estar associadas a um caso';
  end if;

  if new.ended_at is not null and (tg_op = 'INSERT'
      or new.ended_at is distinct from old.ended_at or new.started_at is distinct from old.started_at
      or new.paused_seconds is distinct from old.paused_seconds) then
    select time_increment into inc from public.office_settings where id = 1;
    raw := greatest(0, extract(epoch from (new.ended_at - new.started_at)) - new.paused_seconds) / 60.0;
    new.minutes := greatest(inc, ceil(raw / inc) * inc)::int;
  end if;
  return new;
end $$;

create or replace function public.tasks_sync_billable() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  if new.billable is distinct from old.billable then
    update public.time_entries
       set billable = new.billable and case_id is not null
     where task_id = new.id and status = 'por_faturar';
  end if;
  return null;
end $$;
drop trigger if exists tasks_sync_billable on public.tasks;
create trigger tasks_sync_billable after update of billable on public.tasks
  for each row execute function public.tasks_sync_billable();
revoke execute on function public.tasks_sync_billable() from public, anon, authenticated;
