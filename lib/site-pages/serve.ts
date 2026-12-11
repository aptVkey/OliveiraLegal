import 'server-only'
import { createAdminClient, isAdminConfigured } from '@/lib/supabase/admin'
import { createClient } from '@/lib/supabase/server'
import { isSupabaseConfigured } from '@/lib/supabase/config'
import { anchorOf, HOME_AREAS, HOME_PLACES, isLang, pathOf, sectionOf, type Lang, type Section } from './i18n'
import { renderPage, SLUG, type Alternate, type PageLink, type SitePage } from './render'

const COLS = 'id, slug, kind, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, published_at, updated_at, topic, reviewed_at, lang, translation_of, legal_basis'

const html = (body: string, cache: string, status = 200) =>
  new Response(body, { status, headers: { 'Content-Type': 'text/html; charset=utf-8', 'Cache-Control': cache } })

// Cada página só existe no seu endereço: guias em /guias, localidades em /advogados, restantes em /servicos (e equivalentes em EN e FR)
const belongs = (kind: string, section: Section) => sectionOf(kind) === section

// Outras versões publicadas da mesma página (hreflang e seletor de língua)
const alternatesOf = (group: string | null | undefined, list: PageLink[]): Alternate[] =>
  group ? list.filter(o => o.group_id === group && isLang(o.lang)).map(o => ({ lang: o.lang as Lang, href: pathOf(o.kind, o.slug, o.lang as Lang) })) : []

export async function servePage(req: Request, parts: string[], section: Section, lang: Lang = 'pt'): Promise<Response> {
  const slug = parts.join('/').toLowerCase()
  if (!SLUG.test(slug)) return notFound(lang)

  // 1) Página publicada (pública, em cache na CDN; uma alteração no backoffice aparece em até 5 minutos)
  if (isAdminConfigured) {
    const db = createAdminClient()
    const [{ data: page, error }, { data: list }] = await Promise.all([
      db.rpc('site_page_public', { p_slug: slug, p_lang: lang }).maybeSingle<SitePage>(),
      db.rpc('site_pages_public_list'),
    ])
    if (error) console.error(`[${lang}/${section}]`, error)
    if (page && belongs(page.kind, section)) {
      const all = (list ?? []) as PageLink[]
      return html(renderPage(page, all, { alternates: alternatesOf(page.group_id, all) }), 'public, max-age=0, s-maxage=300, stale-while-revalidate=86400')
    }
  }

  // 2) Rascunho: só a equipa, com sessão iniciada, vê a pré-visualização (nunca em cache nem indexada)
  if (isSupabaseConfigured) {
    const db = await createClient()
    const { data: { user } } = await db.auth.getUser()
    if (user) {
      const { data: draft } = await db.from('site_pages').select(COLS).eq('lang', lang).eq('slug', slug)
        .maybeSingle<SitePage & { id: string; translation_of: string | null }>()
      if (draft && belongs(draft.kind, section)) {
        const { data: rows } = await db.from('site_pages').select('id, slug, nav_label, kind, city, topic, lang, translation_of').order('sort').order('nav_label')
        const all = (rows ?? []).map(r => ({ ...r, group_id: r.translation_of ?? r.id })) as PageLink[]
        const res = html(renderPage(draft, all, { preview: true, alternates: alternatesOf(draft.translation_of ?? draft.id, all) }), 'private, no-store')
        res.headers.set('X-Robots-Tag', 'noindex, nofollow')
        return res
      }
    }
  }

  // 3) Ainda não publicada
  if (section === 'servicos' && HOME_AREAS[lang].includes(slug)) return Response.redirect(new URL(anchorOf(lang, 'contactos'), req.url), 302)
  if (section === 'advogados' && HOME_PLACES[lang].includes(slug)) return Response.redirect(new URL(anchorOf(lang, 'contactos'), req.url), 302)
  return notFound(lang)
}

const NF: Record<Lang, { title: string; h1: string; lead: string; back: string; home: string }> = {
  pt: { title: 'Página não encontrada', h1: 'Página não <em>encontrada</em>', lead: 'A página que procura não existe ou foi removida.', back: 'Voltar ao site', home: '/' },
  en: { title: 'Page not found', h1: 'Page not <em>found</em>', lead: 'The page you are looking for does not exist or has been removed.', back: 'Back to the website', home: '/en' },
  fr: { title: 'Page introuvable', h1: 'Page <em>introuvable</em>', lead: 'La page que vous cherchez n’existe pas ou a été supprimée.', back: 'Retour au site', home: '/fr' },
}

function notFound(lang: Lang) {
  const t = NF[lang]
  return html(`<!doctype html><html lang="${lang === 'pt' ? 'pt-PT' : lang}"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="robots" content="noindex"><title>${t.title} | Margarida A. Oliveira</title>
<link rel="stylesheet" href="/assets/css/style.css?v=61"></head>
<body class="legal-page"><main class="legal"><div class="legal__in"><p class="eyebrow">404</p>
<h1 class="legal__title">${t.h1}</h1><p class="legal__lead">${t.lead}</p>
<p style="margin-top:2rem"><a class="hero__btn hero__btn--solid" href="${t.home}">${t.back}</a></p></div></main></body></html>`, 'public, max-age=0, s-maxage=60', 404)
}
