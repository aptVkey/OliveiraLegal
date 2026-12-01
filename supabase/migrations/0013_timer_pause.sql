-- Cronómetro com pausa: o tempo em pausa não conta para a duração registada.
-- paused_at     = momento em que foi pausado (nulo = a contar)
-- paused_seconds = total de segundos em pausa já acumulados
alter table public.time_entries
  add column if not exists paused_at timestamptz,
  add column if not exists paused_seconds int not null default 0 check (paused_seconds >= 0);

-- Mesmas regras de 0004, mas a duração desconta as pausas
create or replace function public.time_entry_before_write() returns trigger
language plpgsql security definer set search_path = public as $$
declare
  inc int;
  raw numeric;
  task_case uuid;
  mgr boolean := public.is_manager();
begin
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

  -- O tempo de uma tarefa conta sempre para o caso dessa tarefa
  if new.task_id is not null then
    select case_id into task_case from public.tasks where id = new.task_id;
    if task_case is not null then new.case_id := task_case; end if;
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

-- Ações do cronómetro do próprio utilizador (RLS aplica-se: security invoker)
create or replace function public.timer_pause() returns void
language sql security invoker set search_path = public as $$
  update public.time_entries set paused_at = now()
  where member_id = auth.uid() and ended_at is null and paused_at is null;
$$;

create or replace function public.timer_resume() returns void
language sql security invoker set search_path = public as $$
  update public.time_entries
  set paused_seconds = paused_seconds + ceil(extract(epoch from (now() - paused_at)))::int, paused_at = null
  where member_id = auth.uid() and ended_at is null and paused_at is not null;
$$;

-- Concluir: se estiver em pausa, termina no momento da pausa. Devolve o id do registo.
create or replace function public.timer_stop() returns uuid
language sql security invoker set search_path = public as $$
  update public.time_entries set ended_at = coalesce(paused_at, now())
  where member_id = auth.uid() and ended_at is null
  returning id;
$$;

revoke execute on function public.timer_pause(), public.timer_resume(), public.timer_stop() from public, anon;
grant execute on function public.timer_pause(), public.timer_resume(), public.timer_stop() to authenticated;
