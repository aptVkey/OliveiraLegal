-- Revisão jurídica no backoffice: cada página pode ter uma «Base legal» proposta e notas internas de revisão.
-- A base legal só aparece no site depois de a página ter data de revisão (aprovada por um sócio).
-- As notas de revisão são internas: nunca saem nas funções públicas.

alter table public.site_pages
  add column if not exists legal_basis text,
  add column if not exists review_notes text;

alter table public.site_pages drop constraint if exists site_pages_legal_basis_len;
alter table public.site_pages add constraint site_pages_legal_basis_len check (legal_basis is null or char_length(legal_basis) <= 6000);
alter table public.site_pages drop constraint if exists site_pages_review_notes_len;
alter table public.site_pages add constraint site_pages_review_notes_len check (review_notes is null or char_length(review_notes) <= 6000);

-- Leitura pública: igual à anterior (0044) + base legal, só quando a página já foi revista
drop function if exists public.site_page_public(text, text);

create function public.site_page_public(p_slug text, p_lang text default 'pt')
returns table (slug text, kind text, city text, nav_label text, title text, meta_description text, eyebrow text,
               h1 text, intro text, body text, faq jsonb, published_at timestamptz, updated_at timestamptz,
               topic text, reviewed_at date, lang text, group_id uuid, legal_basis text)
language sql stable security definer set search_path = public as $$
  select p.slug, p.kind, p.city, p.nav_label, p.title, p.meta_description, p.eyebrow,
         p.h1, p.intro, p.body, p.faq, p.published_at, p.updated_at, p.topic, p.reviewed_at,
         p.lang, coalesce(p.translation_of, p.id),
         case when p.reviewed_at is not null then p.legal_basis end
  from public.site_pages p
  where p.slug = p_slug and p.lang = p_lang and p.status = 'publicada'
$$;

revoke execute on function public.site_page_public(text, text) from public, anon, authenticated;
grant execute on function public.site_page_public(text, text) to service_role;

-- Verificação: as duas colunas novas
select column_name, data_type from information_schema.columns
where table_schema = 'public' and table_name = 'site_pages' and column_name in ('legal_basis', 'review_notes');
