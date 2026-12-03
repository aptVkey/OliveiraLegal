-- Ordem das colunas por utilizador e por tabela (Clientes, Casos).
-- Lista de chaves pela ordem escolhida; colunas novas que não estejam na lista aparecem no fim.
alter table public.table_prefs
  add column if not exists col_order text[] not null default '{}'
  check (cardinality(col_order) <= 50);
