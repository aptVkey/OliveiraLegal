-- Importação do dataLEX: registos antigos ("Valor Hora: …" na descrição) sem valor fixo valem 0 € no dataLEX.
-- Confirmado no assunto 396.0001: sem estes registos o total bate com o "Total assunto" do dataLEX
-- (6.867,35 € vs 6.872,01 €). As horas ficam como no dataLEX.
-- 1) Corrige os registos já importados (taxa 0 → valor 0 €; duração, estado e histórico mantêm-se)
-- 2) O importador passa a trazê-los já a 0 €

update public.time_entries
   set rate = 0
 where datalex_id is not null
   and description ~ 'Valor Hora: '
   and description !~ 'Valor fixo no dataLEX'
   and rate <> 0;

create or replace function public.datalex_import(p_kind text, p_rows jsonb, p_members jsonb default '{}'::jsonb)
returns jsonb
language plpgsql security definer set search_path = public as $$
declare
  r jsonb;
  me uuid := auth.uid();
  ins int := 0; lnk int := 0; skp int := 0; bad int := 0; cnv int := 0;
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
        select id into v_case from public.cases where datalex_id = nullif(r->>'matter_id', '')::bigint;
        -- Sem duração nem valor: é um ato registado sem tempo → tarefa concluída (não se perde)
        if v_min <= 0 and coalesce(public.dl_num(r->>'fixed_value'), 0) <= 0 then
          if exists (select 1 from public.tasks where datalex_id = dl) then skp := skp + 1; continue; end if;
          v_desc := nullif(btrim(coalesce(r->>'description', '')), '');
          v_title := left(coalesce(split_part(v_desc, E'\n', 1), 'Registo do dataLEX'), 200);
          insert into public.tasks (case_id, title, description, assignee_id, due_date, status, created_by, created_at, datalex_id)
          values (
            v_case, coalesce(nullif(btrim(v_title), ''), 'Registo do dataLEX'),
            nullif(concat_ws(E'\n\n', case when v_desc is distinct from v_title then v_desc end, nullif(btrim(r->>'obs'), '')), ''),
            v_member,
            coalesce(public.dl_ts(r->>'date'), public.dl_ts(r->>'created_at'))::date,
            'concluida', me, coalesce(public.dl_ts(r->>'created_at'), now()), dl);
          cnv := cnv + 1;
          continue;
        end if;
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
               -- Registo antigo (migrado para o dataLEX com "Valor Hora: …") sem valor fixo: 0 € como no dataLEX
               when concat_ws(' ', r->>'description', r->>'obs') ~ 'Valor Hora: ' then 0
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

  return jsonb_build_object('inserted', ins, 'linked', lnk, 'skipped', skp, 'failed', bad, 'converted', cnv, 'errors', errs);
end $$;


revoke execute on function public.datalex_import(text, jsonb, jsonb) from public, anon;
grant execute on function public.datalex_import(text, jsonb, jsonb) to authenticated;
