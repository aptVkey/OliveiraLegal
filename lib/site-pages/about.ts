import 'server-only'
import { createAdminClient, isAdminConfigured } from '@/lib/supabase/admin'
import { ABOUT_PATH, anchorOf, HTML_LANG, homeOf, isLang, LANG_NAME, LANGS, OG_LOCALE, pathOf, T, type Lang } from './i18n'
import { ARROW, CONSENT, esc, SITE, type PageLink } from './render'

// Página «Sobre» da Dra. Margarida A. Oliveira (/sobre, /en/about, /fr/a-propos).
// Conteúdo fixo no código: percurso (LinkedIn), inscrição (Ordem dos Advogados) e temas das opiniões no Google,
// resumidos sem nomes, citações nem classificações (sigilo e regras de publicidade da Ordem).

type Item = { when: string; what: string; where?: string }
type Copy = {
  title: string; meta: string; crumb: string; eyebrow: string; lead: string[]
  photoAlt: string; oaTitle: string; oa: [string, string][]
  pathTitle: string; path: string[]; timeline: Item[]
  eduTitle: string; edu: Item[]
  howTitle: string; how: string[]
  clientsTitle: string; clientsIntro: string; clients: [string, string][]; clientsNote: string
  areasTitle: string
}

const C: Record<Lang, Copy> = {
  pt: {
    title: 'Sobre Margarida A. Oliveira · Advogada em Albufeira',
    meta: 'Advogada inscrita na Ordem desde 2010, formada na Universidade Católica Portuguesa. Percurso, formação e forma de trabalhar, em Albufeira.',
    crumb: 'Sobre', eyebrow: 'Sobre a advogada',
    lead: [
      'Advogada inscrita na Ordem dos Advogados desde 2010, com escritório em Albufeira e clientes em todo o Algarve.',
      'Antes de se fixar no Algarve, trabalhou numa sociedade de advogados, numa instituição financeira e na Universidade Católica Portuguesa. Hoje acompanha pessoalmente cada assunto, do primeiro contacto à conclusão.',
    ],
    photoAlt: 'Margarida A. Oliveira na sua biblioteca',
    oaTitle: 'Ordem dos Advogados',
    oa: [['Cédula profissional', '49484L'], ['Conselho Regional', 'Faro'], ['Inscrita desde', '19 de novembro de 2010']],
    pathTitle: 'Percurso',
    path: [
      'Começou a advogar em Lisboa, na Ferreira Lima Advogados Associados, nos departamentos de contencioso, societário, comercial e laboral. Seguiram-se dois anos como jurista na RCI Bank and Services e, entre 2015 e 2016, a colaboração com a Universidade Católica Portuguesa na preparação de propostas de decisão em processos de contraordenação.',
      'Conhece por isso os vários lados de um processo: o do advogado, o da empresa e o de quem tem de decidir. É essa experiência que traz para cada caso.',
    ],
    timeline: [
      { when: 'Hoje', what: 'Advogada em prática individual', where: 'Albufeira' },
      { when: '2015 – 2016', what: 'Jurista · propostas de decisão em processos de contraordenação', where: 'Universidade Católica Portuguesa, Lisboa' },
      { when: '2012 – 2014', what: 'Jurista', where: 'RCI Bank and Services, Lisboa' },
      { when: '2011 – 2012', what: 'Advogada · contencioso, societário, comercial e laboral', where: 'Ferreira Lima Advogados Associados, Lisboa' },
    ],
    eduTitle: 'Formação',
    edu: [
      { when: '2010', what: 'Inscrição na Ordem dos Advogados' },
      { when: '2008', what: 'Pós-graduação em Direito Administrativo e Contratação Pública', where: 'Universidade Católica Portuguesa' },
      { when: '2007', what: 'Licenciatura em Direito', where: 'Universidade Católica Portuguesa' },
    ],
    howTitle: 'Como trabalha',
    how: [
      'Cada assunto é acompanhado pela própria advogada, do início ao fim. Começa por ouvir: perceber o contexto, os documentos e o que é importante para o cliente.',
      'Antes de avançar, explica as opções, os riscos e os prazos em linguagem clara e apresenta uma proposta de honorários por escrito. As consultas são presenciais, no escritório em Albufeira, ou online, por videochamada.',
    ],
    clientsTitle: 'O que os clientes destacam',
    clientsIntro: 'Nas opiniões deixadas no perfil do escritório no Google, os clientes voltam quase sempre aos mesmos pontos:',
    clients: [
      ['Disponibilidade', 'tempo para ouvir, esclarecer dúvidas e responder.'],
      ['Acompanhamento', 'a sensação de estar acompanhado em todas as fases.'],
      ['Conhecimento técnico', 'profissionalismo e domínio das questões, explicados com clareza.'],
      ['Dedicação', 'empenho visível no trabalho de cada caso.'],
    ],
    clientsNote: 'Por respeito ao sigilo profissional, não publicamos nomes nem detalhes de clientes.',
    areasTitle: 'Áreas de prática',
  },
  en: {
    title: 'About Margarida A. Oliveira · Lawyer in Albufeira',
    meta: 'Lawyer registered with the Portuguese Bar since 2010, educated at the Catholic University of Portugal. Career, training and way of working in Albufeira.',
    crumb: 'About', eyebrow: 'About the lawyer',
    lead: [
      'A lawyer registered with the Portuguese Bar Association since 2010, with an office in Albufeira and clients across the Algarve.',
      'Before settling in the Algarve, she worked at a law firm, at a financial institution and at the Catholic University of Portugal. Today she personally handles every matter, from the first contact to the end.',
    ],
    photoAlt: 'Margarida A. Oliveira in her library',
    oaTitle: 'Portuguese Bar Association',
    oa: [['Professional licence', '49484L'], ['Regional Council', 'Faro'], ['Registered since', '19 November 2010']],
    pathTitle: 'Career',
    path: [
      'She began practising in Lisbon at Ferreira Lima Advogados Associados, in the litigation, corporate, commercial and employment departments. She then spent two years as in-house counsel at RCI Bank and Services and, from 2015 to 2016, worked with the Catholic University of Portugal preparing draft decisions in administrative offence proceedings.',
      'She therefore knows every side of a case: the lawyer’s, the company’s and that of whoever has to decide. That experience is what she brings to each matter.',
    ],
    timeline: [
      { when: 'Today', what: 'Lawyer in private practice', where: 'Albufeira' },
      { when: '2015 – 2016', what: 'Legal adviser · draft decisions in administrative offence proceedings', where: 'Catholic University of Portugal, Lisbon' },
      { when: '2012 – 2014', what: 'In-house legal counsel', where: 'RCI Bank and Services, Lisbon' },
      { when: '2011 – 2012', what: 'Lawyer · litigation, corporate, commercial and employment', where: 'Ferreira Lima Advogados Associados, Lisbon' },
    ],
    eduTitle: 'Education',
    edu: [
      { when: '2010', what: 'Admitted to the Portuguese Bar Association' },
      { when: '2008', what: 'Postgraduate degree in Administrative Law and Public Procurement', where: 'Catholic University of Portugal' },
      { when: '2007', what: 'Law degree', where: 'Catholic University of Portugal' },
    ],
    howTitle: 'How she works',
    how: [
      'Every matter is handled by the lawyer herself, from start to finish. It begins with listening: understanding the context, the documents and what matters to the client.',
      'Before going ahead, she explains the options, risks and timescales in plain language and sends a written fee proposal. Consultations take place at the office in Albufeira or online, by video call.',
    ],
    clientsTitle: 'What clients value',
    clientsIntro: 'In the reviews left on the office’s Google profile, clients keep coming back to the same points:',
    clients: [
      ['Availability', 'time to listen, clear up doubts and reply.'],
      ['Support', 'feeling accompanied at every stage.'],
      ['Expertise', 'professionalism and command of the issues, explained clearly.'],
      ['Dedication', 'visible commitment to each case.'],
    ],
    clientsNote: 'Out of respect for professional confidentiality, we do not publish client names or details.',
    areasTitle: 'Practice areas',
  },
  fr: {
    title: 'À propos de Margarida A. Oliveira · Avocate à Albufeira',
    meta: 'Avocate inscrite à l’Ordre des avocats portugais depuis 2010, diplômée de l’Université catholique portugaise. Parcours, formation et méthode de travail.',
    crumb: 'À propos', eyebrow: 'À propos de l’avocate',
    lead: [
      'Avocate inscrite à l’Ordre des avocats portugais depuis 2010, avec un cabinet à Albufeira et des clients dans tout l’Algarve.',
      'Avant de s’installer en Algarve, elle a travaillé dans un cabinet d’avocats, dans un établissement financier et à l’Université catholique portugaise. Aujourd’hui, elle suit personnellement chaque dossier, du premier contact à son issue.',
    ],
    photoAlt: 'Margarida A. Oliveira dans sa bibliothèque',
    oaTitle: 'Ordre des avocats portugais',
    oa: [['Numéro professionnel', '49484L'], ['Conseil régional', 'Faro'], ['Inscrite depuis le', '19 novembre 2010']],
    pathTitle: 'Parcours',
    path: [
      'Elle a commencé à exercer à Lisbonne, chez Ferreira Lima Advogados Associados, dans les départements contentieux, sociétés, commercial et droit du travail. Elle a ensuite été juriste pendant deux ans chez RCI Bank and Services puis, de 2015 à 2016, a collaboré avec l’Université catholique portugaise à la préparation de projets de décision dans des procédures de contravention administrative.',
      'Elle connaît donc tous les côtés d’un dossier : celui de l’avocat, celui de l’entreprise et celui de l’autorité qui décide. C’est cette expérience qu’elle met au service de chaque affaire.',
    ],
    timeline: [
      { when: 'Aujourd’hui', what: 'Avocate à titre individuel', where: 'Albufeira' },
      { when: '2015 – 2016', what: 'Juriste · projets de décision en matière de contraventions administratives', where: 'Université catholique portugaise, Lisbonne' },
      { when: '2012 – 2014', what: 'Juriste d’entreprise', where: 'RCI Bank and Services, Lisbonne' },
      { when: '2011 – 2012', what: 'Avocate · contentieux, sociétés, commercial et droit du travail', where: 'Ferreira Lima Advogados Associados, Lisbonne' },
    ],
    eduTitle: 'Formation',
    edu: [
      { when: '2010', what: 'Inscription à l’Ordre des avocats portugais' },
      { when: '2008', what: 'Diplôme de troisième cycle en droit administratif et marchés publics', where: 'Université catholique portugaise' },
      { when: '2007', what: 'Licence en droit', where: 'Université catholique portugaise' },
    ],
    howTitle: 'Sa façon de travailler',
    how: [
      'Chaque dossier est suivi par l’avocate elle-même, du début à la fin. Tout commence par l’écoute : comprendre le contexte, les documents et ce qui compte pour le client.',
      'Avant d’agir, elle explique les options, les risques et les délais en termes clairs et remet une proposition d’honoraires écrite. Les consultations ont lieu au cabinet à Albufeira ou en ligne, par visioconférence.',
    ],
    clientsTitle: 'Ce que les clients apprécient',
    clientsIntro: 'Dans les avis laissés sur la fiche Google du cabinet, les clients reviennent presque toujours aux mêmes points :',
    clients: [
      ['Disponibilité', 'du temps pour écouter, répondre aux questions et donner suite.'],
      ['Accompagnement', 'le sentiment d’être suivi à chaque étape.'],
      ['Compétence', 'professionnalisme et maîtrise des questions, expliqués clairement.'],
      ['Engagement', 'un investissement visible dans chaque dossier.'],
    ],
    clientsNote: 'Par respect du secret professionnel, nous ne publions ni noms ni détails de clients.',
    areasTitle: 'Domaines d’intervention',
  },
}

// Áreas de prática de reserva, se a base de dados não responder (nomes iguais aos da página inicial)
const AREAS_FALLBACK: Record<Lang, string[]> = {
  pt: ['Direito Imobiliário', 'Comercial e Societário', 'Família e Sucessões', 'Direito do Trabalho', 'Contencioso e Arbitragem', 'Penal e Penitenciário'],
  en: ['Real Estate Law', 'Corporate and Commercial', 'Family and Inheritance', 'Employment Law', 'Litigation and Arbitration', 'Criminal Law'],
  fr: ['Droit immobilier', 'Droit des affaires', 'Famille et successions', 'Droit du travail', 'Contentieux et arbitrage', 'Droit pénal'],
}

const items = (list: Item[]) => `<ol class="about-tl">${list.map(i => `<li><span class="about-tl__when">${esc(i.when)}</span><span class="about-tl__what">${esc(i.what)}${i.where ? `<small>${esc(i.where)}</small>` : ''}</span></li>`).join('')}</ol>`

const STYLE = `<style>
.about-photo{margin:0 0 1.5rem;aspect-ratio:4/5;overflow:hidden;border-radius:12rem 12rem .75rem .75rem;background:var(--soft)}
.about-photo img{width:100%;height:100%;object-fit:cover;display:block}
.about-oa{margin:0;display:grid;gap:.85rem}
.about-oa div{display:flex;flex-wrap:wrap;justify-content:space-between;align-items:baseline;gap:.25rem 1rem;padding-bottom:.85rem;border-bottom:.0625rem solid var(--rule)}
.about-oa dt{color:var(--muted,#6b6b63);font-size:.9rem}
.about-oa dd{margin:0 0 0 auto;white-space:nowrap;font-family:var(--serif);font-size:1.05rem;color:var(--ink);text-align:right}
.about-tl{list-style:none;margin:1.75rem 0 0;padding:0;border-top:.0625rem solid var(--rule)}
.svcp-prose .about-tl{margin:1.75rem 0 0}
.svcp-prose .about-tl li,.svcp-prose .about-tl li:first-child{display:grid;grid-template-columns:8.5rem minmax(0,1fr);gap:1rem;padding:1rem 0;border-bottom:.0625rem solid var(--rule)}
.svcp-prose .about-tl li::before{display:none}
.about-tl__when{font-family:var(--serif);color:var(--olive);font-size:1.05rem}
.about-tl__what{line-height:1.55}
.about-tl__what small{display:block;margin-top:.2rem;color:var(--muted,#6b6b63);font-size:.9rem}
.about-note{margin-top:1.25rem;font-size:.9rem;color:var(--muted,#6b6b63)}
@media (max-width:36em){.svcp-prose .about-tl li,.svcp-prose .about-tl li:first-child{grid-template-columns:1fr;gap:.25rem}}
</style>`

export async function serveAbout(lang: Lang): Promise<Response> {
  let services: PageLink[] = []
  if (isAdminConfigured) {
    const { data, error } = await createAdminClient().rpc('site_pages_public_list')
    if (error) console.error('[sobre]', error)
    services = ((data ?? []) as PageLink[]).filter(o => o.kind === 'servico' && (isLang(o.lang) ? o.lang : 'pt') === lang)
  }
  return new Response(renderAbout(lang, services), {
    headers: { 'Content-Type': 'text/html; charset=utf-8', 'Cache-Control': 'public, max-age=0, s-maxage=300, stale-while-revalidate=86400' },
  })
}

export function renderAbout(lang: Lang, services: PageLink[]): string {
  const c = C[lang]
  const t = T[lang]
  const home = homeOf(lang)
  const url = `${SITE}${ABOUT_PATH[lang]}`
  const book = anchorOf(lang, 'contactos')
  const switcher = LANGS.map(l => l === lang
    ? `<span aria-current="true" title="${LANG_NAME[l]}">${l.toUpperCase()}</span>`
    : `<a href="${ABOUT_PATH[l]}" hreflang="${HTML_LANG[l]}" lang="${HTML_LANG[l]}" title="${LANG_NAME[l]}">${l.toUpperCase()}</a>`).join('')

  const ld = [
    {
      '@context': 'https://schema.org', '@type': 'ProfilePage', '@id': `${url}#pagina`, url, name: c.title, inLanguage: HTML_LANG[lang],
      mainEntity: {
        '@type': 'Person', '@id': `${SITE}/#margarida`, name: 'Margarida A. Oliveira', jobTitle: t.jobTitle, sameAs: ['https://www.linkedin.com/in/margarida-a-oliveira-a43a022b5/'],
        image: `${SITE}/assets/img/advogada-900.webp`, worksFor: { '@id': `${SITE}/#escritorio` },
        alumniOf: { '@type': 'CollegeOrUniversity', name: 'Universidade Católica Portuguesa' },
        memberOf: { '@type': 'Organization', name: 'Ordem dos Advogados', url: 'https://portal.oa.pt' },
        hasCredential: { '@type': 'EducationalOccupationalCredential', credentialCategory: 'Cédula profissional', identifier: '49484L', recognizedBy: { '@type': 'Organization', name: 'Ordem dos Advogados' } },
        workLocation: { '@type': 'Place', name: 'Albufeira, Algarve' },
      },
    },
    {
      '@context': 'https://schema.org', '@type': 'BreadcrumbList',
      itemListElement: [
        { '@type': 'ListItem', position: 1, name: t.home, item: `${SITE}${home}` },
        { '@type': 'ListItem', position: 2, name: c.crumb, item: url },
      ],
    },
  ]
  const json = (o: object) => JSON.stringify(o).replace(/</g, '\\u003c')
  const areas = services.length
    ? `<ul class="svcp-related__list">${services.map(o => `<li><a href="${pathOf(o.kind, o.slug, lang)}"><span>${esc(o.nav_label)}</span>${ARROW}</a></li>`).join('')}</ul>`
    : `<ul class="svcp-related__list">${AREAS_FALLBACK[lang].map(n => `<li><a href="${anchorOf(lang, 'servicos')}"><span>${esc(n)}</span>${ARROW}</a></li>`).join('')}</ul>`

  return `<!doctype html>
<html lang="${HTML_LANG[lang]}">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>${esc(c.title)}</title>
<meta name="description" content="${esc(c.meta)}">
<link rel="canonical" href="${url}">
${LANGS.map(l => `<link rel="alternate" hreflang="${HTML_LANG[l]}" href="${SITE}${ABOUT_PATH[l]}">`).join('\n')}
<link rel="alternate" hreflang="x-default" href="${SITE}${ABOUT_PATH.pt}">
<meta name="robots" content="index, follow, max-image-preview:large">
<meta name="theme-color" content="#F3EFE5">
<meta property="og:site_name" content="Margarida A. Oliveira · ${t.jobTitle}">
<meta property="og:title" content="${esc(c.title)}">
<meta property="og:description" content="${esc(c.meta)}">
<meta property="og:type" content="profile">
<meta property="og:url" content="${url}">
<meta property="og:locale" content="${OG_LOCALE[lang]}">
<meta property="og:image" content="${SITE}/assets/brand/og-image.jpg">
<meta property="og:image:width" content="1200">
<meta property="og:image:height" content="630">
<meta name="twitter:card" content="summary_large_image">
<link rel="icon" href="/assets/brand/favicon.svg" type="image/svg+xml">
<link rel="stylesheet" href="/assets/vendor/silktide/silktide-consent-manager.css?v=2">
<link rel="stylesheet" href="/assets/css/style.css?v=59">
${STYLE}
${ld.map(o => `<script type="application/ld+json">${json(o)}</script>`).join('\n')}
${CONSENT}
</head>
<body class="legal-page svcp-page about-page">
<a class="skip" href="#conteudo">${t.skip}</a>
<header class="svcp-head">
  <div class="svcp-wrap svcp-head__in">
    <a class="svcp-head__brand" href="${home}" aria-label="${t.homeAria}"><img class="svcp-head__logo" src="/assets/brand/logo-site.svg" alt="" width="820" height="236"></a>
    <nav class="svcp-head__nav" aria-label="${t.navAria}"><a class="link" href="${anchorOf(lang, 'servicos')}">${t.practiceAreas}</a><a class="link" href="${ABOUT_PATH[lang]}" aria-current="page">${t.about}</a><a class="link" href="${book}">${t.contacts}</a></nav>
    <nav class="lang-switch" aria-label="${t.langAria}">${switcher}</nav>
    <a class="hero__btn hero__btn--solid svcp-head__cta" href="${book}" data-cta="marcar">${t.book}${ARROW}</a>
  </div>
</header>
<main id="conteudo">
  <section class="svcp-hero">
    <div class="svcp-wrap svcp-hero__grid">
      <div class="svcp-hero__main">
        <nav class="svcp-crumbs" aria-label="${t.crumbsAria}"><a class="link" href="${home}">${t.home}</a><span aria-hidden="true">/</span><span aria-current="page">${esc(c.crumb)}</span></nav>
        <p class="eyebrow svcp-eyebrow">${esc(c.eyebrow)}</p>
        <h1 class="svcp-title">Margarida A. Oliveira</h1>
        <div class="svcp-lead">${c.lead.map(p => `<p>${esc(p)}</p>`).join('')}</div>
        <div class="svcp-actions">
          <a class="hero__btn hero__btn--solid" href="${book}" data-cta="marcar">${t.book}${ARROW}</a>
          <a class="svcp-call" href="tel:+351289572354">${t.orCall} <span>289 572 354</span></a>
        </div>
      </div>
      <aside class="svcp-card" aria-label="${esc(c.oaTitle)}">
        <figure class="about-photo"><img src="/assets/img/advogada-900.webp" srcset="/assets/img/advogada-560.webp 560w, /assets/img/advogada-900.webp 900w" sizes="(max-width:52em) 90vw, 30vw" alt="${esc(c.photoAlt)}" width="900" height="1125"></figure>
        <p class="eyebrow svcp-card__eyebrow">${esc(c.oaTitle)}</p>
        <dl class="about-oa">${c.oa.map(([k, v]) => `<div><dt>${esc(k)}</dt><dd>${esc(v)}</dd></div>`).join('')}</dl>
      </aside>
    </div>
  </section>

  <div class="svcp-wrap svcp-content">
  <section class="svcp-sec" aria-labelledby="percurso">
    <div class="svcp-sec__head"><h2 id="percurso" class="svcp-sec__title">${esc(c.pathTitle)}</h2></div>
    <div class="svcp-sec__body svcp-prose">${c.path.map(p => `<p>${esc(p)}</p>`).join('')}${items(c.timeline)}</div>
  </section>

  <section class="svcp-sec" aria-labelledby="formacao">
    <div class="svcp-sec__head"><h2 id="formacao" class="svcp-sec__title">${esc(c.eduTitle)}</h2></div>
    <div class="svcp-sec__body svcp-prose">${items(c.edu)}</div>
  </section>

  <section class="svcp-sec" aria-labelledby="metodo">
    <div class="svcp-sec__head"><h2 id="metodo" class="svcp-sec__title">${esc(c.howTitle)}</h2></div>
    <div class="svcp-sec__body svcp-prose">${c.how.map(p => `<p>${esc(p)}</p>`).join('')}</div>
  </section>

  <section class="svcp-sec" aria-labelledby="clientes">
    <div class="svcp-sec__head"><h2 id="clientes" class="svcp-sec__title">${esc(c.clientsTitle)}</h2></div>
    <div class="svcp-sec__body svcp-prose">
      <p>${esc(c.clientsIntro)}</p>
      <ul>${c.clients.map(([k, v]) => `<li><strong>${esc(k)}</strong> — ${esc(v)}</li>`).join('')}</ul>
      <p class="about-note">${esc(c.clientsNote)}</p>
    </div>
  </section>

  <nav class="svcp-sec svcp-related" aria-labelledby="areas">
    <div class="svcp-sec__head"><h2 id="areas" class="svcp-sec__title">${esc(c.areasTitle)}</h2></div>
    <div class="svcp-sec__body">${areas}</div>
  </nav>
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
<footer class="legal-foot">
  <div class="svcp-wrap legal-foot__in">
    <span>© ${new Date().getFullYear()} Margarida A. Oliveira · ${t.jobTitle}</span>
    <nav aria-label="${t.footerAria}"><a class="link" href="${home}">${t.homePage}</a><a class="link" href="${book}">${t.contacts}</a></nav>
  </div>
</footer>
<script src="/assets/vendor/silktide/silktide-consent-manager.js?v=2" defer></script>
<script src="/assets/js/cookies.js?v=4" defer></script>
<script src="/assets/js/track.js?v=1" defer></script>
</body>
</html>`
}
