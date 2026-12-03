-- Três taxas horárias por membro (como no dataLEX): normal, prioritária e com desconto.
-- Cada caso escolhe qual se aplica (por defeito, a normal). Só um sócio define as taxas e muda a taxa de um caso.
-- A taxa fica fixada em cada registo de tempo no momento em que é criado (os registos existentes não mudam).

alter table public.profiles
  add column hourly_rate_high numeric(10,2) check (hourly_rate_high >= 0),
  add column hourly_rate_low  numeric(10,2) check (hourly_rate_low >= 0);

create type public.rate_tier as enum ('normal', 'prioritaria', 'desconto');
alter table public.cases add column rate_tier public.rate_tier not null default 'normal';

-- Um membro não altera o próprio papel, taxas ou estado
create or replace function public.guard_profile_update() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  if public.current_role() is distinct from 'socio' and (
       new.role is distinct from old.role
    or new.hourly_rate is distinct from old.hourly_rate
    or new.hourly_rate_high is distinct from old.hourly_rate_high
    or new.hourly_rate_low is distinct from old.hourly_rate_low
    or new.cost_rate is distinct from old.cost_rate
    or new.active is distinct from old.active) then
    raise exception 'Sem permissão para alterar papel, taxas ou estado';
  end if;
  return new;
end $$;

-- Só um sócio escolhe a taxa (prioritária / com desconto) de um caso
create or replace function public.guard_case_rate_tier() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  if auth.uid() is not null and public.current_role() is distinct from 'socio'
     and new.rate_tier is distinct from (case when tg_op = 'INSERT' then 'normal'::public.rate_tier else old.rate_tier end) then
    raise exception 'Só um sócio pode alterar a taxa horária do caso';
  end if;
  return new;
end $$;
drop trigger if exists cases_guard_rate_tier on public.cases;
create trigger cases_guard_rate_tier before insert or update of rate_tier on public.cases
  for each row execute function public.guard_case_rate_tier();
revoke execute on function public.guard_case_rate_tier() from public, anon, authenticated;

-- Taxa de um membro num caso: a do escalão do caso; sem ela, a normal do membro; sem ela, a do papel
create or replace function public.resolve_rate(p_member uuid, p_case uuid) returns numeric
language sql stable security definer set search_path = public as $$
  select coalesce(
           case coalesce((select k.rate_tier from public.cases k where k.id = p_case), 'normal')
             when 'prioritaria' then p.hourly_rate_high
             when 'desconto'    then p.hourly_rate_low
           end,
           p.hourly_rate, r.hourly_rate, 0)
  from public.profiles p left join public.role_rates r on r.role = p.role
  where p.id = p_member
$$;
revoke execute on function public.resolve_rate(uuid, uuid) from public, anon, authenticated;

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
    -- (a taxa é fixada no fim, depois de se saber o caso)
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

  -- Taxa fixada no momento do registo, conforme o escalão do caso (normal, prioritária ou com desconto)
  if tg_op = 'INSERT' then new.rate := public.resolve_rate(new.member_id, new.case_id); end if;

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

