-- Documentos anexados a um cliente, a um caso ou a uma tarefa.
-- • Ficheiros num bucket PRIVADO do Supabase Storage ("documentos"): nunca têm link público;
--   abrem-se com um link temporário (60 s) gerado no servidor para quem tem acesso.
-- • Caminho no bucket: clientes/<id>/…, casos/<id>/…, tarefas/<id>/… — as permissões do ficheiro
--   seguem as do cliente, caso ou tarefa a que pertence (as mesmas regras de "ver casos" e "ver tarefas").
-- • Apagar: quem enviou o documento ou um sócio.

create table public.documents (
  id          uuid primary key default gen_random_uuid(),
  client_id   uuid references public.clients (id) on delete cascade,
  case_id     uuid references public.cases (id) on delete cascade,
  task_id     uuid references public.tasks (id) on delete cascade,
  name        text not null check (length(trim(name)) between 1 and 255),
  path        text not null unique,
  size        bigint not null default 0 check (size >= 0),
  mime        text,
  uploaded_by uuid references public.profiles (id) on delete set null default auth.uid(),
  created_at  timestamptz not null default now(),
  check (num_nonnulls(client_id, case_id, task_id) = 1)
);
create index documents_client_idx on public.documents (client_id, created_at desc) where client_id is not null;
create index documents_case_idx   on public.documents (case_id, created_at desc)   where case_id is not null;
create index documents_task_idx   on public.documents (task_id, created_at desc)   where task_id is not null;

-- Quem pode ver/anexar documentos de um cliente, caso ou tarefa
create or replace function public.can_access_documents(p_kind text, p_id uuid) returns boolean
language sql stable security definer set search_path = public as $$
  select public.is_member() and case p_kind
    when 'clientes' then exists (select 1 from public.clients c where c.id = p_id)
    when 'casos'    then public.can_see_case(p_id)
    when 'tarefas'  then exists (select 1 from public.tasks t where t.id = p_id and (
                           public.is_manager() or t.assignee_id = auth.uid() or t.created_by = auth.uid()
                           or (t.case_id is not null and public.can_see_case(t.case_id))))
    else false end
$$;

-- O mesmo, a partir do caminho do ficheiro no bucket ("casos/<uuid>/ficheiro.pdf")
create or replace function public.can_access_document_path(p_path text) returns boolean
language plpgsql stable security definer set search_path = public as $$
declare parts text[] := string_to_array(p_path, '/');
begin
  if array_length(parts, 1) <> 3 or parts[2] !~ '^[0-9a-f-]{36}$' then return false; end if;
  return public.can_access_documents(parts[1], parts[2]::uuid);
end $$;

revoke execute on function public.can_access_documents(text, uuid), public.can_access_document_path(text) from public, anon;
grant execute on function public.can_access_documents(text, uuid), public.can_access_document_path(text) to authenticated;

alter table public.documents enable row level security;

create policy "ver documentos" on public.documents for select to authenticated using (
  public.can_access_documents(case when client_id is not null then 'clientes' when case_id is not null then 'casos' else 'tarefas' end,
                              coalesce(client_id, case_id, task_id)));
create policy "anexar documentos" on public.documents for insert to authenticated with check (
  uploaded_by = (select auth.uid())
  and path like (case when client_id is not null then 'clientes' when case_id is not null then 'casos' else 'tarefas' end)
                || '/' || coalesce(client_id, case_id, task_id)::text || '/%'
  and public.can_access_documents(case when client_id is not null then 'clientes' when case_id is not null then 'casos' else 'tarefas' end,
                                  coalesce(client_id, case_id, task_id)));
create policy "apagar documentos" on public.documents for delete to authenticated using (
  (uploaded_by = (select auth.uid()) or (select public.current_role()) = 'socio')
  and public.can_access_documents(case when client_id is not null then 'clientes' when case_id is not null then 'casos' else 'tarefas' end,
                                  coalesce(client_id, case_id, task_id)));

revoke all on public.documents from anon;
grant select, insert, delete on public.documents to authenticated;

create trigger audit_documents after insert or update or delete on public.documents
  for each row execute function public.audit_row();

-- ── Bucket privado (50 MB por ficheiro, o máximo do plano gratuito) ──────
insert into storage.buckets (id, name, public, file_size_limit)
values ('documentos', 'documentos', false, 52428800)
on conflict (id) do update set public = false, file_size_limit = excluded.file_size_limit;

drop policy if exists "documentos: ver" on storage.objects;
drop policy if exists "documentos: enviar" on storage.objects;
drop policy if exists "documentos: apagar" on storage.objects;

create policy "documentos: ver" on storage.objects for select to authenticated
  using (bucket_id = 'documentos' and public.can_access_document_path(name));
create policy "documentos: enviar" on storage.objects for insert to authenticated
  with check (bucket_id = 'documentos' and public.can_access_document_path(name));
create policy "documentos: apagar" on storage.objects for delete to authenticated
  using (bucket_id = 'documentos' and public.can_access_document_path(name)
         and (
           -- ficheiro registado: quem o enviou ou um sócio
           exists (select 1 from public.documents d where d.path = name
                   and (d.uploaded_by = (select auth.uid()) or (select public.current_role()) = 'socio'))
           -- ficheiro sem registo (envio que não chegou a ser registado): pode ser limpo
           or not exists (select 1 from public.documents d where d.path = name)));
