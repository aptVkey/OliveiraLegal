import 'server-only'
import { createAdminClient, isAdminConfigured } from '@/lib/supabase/admin'
import { createClient } from '@/lib/supabase/server'
import { isSupabaseConfigured } from '@/lib/supabase/config'
import { renderPage, SLUG, type PageLink, type SitePage } from './render'

// Áreas ligadas a partir da página inicial: enquanto a página não estiver publicada,
// o visitante vai para os contactos em vez de ver um erro.
const HOME_AREAS = new Set([
  'direito-imobiliario', 'comercial-e-societario', 'familia-e-sucessoes',
  'direito-do-trabalho', 'contencioso-e-arbitragem', 'penal-e-penitenciario',
])

const COLS = 'slug, kind, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, published_at, updated_at, topic, reviewed_at'

const html = (body: string, cache: string, status = 200) =>
  new Response(body, { status, headers: { 'Content-Type': 'text/html; charset=utf-8', 'Cache-Control': cache } })

// Cada página só existe no seu endereço: guias em /guias, restantes em /servicos (sem conteúdo duplicado)
const belongs = (kind: string, section: 'servicos' | 'guias') => (kind === 'guia') === (section === 'guias')

export async function servePage(req: Request, parts: string[], section: 'servicos' | 'guias'): Promise<Response> {
  const slug = parts.join('/').toLowerCase()
  if (!SLUG.test(slug)) return notFound()

  // 1) Página publicada (pública, em cache na CDN; uma alteração no backoffice aparece em até 5 minutos)
  if (isAdminConfigured) {
    const db = createAdminClient()
    const [{ data: page, error }, { data: list }] = await Promise.all([
      db.rpc('site_page_public', { p_slug: slug }).maybeSingle<SitePage>(),
      db.rpc('site_pages_public_list'),
    ])
    if (error) console.error(`[${section}]`, error)
    if (page && belongs(page.kind, section)) {
      return html(renderPage(page, (list ?? []) as PageLink[]), 'public, max-age=0, s-maxage=300, stale-while-revalidate=86400')
    }
  }

  // 2) Rascunho: só a equipa, com sessão iniciada, vê a pré-visualização (nunca em cache nem indexada)
  if (isSupabaseConfigured) {
    const db = await createClient()
    const { data: { user } } = await db.auth.getUser()
    if (user) {
      const { data: draft } = await db.from('site_pages').select(COLS).eq('slug', slug).maybeSingle<SitePage>()
      if (draft && belongs(draft.kind, section)) {
        const { data: all } = await db.from('site_pages').select('slug, nav_label, kind, city, topic').order('sort').order('nav_label')
        const res = html(renderPage(draft, (all ?? []) as PageLink[], { preview: true }), 'private, no-store')
        res.headers.set('X-Robots-Tag', 'noindex, nofollow')
        return res
      }
    }
  }

  // 3) Ainda não publicada
  if (section === 'servicos' && HOME_AREAS.has(slug)) return Response.redirect(new URL('/#contactos', req.url), 302)
  return notFound()
}

function notFound() {
  return html(`<!doctype html><html lang="pt-PT"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="robots" content="noindex"><title>Página não encontrada | Margarida A. Oliveira</title>
<link rel="stylesheet" href="/assets/css/style.css?v=57"></head>
<body class="legal-page"><main class="legal"><div class="legal__in"><p class="eyebrow">Erro 404</p>
<h1 class="legal__title">Página não <em>encontrada</em></h1><p class="legal__lead">A página que procura não existe ou foi removida.</p>
<p style="margin-top:2rem"><a class="hero__btn hero__btn--solid" href="/">Voltar ao site</a></p></div></main></body></html>`, 'public, max-age=0, s-maxage=60', 404)
}
