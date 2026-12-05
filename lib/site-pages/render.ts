import 'server-only'

// Páginas do site geridas no backoffice (/servicos/...): HTML completo, com o mesmo aspeto
// e o mesmo consentimento de cookies da página inicial (public/index.html).

export const SITE = 'https://www.oliveiralegal.com'
export const SLUG = /^[a-z0-9]+(-[a-z0-9]+)*(\/[a-z0-9]+(-[a-z0-9]+)*)?$/

export type FaqItem = { q: string; a: string }
export type SitePage = {
  slug: string; kind: string; city: string; nav_label: string; title: string; meta_description: string
  eyebrow: string | null; h1: string; intro: string; body: string; faq: FaqItem[]
  published_at: string | null; updated_at: string
}
export type PageLink = { slug: string; nav_label: string; kind: string; city: string }

const esc = (s: string) => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;')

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
    let para: string[] = [], list: string[] = []
    const flush = () => {
      if (para.length) out.push(`<p>${para.map(inline).join(' ')}</p>`)
      if (list.length) out.push(`<ul>${list.map(i => `<li>${inline(i)}</li>`).join('')}</ul>`)
      para = []; list = []
    }
    for (const l of lines) {
      if (l.startsWith('## ') || l.startsWith('### ')) { flush(); out.push(l.startsWith('### ') ? `<h3>${inline(l.slice(4))}</h3>` : `<h2>${inline(l.slice(3))}</h2>`) }
      else if (/^[-•]\s+/.test(l)) { if (para.length) { out.push(`<p>${para.map(inline).join(' ')}</p>`); para = [] } list.push(l.replace(/^[-•]\s+/, '')) }
      else { if (list.length) { out.push(`<ul>${list.map(i => `<li>${inline(i)}</li>`).join('')}</ul>`); list = [] } para.push(l) }
    }
    flush()
  }
  return out.join('\n')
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

const CONSENT = `<script>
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

const ARROW = '<svg aria-hidden="true" viewBox="0 0 24 24"><path d="M4 12H20M13 5L20 12L13 19" fill="none" stroke="currentColor" stroke-width="1.4"/></svg>'

export function renderPage(p: SitePage, others: PageLink[], opts: { preview?: boolean } = {}): string {
  const url = `${SITE}/servicos/${p.slug}`
  const faq = (Array.isArray(p.faq) ? p.faq : []).filter(f => f && f.q && f.a)
  const ld: object[] = [
    {
      '@context': 'https://schema.org', '@type': 'Service', '@id': `${url}#servico`,
      name: p.nav_label, serviceType: p.nav_label, url, description: plain(p.meta_description),
      provider: { '@id': `${SITE}/#escritorio` },
      areaServed: [{ '@type': 'City', name: p.city }, { '@type': 'AdministrativeArea', name: 'Algarve' }],
    },
    {
      '@context': 'https://schema.org', '@type': 'BreadcrumbList',
      itemListElement: [
        { '@type': 'ListItem', position: 1, name: 'Início', item: `${SITE}/` },
        { '@type': 'ListItem', position: 2, name: 'Áreas de prática', item: `${SITE}/#servicos` },
        { '@type': 'ListItem', position: 3, name: p.nav_label, item: url },
      ],
    },
  ]
  if (faq.length) ld.push({
    '@context': 'https://schema.org', '@type': 'FAQPage',
    mainEntity: faq.map(f => ({ '@type': 'Question', name: plain(f.q), acceptedAnswer: { '@type': 'Answer', text: plain(f.a) } })),
  })
  const json = (o: object) => JSON.stringify(o).replace(/</g, '\\u003c')
  const related = others.filter(o => o.slug !== p.slug)

  return `<!doctype html>
<html lang="pt-PT">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>${esc(p.title)}</title>
<meta name="description" content="${esc(plain(p.meta_description))}">
<link rel="canonical" href="${url}">
<meta name="robots" content="${opts.preview ? 'noindex, nofollow' : 'index, follow, max-image-preview:large'}">
<meta name="theme-color" content="#F3EFE5">
<meta property="og:site_name" content="Margarida A. Oliveira · Advogada">
<meta property="og:title" content="${esc(p.title)}">
<meta property="og:description" content="${esc(plain(p.meta_description))}">
<meta property="og:type" content="website">
<meta property="og:url" content="${url}">
<meta property="og:locale" content="pt_PT">
<meta property="og:image" content="${SITE}/assets/brand/og-image.jpg">
<meta property="og:image:width" content="1200">
<meta property="og:image:height" content="630">
<meta name="twitter:card" content="summary_large_image">
<link rel="icon" href="/assets/brand/favicon.svg" type="image/svg+xml">
<link rel="stylesheet" href="/assets/vendor/silktide/silktide-consent-manager.css?v=2">
<link rel="stylesheet" href="/assets/css/style.css?v=45">
${ld.map(o => `<script type="application/ld+json">${json(o)}</script>`).join('\n')}
${CONSENT}
</head>
<body class="legal-page svcp-page">
${opts.preview ? '<p class="svcp-preview">Pré-visualização · esta página ainda não está publicada e só a equipa a vê.</p>' : ''}
<a class="skip" href="#conteudo">Saltar para o conteúdo</a>
<header class="legal-nav">
  <a class="legal-nav__brand" href="/" aria-label="Margarida A. Oliveira — página inicial"><img class="nav__logo" src="/assets/brand/logo-site.svg" alt="" width="820" height="236"></a>
  <a class="hero__btn hero__btn--solid svcp-nav-cta" href="/#contactos">Marcar consulta${ARROW}</a>
</header>
<main id="conteudo">
  <section class="svcp-hero">
    <div class="svcp-in">
      <nav class="svcp-crumbs" aria-label="Localização"><a class="link" href="/">Início</a><span aria-hidden="true">/</span><a class="link" href="/#servicos">Áreas de prática</a><span aria-hidden="true">/</span><span aria-current="page">${esc(p.nav_label)}</span></nav>
      ${p.eyebrow ? `<p class="eyebrow">${esc(p.eyebrow)}</p>` : ''}
      <h1 class="svcp-title">${esc(p.h1)}</h1>
      <div class="svcp-lead">${bodyHtml(p.intro)}</div>
      <div class="svcp-actions">
        <a class="hero__btn hero__btn--solid" href="/#contactos" data-cta="marcar">Marcar consulta${ARROW}</a>
        <a class="hero__btn" href="tel:+351289572354">Ligar 289 572 354</a>
      </div>
      <ul class="hero__trust svcp-trust" aria-label="Garantias"><li>Sigilo profissional</li><li>Online ou presencial</li><li>Albufeira, Algarve</li><li>+15 anos de experiência</li></ul>
    </div>
  </section>

  <section class="legal svcp-body">
    <div class="legal__in">
${bodyHtml(p.body)}
    </div>
  </section>

  ${faq.length ? `<section class="svcp-faq" aria-labelledby="faq-title">
    <div class="legal__in">
      <h2 id="faq-title" class="svcp-h2">Perguntas frequentes</h2>
      <div class="faq__list svcp-faq__list">
${faq.map(f => `        <details class="faq__item">
          <summary><span class="faq__q">${esc(f.q)}</span><span class="faq__icon" aria-hidden="true"></span></summary>
          <div class="faq__a"><p>${inline(f.a)}</p></div>
        </details>`).join('\n')}
      </div>
    </div>
  </section>` : ''}

  <section class="svcp-cta" data-tone="dark">
    <div class="legal__in">
      <h2 class="svcp-h2">Fale connosco sobre o seu caso</h2>
      <p>Consultas presenciais no escritório em Albufeira ou online, por videochamada. Respondemos com a brevidade possível.</p>
      <div class="svcp-actions">
        <a class="hero__btn svcp-btn-inv" href="/#contactos" data-cta="marcar">Marcar consulta${ARROW}</a>
        <a class="hero__btn svcp-btn-ghost" href="mailto:geral@oliveiralegal.com">geral@oliveiralegal.com</a>
      </div>
      <p class="svcp-addr">Rua Pedro Álvares Cabral, Edf. Caravela, n.º&nbsp;14, 1.º&nbsp;I, 8200-169 Albufeira · <a class="link" href="tel:+351289572354">289 572 354</a> <small>(chamada para a rede fixa nacional)</small> · Segunda a sexta, 9h00 – 18h00</p>
    </div>
  </section>

  ${related.length ? `<nav class="svcp-related" aria-label="Outras áreas de prática">
    <div class="legal__in">
      <p class="eyebrow">Outras áreas de prática</p>
      <ul>${related.map(o => `<li><a class="link" href="/servicos/${o.slug}">${esc(o.nav_label)}</a></li>`).join('')}</ul>
    </div>
  </nav>` : ''}
</main>
<footer class="legal-foot">
  <div class="legal-foot__in">
    <span>© ${new Date().getFullYear()} Margarida A. Oliveira · Advogada</span>
    <nav aria-label="Ligações"><a class="link" href="/">Página inicial</a><a class="link" href="/#contactos">Contactos</a></nav>
  </div>
</footer>
<script src="/assets/vendor/silktide/silktide-consent-manager.js?v=2" defer></script>
<script src="/assets/js/cookies.js?v=3" defer></script>
<script src="/assets/js/track.js?v=1" defer></script>
</body>
</html>`
}
