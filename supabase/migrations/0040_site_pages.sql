-- Páginas do site geridas no backoffice (SEO: serviço, e mais tarde serviço + cidade).
-- • Cada página vive em /servicos/<slug> (ex.: "direito-imobiliario" ou "direito-imobiliario/loule").
-- • Estado: rascunho (só a equipa vê, em pré-visualização) → publicada (pública e no sitemap).
-- • Só um sócio cria, edita, publica ou apaga; os restantes membros podem ver.
-- • O site público lê apenas páginas publicadas, através de funções reservadas ao servidor (service_role).

create table public.site_pages (
  id               uuid primary key default gen_random_uuid(),
  slug             text not null unique
                   check (slug ~ '^[a-z0-9]+(-[a-z0-9]+)*(/[a-z0-9]+(-[a-z0-9]+)*)?$' and length(slug) <= 120),
  kind             text not null default 'servico' check (kind in ('servico', 'servico_cidade', 'cidade')),
  city             text not null default 'Albufeira' check (length(trim(city)) between 2 and 60),
  nav_label        text not null check (length(trim(nav_label)) between 2 and 60),
  title            text not null check (length(trim(title)) between 10 and 70),
  meta_description text not null check (length(trim(meta_description)) between 50 and 170),
  eyebrow          text check (eyebrow is null or length(eyebrow) <= 80),
  h1               text not null check (length(trim(h1)) between 5 and 120),
  intro            text not null check (length(trim(intro)) between 20 and 1200),
  body             text not null default '' check (length(body) <= 20000),
  faq              jsonb not null default '[]'::jsonb check (jsonb_typeof(faq) = 'array' and jsonb_array_length(faq) <= 20),
  status           text not null default 'rascunho' check (status in ('rascunho', 'publicada')),
  sort             integer not null default 0,
  published_at     timestamptz,
  created_at       timestamptz not null default now(),
  updated_at       timestamptz not null default now(),
  updated_by       uuid references public.profiles (id) on delete set null default auth.uid()
);
create index site_pages_status_idx on public.site_pages (status, sort);

-- Data de publicação e de alteração mantidas pela base de dados
create function public.site_pages_before_write() returns trigger
language plpgsql set search_path = public as $$
begin
  new.updated_at := now();
  new.updated_by := coalesce(auth.uid(), new.updated_by);
  if new.status = 'publicada' and (tg_op = 'INSERT' or old.status is distinct from 'publicada') then
    new.published_at := now();
  end if;
  return new;
end $$;
create trigger site_pages_before_write before insert or update on public.site_pages
  for each row execute function public.site_pages_before_write();

alter table public.site_pages enable row level security;

create policy "ver páginas do site" on public.site_pages for select to authenticated
  using ((select public.is_member()));
create policy "criar páginas do site" on public.site_pages for insert to authenticated
  with check ((select public.current_role()) = 'socio');
create policy "editar páginas do site" on public.site_pages for update to authenticated
  using ((select public.current_role()) = 'socio') with check ((select public.current_role()) = 'socio');
create policy "apagar páginas do site" on public.site_pages for delete to authenticated
  using ((select public.current_role()) = 'socio');

revoke all on public.site_pages from anon;
grant select, insert, update, delete on public.site_pages to authenticated;

create trigger audit_site_pages after insert or update or delete on public.site_pages
  for each row execute function public.audit_row();

-- ── Leitura pública (só no servidor) ─────────────────────────────────────
-- Uma página publicada, pelo caminho
create function public.site_page_public(p_slug text)
returns table (slug text, kind text, city text, nav_label text, title text, meta_description text, eyebrow text,
               h1 text, intro text, body text, faq jsonb, published_at timestamptz, updated_at timestamptz)
language sql stable security definer set search_path = public as $$
  select p.slug, p.kind, p.city, p.nav_label, p.title, p.meta_description, p.eyebrow,
         p.h1, p.intro, p.body, p.faq, p.published_at, p.updated_at
  from public.site_pages p
  where p.slug = p_slug and p.status = 'publicada'
$$;

-- Lista das páginas publicadas (ligações internas e sitemap)
create function public.site_pages_public_list()
returns table (slug text, kind text, city text, nav_label text, updated_at timestamptz)
language sql stable security definer set search_path = public as $$
  select p.slug, p.kind, p.city, p.nav_label, p.updated_at
  from public.site_pages p
  where p.status = 'publicada'
  order by p.sort, p.nav_label
$$;

revoke execute on function public.site_page_public(text), public.site_pages_public_list() from public, anon, authenticated;
grant execute on function public.site_page_public(text), public.site_pages_public_list() to service_role;
