-- Reforço de segurança (auditoria de dezembro de 2026)
--
-- 1) Contas novas ficam INATIVAS até um sócio as ativar.
--    Antes, qualquer conta criada no Supabase Auth (incluindo um registo público feito com a chave
--    pública do site) recebia automaticamente um perfil ativo de "assistente" e via clientes e leads.
--    O backoffice ativa a conta logo a seguir quando é um sócio a criar ou convidar o membro.
create or replace function public.handle_new_user() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  insert into public.profiles (id, full_name, active)
  values (new.id, coalesce(new.raw_user_meta_data ->> 'full_name', ''), false);
  return new;
end $$;

alter table public.profiles alter column active set default false;

-- 2) Sem sessão (anon) não há acesso a tabelas nem a funções da base de dados.
--    O site público usa só o servidor (service_role) através das funções booking_* e contact_submit.
revoke all on all tables in schema public from anon;
revoke all on all sequences in schema public from anon;

do $$
declare f record;
begin
  for f in
    select p.oid::regprocedure as sig, p.prorettype = 'trigger'::regtype as is_trigger
    from pg_proc p join pg_namespace n on n.oid = p.pronamespace
    where n.nspname = 'public' and has_function_privilege('anon', p.oid, 'EXECUTE')
  loop
    -- Quem tem sessão mantém exatamente o acesso que tinha (exceto a funções de gatilho, que não se chamam diretamente)
    if not f.is_trigger and has_function_privilege('authenticated', f.sig, 'EXECUTE') then
      execute format('grant execute on function %s to authenticated', f.sig);
    end if;
    execute format('revoke execute on function %s from public, anon', f.sig);
  end loop;
end $$;

-- 3) Taxas horárias só são lidas pelos gatilhos do servidor, nunca diretamente
revoke execute on function public.resolve_rate(uuid) from public, anon, authenticated;

-- Funções criadas no futuro não ficam executáveis por anon por defeito
alter default privileges in schema public revoke execute on functions from public, anon;
alter default privileges in schema public revoke all on tables from anon;
alter default privileges in schema public revoke all on sequences from anon;
