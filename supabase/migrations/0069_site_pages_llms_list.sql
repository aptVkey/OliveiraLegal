-- Lista das páginas publicadas para o /llms.txt (resumo do site para assistentes de IA).
-- Só devolve colunas públicas de páginas publicadas; tal como as outras funções públicas,
-- só o servidor (service_role) a pode chamar.
create or replace function public.site_pages_llms_list()
returns table (slug text, kind text, lang text, title text, meta_description text, topic text)
language sql stable security definer set search_path = public as $$
  select p.slug, p.kind, p.lang, p.title, p.meta_description, p.topic
  from public.site_pages p
  where p.status = 'publicada'
  order by p.sort, p.title
$$;

revoke execute on function public.site_pages_llms_list() from public, anon, authenticated;
grant execute on function public.site_pages_llms_list() to service_role;

-- Verificação: número de páginas por língua
select lang, count(*) from public.site_pages_llms_list() group by lang order by lang;
