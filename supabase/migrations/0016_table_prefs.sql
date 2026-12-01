-- Colunas visíveis por utilizador e por tabela (ex.: tabela de clientes).
-- Cada membro só vê e altera as suas próprias preferências.
create table if not exists public.table_prefs (
  member_id  uuid not null references public.profiles (id) on delete cascade default auth.uid(),
  table_key  text not null check (table_key ~ '^[a-z_]{1,40}$'),
  hidden     text[] not null default '{}' check (cardinality(hidden) <= 50),
  updated_at timestamptz not null default now(),
  primary key (member_id, table_key)
);

alter table public.table_prefs enable row level security;

create policy "ver as minhas colunas" on public.table_prefs for select to authenticated
  using (member_id = (select auth.uid()));
create policy "criar as minhas colunas" on public.table_prefs for insert to authenticated
  with check (member_id = (select auth.uid()) and (select public.is_member()));
create policy "alterar as minhas colunas" on public.table_prefs for update to authenticated
  using (member_id = (select auth.uid())) with check (member_id = (select auth.uid()));
create policy "apagar as minhas colunas" on public.table_prefs for delete to authenticated
  using (member_id = (select auth.uid()));

revoke all on public.table_prefs from anon;
grant select, insert, update, delete on public.table_prefs to authenticated;
