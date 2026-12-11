import 'server-only'

// Páginas do site geridas no backoffice (/servicos/... e /guias/...): HTML completo, com o mesmo aspeto
// e o mesmo consentimento de cookies da página inicial (public/index.html).

export const SITE = 'https://www.oliveiralegal.com'
export const SLUG = /^[a-z0-9]+(-[a-z0-9]+)*(\/[a-z0-9]+(-[a-z0-9]+)*)?$/

import { aboutOf, anchorOf, HTML_LANG, homeOf, isLang, LANG_NAME, LANGS, OG_LOCALE, pathOf, T, type Lang } from './i18n'

export type FaqItem = { q: string; a: string }
export type SitePage = {
  slug: string; kind: string; city: string; nav_label: string; title: string; meta_description: string
  eyebrow: string | null; h1: string; intro: string; body: string; faq: FaqItem[]
  published_at: string | null; updated_at: string; topic?: string | null; reviewed_at?: string | null
  lang?: string | null; group_id?: string | null
  // Base legal: o site só a recebe depois da revisão (função site_page_public, migração 0071); a pré-visualização mostra a proposta
  legal_basis?: string | null
}
export type PageLink = { slug: string; nav_label: string; kind: string; city: string; topic?: string | null; lang?: string | null; group_id?: string | null }
export type Alternate = { lang: Lang; href: string }

export { pathOf }
const langOf = (v: unknown): Lang => (isLang(v) ? v : 'pt')
const fmtDay = (d: string, locale: string) => new Intl.DateTimeFormat(locale, { day: 'numeric', month: 'long', year: 'numeric', timeZone: 'Europe/Lisbon' }).format(new Date(d.length === 10 ? `${d}T12:00:00Z` : d))

export const esc = (s: string) => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;')

// Texto simples → HTML: **negrito**, [texto](/ligacao) (só ligações internas, https ou e-mail/telefone)
function inline(s: string): string {
  return esc(s)
    .replace(/\*\*(.+?)\*\*/g, '<strong>$1</strong>')
    .replace(/\[([^\]]+)\]\(((?:\/|https:\/\/|mailto:|tel:)[^)\s]*)\)/g, (_, t: string, href: string) => {
      const ext = href.startsWith('https://') && !href.startsWith(SITE)
      return `<a class="link" href="${href}"${ext ? ' rel="noopener" target="_blank"' : ''}>${t}</a>`
    })
}

// Corpo da página: "## Título", "### Subtítulo", linhas "- " em lista, parágrafos separados por linha em branco
export function bodyHtml(src: string): string {
  const out: string[] = []
  for (const block of src.replace(/\r/g, '').split(/\n{2,}/)) {
    const lines = block.split('\n').map(l => l.trim()).filter(Boolean)
    if (!lines.length) continue
    if (lines.length === 1 && lines[0].startsWith('### ')) { out.push(`<h3>${inline(lines[0].slice(4))}</h3>`); continue }
    if (lines.length === 1 && lines[0].startsWith('## ')) { out.push(`<h2>${inline(lines[0].slice(3))}</h2>`); continue }
    // Parágrafo, lista simples ("- ") ou lista numerada ("1. ")
    let para: string[] = [], list: string[] = [], listTag: 'ul' | 'ol' = 'ul'
    const flushPara = () => { if (para.length) out.push(`<p>${para.map(inline).join(' ')}</p>`); para = [] }
    const flushList = () => { if (list.length) out.push(`<${listTag}>${list.map(i => `<li>${inline(i)}</li>`).join('')}</${listTag}>`); list = [] }
    for (const l of lines) {
      const ul = /^[-•]\s+/.test(l), ol = /^\d+[.)]\s+/.test(l)
      if (l.startsWith('## ') || l.startsWith('### ')) { flushPara(); flushList(); out.push(l.startsWith('### ') ? `<h3>${inline(l.slice(4))}</h3>` : `<h2>${inline(l.slice(3))}</h2>`) }
      else if (ul || ol) {
        flushPara()
        const tag = ol ? 'ol' : 'ul'
        if (list.length && tag !== listTag) flushList()
        listTag = tag
        list.push(l.replace(/^([-•]|\d+[.)])\s+/, ''))
      }
      else { flushList(); para.push(l) }
    }
    flushPara(); flushList()
  }
  return out.join('\n')
}

// Corpo das páginas de serviço: cada "## Título" abre uma secção (título à esquerda, conteúdo à direita)
export function sectionsHtml(src: string): string {
  const chunks: { title: string | null; body: string[] }[] = [{ title: null, body: [] }]
  for (const line of src.replace(/\r/g, '').split('\n')) {
    const m = /^##\s+(?!#)(.+)$/.exec(line.trim())
    if (m) chunks.push({ title: m[1], body: [] })
    else chunks[chunks.length - 1].body.push(line)
  }
  return chunks.filter(c => c.title || c.body.join('').trim()).map(c => `<section class="svcp-sec">
  <div class="svcp-sec__head">${c.title ? `<h2 class="svcp-sec__title">${inline(c.title)}</h2>` : ''}</div>
  <div class="svcp-sec__body svcp-prose">${bodyHtml(c.body.join('\n'))}</div>
</section>`).join('\n')
}

// Perguntas frequentes escritas no backoffice: blocos separados por linha em branco;
// 1.ª linha = pergunta, restantes = resposta
export function parseFaq(src: string): FaqItem[] {
  return src.replace(/\r/g, '').split(/\n{2,}/).map(b => b.trim()).filter(Boolean).map(b => {
    const [q, ...a] = b.split('\n')
    return { q: q.trim().replace(/^(P:|\?)\s*/i, ''), a: a.join(' ').trim().replace(/^R:\s*/i, '') }
  }).filter(f => f.q && f.a)
}
export const faqText = (faq: FaqItem[]) => faq.map(f => `${f.q}\n${f.a}`).join('\n\n')

const plain = (s: string) => s.replace(/\*\*(.+?)\*\*/g, '$1').replace(/\[([^\]]+)\]\([^)]*\)/g, '$1')

export const CONSENT = `<script>
/* Google Consent Mode v2 — tudo negado por defeito; o gestor de cookies atualiza conforme a escolha */
window.dataLayer=window.dataLayer||[];
function gtag(){dataLayer.push(arguments)}
(function(){
  var g=function(k){try{return localStorage.getItem('stcm.consent.'+k)==='true'?'granted':'denied'}catch(e){return 'denied'}};
  gtag('consent','default',{analytics_storage:g('analytics'),ad_storage:g('marketing'),ad_user_data:g('marketing'),ad_personalization:g('marketing'),functionality_storage:'granted',security_storage:'granted',wait_for_update:500});
  gtag('set','ads_data_redaction',true);
  gtag('set','url_passthrough',true);
})();
</script>
<script async src="https://www.googletagmanager.com/gtm.js?id=GTM-PMW4M3RW"></script>
<script>gtag('js', new Date());</script>`

export const ARROW = '<svg aria-hidden="true" viewBox="0 0 24 24"><path d="M4 12H20M13 5L20 12L13 19" fill="none" stroke="currentColor" stroke-width="1.4"/></svg>'

// Rodapé das páginas do site: todas as localidades e áreas publicadas na língua, para que qualquer página
// fique a um clique das outras (ajuda o Google a encontrar e indexar todas)
export function footerHtml(lang: Lang, list: PageLink[]): string {
  const t = T[lang]
  const same = list.filter(o => langOf(o.lang) === lang)
  const links = (items: PageLink[]) => items.map(o => `<li><a class="link" href="${pathOf(o.kind, o.slug, lang)}">${esc(o.kind === 'cidade' ? o.city : o.nav_label)}</a></li>`).join('')
  const places = same.filter(o => o.kind === 'cidade')
  const areas = same.filter(o => o.kind === 'servico')
  return `<footer class="legal-foot">
  ${places.length || areas.length ? `<div class="svcp-wrap legal-foot__map">
    ${places.length ? `<nav aria-labelledby="foot-places"><p id="foot-places" class="legal-foot__h">${t.footPlaces}</p><ul>${links(places)}</ul></nav>` : ''}
    ${areas.length ? `<nav aria-labelledby="foot-areas"><p id="foot-areas" class="legal-foot__h">${t.practiceAreas}</p><ul>${links(areas)}</ul></nav>` : ''}
  </div>` : ''}
  <div class="svcp-wrap legal-foot__in">
    <span>© ${new Date().getFullYear()} Margarida A. Oliveira · ${t.jobTitle}</span>
    <nav aria-label="${t.footerAria}"><a class="link" href="${homeOf(lang)}">${t.homePage}</a><a class="link" href="${aboutOf(lang)}">${t.about}</a><a class="link" href="${anchorOf(lang, 'contactos')}">${t.contacts}</a></nav>
  </div>
</footer>`
}

export function renderPage(p: SitePage, others: PageLink[], opts: { preview?: boolean; alternates?: Alternate[] } = {}): string {
  const lang = langOf(p.lang)
  const t = T[lang]
  const isGuide = p.kind === 'guia'
  const url = `${SITE}${pathOf(p.kind, p.slug, lang)}`
  const home = homeOf(lang)
  const faq = (Array.isArray(p.faq) ? p.faq : []).filter(f => f && f.q && f.a)
  // Só páginas da mesma língua nas ligações internas
  const same = others.filter(o => langOf(o.lang) === lang)
  // Tema e subtema (ex.: "familia-e-sucessoes/divorcio-e-filhos"): o tema liga à página de serviço; o subtema agrupa os guias
  const root = (topic?: string | null) => (topic ? topic.split('/')[0] : null)
  const parent = isGuide ? same.find(o => o.kind === 'servico' && p.topic && o.topic === root(p.topic)) : undefined
  const isPlace = p.kind === 'cidade'
  // Localidades: Início / Advogados em X (sem nível intermédio)
  const crumb = isGuide
    ? { name: parent?.nav_label ?? t.guides, href: parent ? pathOf(parent.kind, parent.slug, lang) : anchorOf(lang, 'servicos') }
    : isPlace ? null : { name: t.practiceAreas, href: anchorOf(lang, 'servicos') }
  // Versões noutras línguas (hreflang) e seletor de língua
  const alts = (opts.alternates ?? []).filter(a => a.lang !== lang)
  const all: Alternate[] = [{ lang, href: pathOf(p.kind, p.slug, lang) }, ...alts]
  const xDefault = all.find(a => a.lang === 'pt') ?? all[0]
  const switcher = LANGS.map(l => {
    const target = all.find(a => a.lang === l)?.href ?? homeOf(l)
    return l === lang
      ? `<span aria-current="true" title="${LANG_NAME[l]}">${l.toUpperCase()}</span>`
      : `<a href="${target}" hreflang="${HTML_LANG[l]}" lang="${HTML_LANG[l]}" title="${LANG_NAME[l]}">${l.toUpperCase()}</a>`
  }).join('')

  const ld: object[] = [
    isGuide ? {
      '@context': 'https://schema.org', '@type': 'Article', '@id': `${url}#artigo`,
      headline: p.h1, description: plain(p.meta_description), url, mainEntityOfPage: url, inLanguage: HTML_LANG[lang],
      image: `${SITE}/assets/brand/og-image.jpg`,
      author: { '@type': 'Person', '@id': `${SITE}/#margarida`, name: 'Margarida A. Oliveira', jobTitle: t.jobTitle },
      publisher: { '@id': `${SITE}/#escritorio` },
      ...(p.published_at ? { datePublished: p.published_at } : {}), dateModified: p.updated_at,
      ...(p.reviewed_at ? { reviewedBy: { '@id': `${SITE}/#margarida` }, lastReviewed: p.reviewed_at } : {}),
    } : {
      '@context': 'https://schema.org', '@type': 'Service', '@id': `${url}#servico`,
      name: p.nav_label, serviceType: p.nav_label, url, description: plain(p.meta_description), inLanguage: HTML_LANG[lang],
      provider: { '@id': `${SITE}/#escritorio` },
      areaServed: isPlace
        ? [{ '@type': 'Place', name: p.city }, { '@type': 'City', name: 'Albufeira' }]
        : [{ '@type': 'City', name: p.city }, { '@type': 'AdministrativeArea', name: 'Algarve' }],
    },
    {
      '@context': 'https://schema.org', '@type': 'BreadcrumbList',
      itemListElement: [
        { '@type': 'ListItem', position: 1, name: t.home, item: `${SITE}${home}` },
        ...(crumb ? [{ '@type': 'ListItem', position: 2, name: crumb.name, item: `${SITE}${crumb.href}` }] : []),
        { '@type': 'ListItem', position: crumb ? 3 : 2, name: p.nav_label, item: url },
      ],
    },
  ]
  if (faq.length) ld.push({
    '@context': 'https://schema.org', '@type': 'FAQPage', inLanguage: HTML_LANG[lang],
    mainEntity: faq.map(f => ({ '@type': 'Question', name: plain(f.q), acceptedAnswer: { '@type': 'Answer', text: plain(f.a) } })),
  })
  const json = (o: object) => JSON.stringify(o).replace(/</g, '\\u003c')
  // Num guia: os guias do mesmo (sub)tema; na página de serviço: todos os guias do tema, incluindo os subtemas
  const guides = same.filter(o => o.kind === 'guia' && o.slug !== p.slug && p.topic && (isGuide ? o.topic === p.topic : root(o.topic) === p.topic))
  const services = same.filter(o => o.kind === 'servico' && o.slug !== p.slug)
  const places = isPlace ? same.filter(o => o.kind === 'cidade' && o.slug !== p.slug) : []
  const linkList = (items: PageLink[]) => `<ul class="svcp-related__list">${items.map(o => `<li><a href="${pathOf(o.kind, o.slug, lang)}"><span>${esc(o.nav_label)}</span>${ARROW}</a></li>`).join('')}</ul>`
  const book = anchorOf(lang, 'contactos')

  return `<!doctype html>
<html lang="${HTML_LANG[lang]}">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>${esc(p.title)}</title>
<meta name="description" content="${esc(plain(p.meta_description))}">
<link rel="canonical" href="${url}">
${opts.preview ? '' : [...all.map(a => `<link rel="alternate" hreflang="${HTML_LANG[a.lang]}" href="${SITE}${a.href}">`), `<link rel="alternate" hreflang="x-default" href="${SITE}${xDefault.href}">`].join('\n')}
<meta name="robots" content="${opts.preview ? 'noindex, nofollow' : 'index, follow, max-image-preview:large'}">
<meta name="theme-color" content="#F3EFE5">
<meta property="og:site_name" content="Margarida A. Oliveira · ${t.jobTitle}">
<meta property="og:title" content="${esc(p.title)}">
<meta property="og:description" content="${esc(plain(p.meta_description))}">
<meta property="og:type" content="${isGuide ? 'article' : 'website'}">
<meta property="og:url" content="${url}">
<meta property="og:locale" content="${OG_LOCALE[lang]}">
<meta property="og:image" content="${SITE}/assets/brand/og-image.jpg">
<meta property="og:image:width" content="1200">
<meta property="og:image:height" content="630">
<meta name="twitter:card" content="summary_large_image">
<link rel="icon" href="/assets/brand/favicon.svg" type="image/svg+xml">
<link rel="stylesheet" href="/assets/vendor/silktide/silktide-consent-manager.css?v=2">
<link rel="stylesheet" href="/assets/css/style.css?v=61">
${ld.map(o => `<script type="application/ld+json">${json(o)}</script>`).join('\n')}
${CONSENT}
</head>
<body class="legal-page svcp-page">
${opts.preview ? `<p class="svcp-preview">${t.preview}</p>` : ''}
<a class="skip" href="#conteudo">${t.skip}</a>
<header class="svcp-head">
  <div class="svcp-wrap svcp-head__in">
    <a class="svcp-head__brand" href="${home}" aria-label="${t.homeAria}"><img class="svcp-head__logo" src="/assets/brand/logo-site.svg" alt="" width="820" height="236"></a>
    <nav class="svcp-head__nav" aria-label="${t.navAria}"><a class="link" href="${anchorOf(lang, 'servicos')}">${t.practiceAreas}</a><a class="link" href="${aboutOf(lang)}">${t.about}</a><a class="link" href="${book}">${t.contacts}</a></nav>
    <nav class="lang-switch" aria-label="${t.langAria}">${switcher}</nav>
    <a class="hero__btn hero__btn--solid svcp-head__cta" href="${book}" data-cta="marcar">${t.book}${ARROW}</a>
  </div>
</header>
<main id="conteudo">
  <section class="svcp-hero">
    <div class="svcp-wrap svcp-hero__grid">
      <div class="svcp-hero__main">
        <nav class="svcp-crumbs" aria-label="${t.crumbsAria}"><a class="link" href="${home}">${t.home}</a><span aria-hidden="true">/</span>${crumb ? `<a class="link" href="${crumb.href}">${esc(crumb.name)}</a><span aria-hidden="true">/</span>` : ''}<span aria-current="page">${esc(p.nav_label)}</span></nav>
        ${p.eyebrow ? `<p class="eyebrow svcp-eyebrow">${esc(p.eyebrow)}</p>` : ''}
        <h1 class="svcp-title">${esc(p.h1)}</h1>
        ${isGuide && p.reviewed_at ? `<p class="svcp-byline"><img src="/assets/img/margarida-avatar.webp" alt="" width="240" height="240">${t.reviewedBy('Margarida A. Oliveira', `<time datetime="${p.reviewed_at}">${fmtDay(p.reviewed_at, t.dateLocale)}</time>`)}</p>` : ''}
        <div class="svcp-lead">${bodyHtml(p.intro)}</div>
        <div class="svcp-actions">
          <a class="hero__btn hero__btn--solid" href="${book}" data-cta="marcar">${t.book}${ARROW}</a>
          <a class="svcp-call" href="tel:+351289572354">${t.orCall} <span>289 572 354</span></a>
        </div>
      </div>
      <aside class="svcp-card" aria-label="${t.firstConsult}">
        <div class="svcp-card__who">
          <img class="svcp-card__avatar svcp-card__avatar--logo" src="/assets/brand/favicon.svg" alt="" width="256" height="256">
          <div><p class="svcp-card__name">Margarida A. Oliveira</p><p class="svcp-card__role">${t.role}</p></div>
        </div>
        <p class="eyebrow svcp-card__eyebrow">${t.firstConsult}</p>
        <ul class="svcp-card__list">
${t.cardList.map(i => `          <li>${i}</li>`).join('\n')}
        </ul>
        <p class="svcp-card__contact"><a class="link" href="tel:+351289572354">289 572 354</a> <small>${t.landline}</small><br><a class="link" href="mailto:geral@oliveiralegal.com">geral@oliveiralegal.com</a><br><span>${t.hours}</span></p>
      </aside>
    </div>
  </section>

  <div class="svcp-wrap svcp-content">
${sectionsHtml(p.body)}

  ${p.legal_basis?.trim() ? `<section class="svcp-sec svcp-legal" aria-labelledby="legal-title">
    <div class="svcp-sec__head"><h2 id="legal-title" class="svcp-sec__title">${t.legalTitle}</h2></div>
    <div class="svcp-sec__body svcp-prose">${bodyHtml(p.legal_basis)}</div>
  </section>` : ''}

  ${faq.length ? `<section class="svcp-sec" aria-labelledby="faq-title">
    <div class="svcp-sec__head"><h2 id="faq-title" class="svcp-sec__title">${t.faqTitle}</h2></div>
    <div class="svcp-sec__body">
      <div class="faq__list svcp-faq">
${faq.map(f => `        <details class="faq__item">
          <summary><span class="faq__q">${esc(f.q)}</span><span class="faq__icon" aria-hidden="true"></span></summary>
          <div class="faq__a svcp-prose"><p>${inline(f.a)}</p></div>
        </details>`).join('\n')}
      </div>
    </div>
  </section>` : ''}

  ${isGuide && parent ? `<aside class="svcp-sec svcp-related" aria-labelledby="area-title">
    <div class="svcp-sec__head"><h2 id="area-title" class="svcp-sec__title">${t.helpTitle}</h2></div>
    <div class="svcp-sec__body svcp-prose">
      <p>${t.helpText(`<a href="${pathOf(parent.kind, parent.slug, lang)}">${esc(parent.nav_label)}</a>`)}</p>
    </div>
  </aside>` : ''}

  ${guides.length ? `<nav class="svcp-sec svcp-related" aria-labelledby="guides-title">
    <div class="svcp-sec__head"><h2 id="guides-title" class="svcp-sec__title">${isGuide ? t.otherGuides : t.guidesAndFaq}</h2></div>
    <div class="svcp-sec__body">${linkList(guides)}</div>
  </nav>` : ''}

  ${places.length ? `<nav class="svcp-sec svcp-related" aria-labelledby="places-title">
    <div class="svcp-sec__head"><h2 id="places-title" class="svcp-sec__title">${t.otherPlaces}</h2></div>
    <div class="svcp-sec__body">${linkList(places)}</div>
  </nav>` : ''}

  ${!isGuide && services.length ? `<nav class="svcp-sec svcp-related" aria-labelledby="rel-title">
    <div class="svcp-sec__head"><h2 id="rel-title" class="svcp-sec__title">${isPlace ? t.practiceAreas : t.otherAreas}</h2></div>
    <div class="svcp-sec__body">${linkList(services)}</div>
  </nav>` : ''}
  </div>

  <section class="svcp-cta" data-tone="dark">
    <div class="svcp-wrap svcp-cta__grid">
      <h2 class="svcp-cta__title">${t.ctaTitle}</h2>
      <div class="svcp-cta__body">
        <p>${t.ctaText}</p>
        <div class="svcp-actions">
          <a class="hero__btn svcp-btn-inv" href="${book}" data-cta="marcar">${t.book}${ARROW}</a>
          <a class="hero__btn svcp-btn-ghost" href="mailto:geral@oliveiralegal.com">geral@oliveiralegal.com</a>
        </div>
        <p class="svcp-addr">Rua Pedro Álvares Cabral, Edf. Caravela, n.º&nbsp;14, 1.º&nbsp;I, 8200-169 Albufeira, Portugal · <a class="link" href="tel:+351289572354">289 572 354</a> <small>${t.landline}</small></p>
      </div>
    </div>
  </section>
</main>
${footerHtml(lang, same)}
<script src="/assets/vendor/silktide/silktide-consent-manager.js?v=2" defer></script>
<script src="/assets/js/cookies.js?v=4" defer></script>
<script src="/assets/js/track.js?v=2" defer></script>
<script src="/assets/js/whatsapp.js?v=1" defer></script>
</body>
</html>`
}
