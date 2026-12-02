-- Importação a partir do dataLEX (API v2).
-- Cada registo importado guarda o id do dataLEX: correr a importação outra vez não duplica nada
-- e não apaga nem altera o que já foi editado aqui.
--   clientes  → clients
--   assuntos  → cases
--   "tarefas" por fazer (state toDo)        → tasks
--   "tarefas" com duração (tempo registado) → time_entries (minutos e taxa exatos, sem arredondar)

alter table public.clients      add column if not exists datalex_id bigint;
alter table public.cases        add column if not exists datalex_id bigint;
alter table public.tasks        add column if not exists datalex_id bigint;
alter table public.time_entries add column if not exists datalex_id bigint;
create unique index if not exists clients_datalex_id_key      on public.clients (datalex_id)      where datalex_id is not null;
create unique index if not exists cases_datalex_id_key        on public.cases (datalex_id)        where datalex_id is not null;
create unique index if not exists tasks_datalex_id_key        on public.tasks (datalex_id)        where datalex_id is not null;
create unique index if not exists time_entries_datalex_id_key on public.time_entries (datalex_id) where datalex_id is not null;

-- ── Registos de tempo: durante a importação mantém minutos, taxa e estado do dataLEX ──
create or replace function public.time_entry_before_write() returns trigger
language plpgsql security definer set search_path = public as $$
declare
  inc int;
  raw numeric;
  task_case uuid;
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

-- ── Conversões dos formatos do dataLEX ────────────────────────────────
-- Datas em UTC "YYYY-MM-DD HH:MM:SS"; vazio ou inválido → null
create or replace function public.dl_ts(v text) returns timestamptz
language plpgsql immutable set search_path = public as $$
begin
  if v is null or btrim(v) = '' or v like '0000%' then return null; end if;
  return (btrim(v) || '+00')::timestamptz;
exception when others then return null;
end $$;

create or replace function public.dl_bool(v text) returns boolean
language sql immutable set search_path = public as $$
  select lower(coalesce(btrim(v), '')) in ('true', '1', 't', 'yes', 'sim')
$$;

create or replace function public.dl_num(v text) returns numeric
language plpgsql immutable set search_path = public as $$
begin
  if v is null or btrim(v) = '' then return null; end if;
  return replace(btrim(v), ',', '.')::numeric;
exception when others then return null;
end $$;

-- Duração "HH:MM:SS" (as horas podem passar de 24) → minutos
create or replace function public.dl_minutes(v text) returns int
language plpgsql immutable set search_path = public as $$
declare p text[];
begin
  if v is null or btrim(v) = '' then return 0; end if;
  p := string_to_array(btrim(v), ':');
  return greatest(0, round(coalesce(p[1], '0')::numeric * 60 + coalesce(p[2], '0')::numeric
    + coalesce(nullif(p[3], ''), '0')::numeric / 60.0))::int;
exception when others then return 0;
end $$;

-- ── Importação de um lote ─────────────────────────────────────────────
-- p_kind: clients | matters | todos | entries
-- p_rows: registos tal como vêm da API (para "entries", com "_rate" = taxa do utilizador no dataLEX)
-- p_members: {"<id utilizador dataLEX>": "<uuid do membro>"}; sem correspondência → quem importa
create or replace function public.datalex_import(p_kind text, p_rows jsonb, p_members jsonb default '{}'::jsonb)
returns jsonb
language plpgsql security definer set search_path = public as $$
declare
  r jsonb;
  me uuid := auth.uid();
  ins int := 0; lnk int := 0; skp int := 0; bad int := 0;
  errs jsonb := '[]'::jsonb;
  dl bigint;
  v_client uuid; v_case uuid; v_member uuid; v_area uuid;
  v_nif text; v_title text; v_desc text; v_min int; v_start timestamptz;
  v_closed numeric; v_flat numeric; v_status public.case_status; v_billing public.billing_type; v_fee numeric;
begin
  if public.current_role() is distinct from 'socio' then
    raise exception 'Só um sócio pode importar dados do dataLEX';
  end if;
  if p_kind not in ('clients', 'matters', 'todos', 'entries') then raise exception 'Tipo de importação inválido'; end if;
  if jsonb_typeof(p_rows) <> 'array' then raise exception 'Lote inválido'; end if;
  if jsonb_array_length(p_rows) > 2000 then raise exception 'Lote demasiado grande'; end if;
  perform set_config('app.datalex_import', 'on', true);

  for r in select * from jsonb_array_elements(p_rows) loop
    begin
      dl := nullif(coalesce(r->>'id', r->>'task_id'), '')::bigint;
      if dl is null then skp := skp + 1; continue; end if;

      -- Membro correspondente ao utilizador do dataLEX (validado contra os perfis)
      v_member := null;
      if p_kind in ('clients', 'matters') then
        v_member := (select p.id from public.profiles p
                     where p.id::text = p_members->>(r->>'manager_user_id') limit 1);
      else
        v_member := (select p.id from public.profiles p
                     where p.id::text = p_members->>(r->>'user_id') limit 1);
      end if;
      v_member := coalesce(v_member, me);

      if p_kind = 'clients' then
        if exists (select 1 from public.clients where datalex_id = dl) then skp := skp + 1; continue; end if;
        v_nif := nullif(regexp_replace(coalesce(r->>'vat_id', ''), '\s', '', 'g'), '');
        -- Já existe aqui com o mesmo NIF: liga em vez de duplicar
        if v_nif is not null then
          select id into v_client from public.clients
          where datalex_id is null and regexp_replace(coalesce(nif, ''), '\s', '', 'g') = v_nif limit 1;
          if v_client is not null then
            update public.clients set datalex_id = dl where id = v_client;
            lnk := lnk + 1; continue;
          end if;
        end if;
        insert into public.clients (kind, name, nif, email, phone, address, notes, rgpd_consent, consent_at,
                                    archived, responsible_id, created_by, created_at, datalex_id)
        values (
          (case when lower(coalesce(r->>'client_type', '')) ~ '(legal|colectiv|coletiv|empresa|company|juridic)'
                then 'empresa' else 'particular' end)::public.client_kind,
          coalesce(nullif(btrim(r->>'name'), ''), 'Cliente dataLEX ' || dl),
          v_nif,
          nullif(lower(btrim(coalesce(r->>'email', ''))), ''),
          coalesce(nullif(btrim(r->>'mobile'), ''), nullif(btrim(r->>'phone'), '')),
          nullif(concat_ws(', ', nullif(btrim(r->>'address'), ''),
                 nullif(concat_ws(' ', nullif(btrim(r->>'cp'), ''), nullif(btrim(r->>'city'), '')), '')), ''),
          nullif(concat_ws(E'\n', nullif(btrim(r->>'comments'), ''),
                 'Pessoa de contacto: ' || nullif(btrim(r->>'contact_person'), ''),
                 'Ref. dataLEX: ' || nullif(btrim(r->>'ref'), '')), ''),
          public.dl_bool(r->>'gdpr_consent'),
          case when public.dl_bool(r->>'gdpr_consent') then public.dl_ts(r->>'gdpr_consent_date') end,
          lower(coalesce(r->>'status', '')) ~ '^in',
          v_member, me,
          coalesce(public.dl_ts(r->>'created_at'), now()),
          dl);
        ins := ins + 1;

      elsif p_kind = 'matters' then
        if exists (select 1 from public.cases where datalex_id = dl) then skp := skp + 1; continue; end if;
        select id into v_client from public.clients where datalex_id = nullif(r->>'client_id', '')::bigint;
        if v_client is null then
          bad := bad + 1;
          if jsonb_array_length(errs) < 25 then
            errs := errs || jsonb_build_object('ref', r->>'ref', 'erro', 'Cliente do assunto não foi importado');
          end if;
          continue;
        end if;
        v_closed := public.dl_num(r->>'closed_fee');
        v_flat := public.dl_num(r->>'flat_fee');
        v_status := case when lower(coalesce(r->>'status', '')) ~ '^(complet|conclu|closed|fechad)' then 'fechado' else 'em_curso' end;
        if coalesce(v_closed, 0) > 0 then v_billing := 'fixo'; v_fee := v_closed;
        elsif coalesce(v_flat, 0) > 0 then v_billing := 'avenca'; v_fee := v_flat;
        else v_billing := 'hora'; v_fee := null; end if;
        select id into v_area from public.practice_areas
          where lower(name) = lower(btrim(coalesce(r->>'category', ''))) limit 1;
        insert into public.cases (title, client_id, area_id, status, billing_type, fixed_fee, responsible_id, description,
                                  opened_at, closed_at, created_by, created_at, datalex_id)
        values (
          left(coalesce(nullif(btrim(r->>'description'), ''), 'Assunto ' || coalesce(r->>'ref', dl::text)), 300),
          v_client, v_area, v_status, v_billing, v_fee, v_member,
          nullif(concat_ws(E'\n', nullif(btrim(r->>'obs'), ''),
                 'Processo Citius: ' || nullif(btrim(r->>'citius_case_number'), ''),
                 case when v_area is null then 'Categoria: ' || nullif(btrim(r->>'category'), '') end,
                 case when public.dl_bool(r->>'non_chargeable') then 'Assunto não faturável no dataLEX.' end,
                 'Ref. dataLEX: ' || nullif(btrim(r->>'ref'), '')), ''),
          coalesce(public.dl_ts(r->>'created_at')::date, current_date),
          case when v_status = 'fechado' then coalesce(public.dl_ts(r->>'updated_at')::date, current_date) end,
          me, coalesce(public.dl_ts(r->>'created_at'), now()), dl);
        ins := ins + 1;

      elsif p_kind = 'todos' then
        if exists (select 1 from public.tasks where datalex_id = dl) then skp := skp + 1; continue; end if;
        select id into v_case from public.cases where datalex_id = nullif(r->>'matter_id', '')::bigint;
        v_desc := nullif(btrim(coalesce(r->>'description', '')), '');
        v_title := left(coalesce(split_part(v_desc, E'\n', 1), 'Tarefa do dataLEX'), 200);
        insert into public.tasks (case_id, title, description, assignee_id, due_date, status, created_by, created_at, datalex_id)
        values (
          v_case, coalesce(nullif(btrim(v_title), ''), 'Tarefa do dataLEX'),
          nullif(concat_ws(E'\n\n', case when v_desc is distinct from v_title then v_desc end, nullif(btrim(r->>'obs'), '')), ''),
          v_member,
          coalesce(public.dl_ts(r->>'date_todo'), public.dl_ts(r->>'date'))::date,
          'por_fazer', me, coalesce(public.dl_ts(r->>'created_at'), now()), dl);
        ins := ins + 1;

      else -- entries
        if exists (select 1 from public.time_entries where datalex_id = dl) then skp := skp + 1; continue; end if;
        v_min := public.dl_minutes(r->>'duration');
        if v_min <= 0 and coalesce(public.dl_num(r->>'fixed_value'), 0) <= 0 then skp := skp + 1; continue; end if;
        select id into v_case from public.cases where datalex_id = nullif(r->>'matter_id', '')::bigint;
        v_start := coalesce(public.dl_ts(r->>'date'), public.dl_ts(r->>'created_at'), now());
        insert into public.time_entries (member_id, case_id, description, started_at, ended_at, minutes, billable,
                                         rate, status, created_at, datalex_id)
        values (
          v_member, v_case,
          nullif(concat_ws(' — ', nullif(btrim(r->>'description'), ''), nullif(btrim(r->>'obs'), ''),
                 case when coalesce(public.dl_num(r->>'fixed_value'), 0) > 0
                      then 'Valor fixo no dataLEX: ' || replace(to_char(public.dl_num(r->>'fixed_value'), 'FM999999990.00'), '.', ',') || ' €' end), ''),
          v_start, v_start + make_interval(mins => v_min), v_min,
          v_case is not null and lower(coalesce(r->>'state', '')) <> 'nonchargeable',
          -- Valor fixo com duração: taxa ajustada para o montante ficar igual ao do dataLEX
          case when coalesce(public.dl_num(r->>'fixed_value'), 0) > 0 and v_min > 0
               then round(public.dl_num(r->>'fixed_value') * 60 / v_min, 2)
               else coalesce(public.dl_num(r->>'_rate'), public.resolve_rate(v_member), 0) end,
          (case when lower(coalesce(r->>'state', '')) = 'invoiced' then 'faturado' else 'por_faturar' end)::public.entry_status,
          coalesce(public.dl_ts(r->>'created_at'), now()), dl);
        ins := ins + 1;
      end if;
    exception when others then
      bad := bad + 1;
      if jsonb_array_length(errs) < 25 then
        errs := errs || jsonb_build_object('ref', coalesce(r->>'ref', r->>'id', r->>'task_id'), 'erro', sqlerrm);
      end if;
    end;
  end loop;

  return jsonb_build_object('inserted', ins, 'linked', lnk, 'skipped', skp, 'failed', bad, 'errors', errs);
end $$;

revoke execute on function public.dl_ts(text), public.dl_bool(text), public.dl_num(text), public.dl_minutes(text)
  from public, anon, authenticated;
revoke execute on function public.datalex_import(text, jsonb, jsonb) from public, anon;
grant execute on function public.datalex_import(text, jsonb, jsonb) to authenticated;
