// Línguas do site e textos fixos das páginas geridas no backoffice (serviços e guias).
// PT é a língua principal; EN e FR são traduções ligadas à página portuguesa (hreflang).

export const LANGS = ['pt', 'en', 'fr'] as const
export type Lang = typeof LANGS[number]
export const isLang = (v: unknown): v is Lang => typeof v === 'string' && (LANGS as readonly string[]).includes(v)

export const LANG_NAME: Record<Lang, string> = { pt: 'Português', en: 'English', fr: 'Français' }
export const HTML_LANG: Record<Lang, string> = { pt: 'pt-PT', en: 'en', fr: 'fr' }
export const OG_LOCALE: Record<Lang, string> = { pt: 'pt_PT', en: 'en_GB', fr: 'fr_FR' }

// Página inicial de cada língua
export const homeOf = (lang: Lang) => (lang === 'pt' ? '/' : `/${lang}`)
const prefix = (lang: Lang) => (lang === 'pt' ? '' : `/${lang}`)
// Secção do endereço: serviços, guias e localidades (ex.: /advogados/paderne)
export type Section = 'servicos' | 'guias' | 'advogados'
const SECTION: Record<Lang, Record<Section, string>> = {
  pt: { servicos: 'servicos', guias: 'guias', advogados: 'advogados' },
  en: { servicos: 'services', guias: 'guides', advogados: 'lawyers' },
  fr: { servicos: 'services', guias: 'guides', advogados: 'avocats' },
}
export const sectionOf = (kind: string): Section => (kind === 'guia' ? 'guias' : kind === 'cidade' ? 'advogados' : 'servicos')
export const pathOf = (kind: string, slug: string, lang: Lang = 'pt') => `${prefix(lang)}/${SECTION[lang][sectionOf(kind)]}/${slug}`
// Página «Sobre» da advogada em cada língua
export const ABOUT_PATH: Record<Lang, string> = { pt: '/sobre', en: '/en/about', fr: '/fr/a-propos' }
export const aboutOf = (lang: Lang) => ABOUT_PATH[lang]
// Âncora da página inicial na língua certa (ex.: /en#contactos)
export const anchorOf = (lang: Lang, id: string) => `${lang === 'pt' ? '/' : homeOf(lang)}#${id}`

// Áreas ligadas a partir das páginas iniciais: enquanto não houver página publicada, o visitante vai para os contactos
export const HOME_AREAS: Record<Lang, string[]> = {
  pt: ['direito-imobiliario', 'comercial-e-societario', 'familia-e-sucessoes', 'direito-do-trabalho', 'contencioso-e-arbitragem', 'penal-e-penitenciario'],
  en: ['real-estate-law', 'corporate-and-commercial-law', 'family-and-inheritance-law', 'employment-law', 'litigation-and-arbitration', 'criminal-law'],
  fr: ['droit-immobilier', 'droit-des-affaires-et-des-societes', 'droit-de-la-famille-et-des-successions', 'droit-du-travail', 'contentieux-et-arbitrage', 'droit-penal'],
}
// Localidades ligadas a partir da página inicial (/advogados/…): enquanto não houver página publicada, o visitante vai para os contactos
// Localidades ligadas a partir das páginas iniciais: enquanto não estiverem publicadas, o endereço leva aos contactos (em vez de 404)
const PLACES = ['albufeira', 'guia', 'paderne', 'ferreiras', 'olhos-de-agua', 'loule', 'silves', 'lagoa', 'portimao', 'lagos', 'faro', 'olhao', 'sao-bras-de-alportel', 'tavira', 'vila-real-de-santo-antonio']
export const HOME_PLACES: Record<Lang, string[]> = { pt: PLACES, en: PLACES, fr: PLACES }

type Dict = {
  home: string; practiceAreas: string; about: string; contacts: string; book: string; skip: string
  homeAria: string; navAria: string; crumbsAria: string; guides: string; orCall: string
  firstConsult: string; cardList: string[]; role: string; landline: string; hours: string
  faqTitle: string; legalTitle: string; helpTitle: string; helpText: (link: string) => string
  otherGuides: string; guidesAndFaq: string; otherAreas: string; otherPlaces: string
  ctaTitle: string; ctaText: string; footerAria: string; homePage: string; footPlaces: string
  preview: string; reviewedBy: (name: string, date: string) => string; jobTitle: string; dateLocale: string; langAria: string
}

export const T: Record<Lang, Dict> = {
  pt: {
    home: 'Início', practiceAreas: 'Áreas de prática', about: 'Sobre', contacts: 'Contactos', book: 'Marcar consulta',
    skip: 'Saltar para o conteúdo', homeAria: 'Margarida A. Oliveira — página inicial', navAria: 'Navegação', crumbsAria: 'Localização',
    guides: 'Guias', orCall: 'ou ligue',
    firstConsult: 'Primeira consulta',
    cardList: ['Presencial em Albufeira ou online, por videochamada', 'Proposta de honorários clara antes de começar', 'Sigilo profissional em todas as fases', 'Mais de 15 anos de experiência'],
    role: 'Advogada · Albufeira', landline: '(chamada para a rede fixa nacional)', hours: 'Segunda a sexta · 9h00 – 18h00',
    faqTitle: 'Perguntas frequentes', legalTitle: 'Base legal', helpTitle: 'Precisa de ajuda com o seu caso?',
    helpText: link => `Este guia dá uma visão geral. Cada caso tem particularidades que só uma análise concreta resolve. Veja como acompanhamos estes assuntos na área de ${link} ou marque uma consulta.`,
    otherGuides: 'Outros guias', guidesAndFaq: 'Guias e perguntas frequentes', otherAreas: 'Outras áreas de prática', otherPlaces: 'Outras localidades',
    ctaTitle: 'Fale connosco sobre o seu caso', ctaText: 'Consultas presenciais no escritório em Albufeira ou online, por videochamada. Respondemos com a brevidade possível.',
    footerAria: 'Ligações', homePage: 'Página inicial', footPlaces: 'Advogados no Algarve',
    preview: 'Pré-visualização · esta página ainda não está publicada e só a equipa a vê.',
    reviewedBy: (n, d) => `Revisto por <strong>${n}</strong>, advogada · ${d}`, jobTitle: 'Advogada', dateLocale: 'pt-PT', langAria: 'Língua',
  },
  en: {
    home: 'Home', practiceAreas: 'Practice areas', about: 'About', contacts: 'Contact', book: 'Book a consultation',
    skip: 'Skip to content', homeAria: 'Margarida A. Oliveira — home page', navAria: 'Navigation', crumbsAria: 'Breadcrumb',
    guides: 'Guides', orCall: 'or call',
    firstConsult: 'First consultation',
    cardList: ['In person in Albufeira or online, by video call', 'A clear fee proposal before any work starts', 'Professional confidentiality at every stage', 'Over 15 years of experience'],
    role: 'Lawyer · Albufeira', landline: '(call to a Portuguese landline)', hours: 'Monday to Friday · 9am – 6pm',
    faqTitle: 'Frequently asked questions', legalTitle: 'Legal basis', helpTitle: 'Need help with your case?',
    helpText: link => `This guide gives a general overview. Every case has details that only a specific review can resolve. See how we handle these matters in ${link} or book a consultation.`,
    otherGuides: 'Other guides', guidesAndFaq: 'Guides and FAQs', otherAreas: 'Other practice areas', otherPlaces: 'Other places',
    ctaTitle: 'Talk to us about your case', ctaText: 'In-person consultations at the office in Albufeira or online, by video call. We reply as soon as possible.',
    footerAria: 'Links', homePage: 'Home page', footPlaces: 'Lawyers in the Algarve',
    preview: 'Preview · this page is not published yet and only the team can see it.',
    reviewedBy: (n, d) => `Reviewed by <strong>${n}</strong>, lawyer · ${d}`, jobTitle: 'Lawyer', dateLocale: 'en-GB', langAria: 'Language',
  },
  fr: {
    home: 'Accueil', practiceAreas: 'Domaines d’intervention', about: 'À propos', contacts: 'Contact', book: 'Prendre rendez-vous',
    skip: 'Aller au contenu', homeAria: 'Margarida A. Oliveira — page d’accueil', navAria: 'Navigation', crumbsAria: 'Fil d’Ariane',
    guides: 'Guides', orCall: 'ou appelez le',
    firstConsult: 'Première consultation',
    cardList: ['Au cabinet à Albufeira ou en ligne, par visioconférence', 'Une proposition d’honoraires claire avant de commencer', 'Secret professionnel à chaque étape', 'Plus de 15 ans d’expérience'],
    role: 'Avocate · Albufeira', landline: '(appel vers un fixe portugais)', hours: 'Du lundi au vendredi · 9h00 – 18h00',
    faqTitle: 'Questions fréquentes', legalTitle: 'Base légale', helpTitle: 'Besoin d’aide pour votre dossier ?',
    helpText: link => `Ce guide donne une vue d’ensemble. Chaque dossier a ses particularités, que seule une analyse concrète permet de traiter. Découvrez comment nous accompagnons ces questions dans ${link} ou prenez rendez-vous.`,
    otherGuides: 'Autres guides', guidesAndFaq: 'Guides et questions fréquentes', otherAreas: 'Autres domaines d’intervention', otherPlaces: 'Autres localités',
    ctaTitle: 'Parlons de votre dossier', ctaText: 'Consultations au cabinet à Albufeira ou en ligne, par visioconférence. Nous vous répondons dans les meilleurs délais.',
    footerAria: 'Liens', homePage: 'Page d’accueil', footPlaces: 'Avocats en Algarve',
    preview: 'Aperçu · cette page n’est pas encore publiée et seule l’équipe peut la voir.',
    reviewedBy: (n, d) => `Relu par <strong>${n}</strong>, avocate · ${d}`, jobTitle: 'Avocate', dateLocale: 'fr-FR', langAria: 'Langue',
  },
}
