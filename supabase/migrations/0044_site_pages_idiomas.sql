-- Páginas do site em várias línguas (PT, EN, FR).
-- • lang: língua da página ('pt' por defeito). Endereços: PT /servicos|/guias, EN /en/services|/en/guides, FR /fr/services|/fr/guides
-- • translation_of: nas traduções, a página portuguesa de origem (agrupa as versões para o hreflang)
-- • o endereço (slug) passa a ser único por língua

alter table public.site_pages
  add column if not exists lang text not null default 'pt' check (lang in ('pt', 'en', 'fr')),
  add column if not exists translation_of uuid references public.site_pages (id) on delete set null;

alter table public.site_pages drop constraint if exists site_pages_translation_check;
alter table public.site_pages add constraint site_pages_translation_check
  check (translation_of is null or (lang <> 'pt' and translation_of <> id));

alter table public.site_pages drop constraint if exists site_pages_slug_key;
create unique index if not exists site_pages_lang_slug_key on public.site_pages (lang, slug);
-- No máximo uma tradução por língua para cada página portuguesa
create unique index if not exists site_pages_translation_lang_key on public.site_pages (translation_of, lang) where translation_of is not null;

-- A página de origem de uma tradução tem de ser portuguesa
create or replace function public.site_pages_check_translation() returns trigger
language plpgsql set search_path = public as $$
begin
  if new.translation_of is not null and not exists (
    select 1 from public.site_pages p where p.id = new.translation_of and p.lang = 'pt' and p.translation_of is null
  ) then
    raise exception 'A tradução tem de apontar para uma página portuguesa.' using errcode = 'P0001';
  end if;
  return new;
end $$;
drop trigger if exists site_pages_check_translation on public.site_pages;
create trigger site_pages_check_translation before insert or update of translation_of, lang on public.site_pages
  for each row execute function public.site_pages_check_translation();

-- Leitura pública: por endereço e língua; a lista inclui a língua e o grupo de traduções
drop function if exists public.site_page_public(text);
drop function if exists public.site_page_public(text, text);
drop function if exists public.site_pages_public_list();

create function public.site_page_public(p_slug text, p_lang text default 'pt')
returns table (slug text, kind text, city text, nav_label text, title text, meta_description text, eyebrow text,
               h1 text, intro text, body text, faq jsonb, published_at timestamptz, updated_at timestamptz,
               topic text, reviewed_at date, lang text, group_id uuid)
language sql stable security definer set search_path = public as $$
  select p.slug, p.kind, p.city, p.nav_label, p.title, p.meta_description, p.eyebrow,
         p.h1, p.intro, p.body, p.faq, p.published_at, p.updated_at, p.topic, p.reviewed_at,
         p.lang, coalesce(p.translation_of, p.id)
  from public.site_pages p
  where p.slug = p_slug and p.lang = p_lang and p.status = 'publicada'
$$;

create function public.site_pages_public_list()
returns table (slug text, kind text, city text, nav_label text, updated_at timestamptz, topic text, lang text, group_id uuid)
language sql stable security definer set search_path = public as $$
  select p.slug, p.kind, p.city, p.nav_label, p.updated_at, p.topic, p.lang, coalesce(p.translation_of, p.id)
  from public.site_pages p
  where p.status = 'publicada'
  order by p.sort, p.nav_label
$$;

revoke execute on function public.site_page_public(text, text), public.site_pages_public_list() from public, anon, authenticated;
grant execute on function public.site_page_public(text, text), public.site_pages_public_list() to service_role;
