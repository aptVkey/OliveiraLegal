-- Guias (/guias/<slug>): páginas que respondem às perguntas de quem procura um advogado,
-- agrupadas por tema (ex.: "imobiliario") e ligadas à página de serviço do mesmo tema.
-- • kind 'guia' passa a ser permitido
-- • topic: tema que agrupa guias e página de serviço (ligações internas)
-- • reviewed_at: data da revisão jurídica, mostrada na página ("Revisto por …")

alter table public.site_pages drop constraint if exists site_pages_kind_check;
alter table public.site_pages add constraint site_pages_kind_check
  check (kind in ('servico', 'servico_cidade', 'cidade', 'guia'));

alter table public.site_pages
  add column if not exists topic text check (topic is null or topic ~ '^[a-z0-9]+(-[a-z0-9]+)*$'),
  add column if not exists reviewed_at date;

create index if not exists site_pages_topic_idx on public.site_pages (topic, status);

update public.site_pages set topic = 'imobiliario' where slug = 'direito-imobiliario' and topic is null;

-- As funções de leitura pública passam a devolver também o tema e a data de revisão
drop function if exists public.site_page_public(text);
drop function if exists public.site_pages_public_list();

create function public.site_page_public(p_slug text)
returns table (slug text, kind text, city text, nav_label text, title text, meta_description text, eyebrow text,
               h1 text, intro text, body text, faq jsonb, published_at timestamptz, updated_at timestamptz,
               topic text, reviewed_at date)
language sql stable security definer set search_path = public as $$
  select p.slug, p.kind, p.city, p.nav_label, p.title, p.meta_description, p.eyebrow,
         p.h1, p.intro, p.body, p.faq, p.published_at, p.updated_at, p.topic, p.reviewed_at
  from public.site_pages p
  where p.slug = p_slug and p.status = 'publicada'
$$;

create function public.site_pages_public_list()
returns table (slug text, kind text, city text, nav_label text, updated_at timestamptz, topic text)
language sql stable security definer set search_path = public as $$
  select p.slug, p.kind, p.city, p.nav_label, p.updated_at, p.topic
  from public.site_pages p
  where p.status = 'publicada'
  order by p.sort, p.nav_label
$$;

revoke execute on function public.site_page_public(text), public.site_pages_public_list() from public, anon, authenticated;
grant execute on function public.site_page_public(text), public.site_pages_public_list() to service_role;
