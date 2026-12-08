import { createAdminClient, isAdminConfigured } from '@/lib/supabase/admin'
import { SITE } from '@/lib/site-pages/render'
import { ABOUT_PATH, HTML_LANG, isLang, LANGS, pathOf, type Lang } from '@/lib/site-pages/i18n'

export const dynamic = 'force-dynamic'

type Url = { loc: string; lastmod: string; alts: { lang: string; href: string }[] }

// Páginas iniciais nas três línguas (ligadas entre si por hreflang)
const HOMES: { lang: Lang; path: string }[] = [{ lang: 'pt', path: '/' }, { lang: 'en', path: '/en' }, { lang: 'fr', path: '/fr' }]
const HOME_LASTMOD = '2026-12-05'
const ABOUT_LASTMOD = '2026-12-08'

export async function GET() {
  let pages: { slug: string; kind: string; updated_at: string; lang: string | null; group_id: string | null }[] = []
  if (isAdminConfigured) {
    const { data, error } = await createAdminClient().rpc('site_pages_public_list')
    if (error) console.error('[sitemap]', error)
    pages = (data ?? []) as typeof pages
  }
  const homeAlts = HOMES.map(h => ({ lang: HTML_LANG[h.lang], href: `${SITE}${h.path}` }))
  const urls: Url[] = HOMES.map(h => ({ loc: `${SITE}${h.path}`, lastmod: HOME_LASTMOD, alts: homeAlts }))
  // Página «Sobre» nas três línguas
  const aboutAlts = LANGS.map(l => ({ lang: HTML_LANG[l], href: `${SITE}${ABOUT_PATH[l]}` }))
  for (const l of LANGS) urls.push({ loc: `${SITE}${ABOUT_PATH[l]}`, lastmod: ABOUT_LASTMOD, alts: aboutAlts })
  for (const p of pages) {
    const lang: Lang = isLang(p.lang) ? p.lang : 'pt'
    const group = pages.filter(o => p.group_id && o.group_id === p.group_id)
    urls.push({
      loc: `${SITE}${pathOf(p.kind, p.slug, lang)}`,
      lastmod: p.updated_at.slice(0, 10),
      alts: group.length > 1 ? group.map(o => ({ lang: HTML_LANG[isLang(o.lang) ? o.lang : 'pt'], href: `${SITE}${pathOf(o.kind, o.slug, isLang(o.lang) ? o.lang : 'pt')}` })) : [],
    })
  }
  const xml = `<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9" xmlns:xhtml="http://www.w3.org/1999/xhtml">
${urls.map(u => `  <url>\n    <loc>${u.loc}</loc>\n    <lastmod>${u.lastmod}</lastmod>\n${u.alts.map(a => `    <xhtml:link rel="alternate" hreflang="${a.lang}" href="${a.href}"/>\n`).join('')}  </url>`).join('\n')}
</urlset>
`
  return new Response(xml, { headers: { 'Content-Type': 'application/xml; charset=utf-8', 'Cache-Control': 'public, max-age=0, s-maxage=3600, stale-while-revalidate=86400' } })
}
