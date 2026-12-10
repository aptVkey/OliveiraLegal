import { SITE } from './render'
import { ABOUT_PATH, isLang, pathOf, type Lang } from './i18n'

// Resumo do site para assistentes de IA (formato llms.txt): quem é a advogada, como contactar e que páginas existem.
// Recebe as páginas publicadas (função site_pages_llms_list, migração 0069) e devolve o texto.

export type LlmsRow = { slug: string; kind: string; lang: string | null; title: string; meta_description: string | null; topic: string | null }

const clean = (s: string | null | undefined) =>
  (s ?? '').replace(/\s*\|.*$/, '').replace(/\s*·\s*Margarida A\. Oliveira.*$/, '').replace(/\s+/g, ' ').trim()
const link = (r: LlmsRow, withDesc: boolean) => {
  const lang: Lang = isLang(r.lang) ? r.lang : 'pt'
  const desc = withDesc ? clean(r.meta_description) : ''
  return `- [${clean(r.title)}](${SITE}${pathOf(r.kind, r.slug, lang)})${desc ? `: ${desc}` : ''}`
}
const root = (t: string | null) => (t ? t.split('/')[0] : '')

const HEAD = `# Margarida A. Oliveira · Advogada em Albufeira

> Escritório de advocacia em Albufeira, no Algarve (Portugal), da advogada Margarida A. Oliveira, inscrita na Ordem dos Advogados (Conselho Regional de Faro) com a cédula profissional n.º 49484L desde 2010. Aconselhamento jurídico e representação em tribunal em direito imobiliário, comercial e societário, família e sucessões, trabalho, contencioso e arbitragem, e penal e penitenciário. Atende em português, inglês e francês.

- Morada: Rua Pedro Álvares Cabral, Edf. Caravela, n.º 14, 1.º I, 8200-169 Albufeira, Portugal
- Telefone: +351 289 572 354 · Telemóvel: +351 924 188 366
- E-mail: geral@oliveiralegal.com
- Horário: segunda a sexta, 9h00–18h00
- Zonas habituais: Albufeira, Guia, Paderne, Ferreiras, Olhos de Água, Loulé, Silves, Lagoa, Portimão, Faro e Olhão

Os guias explicam a lei portuguesa em termos gerais e não substituem uma consulta: cada caso depende dos factos e dos documentos. Para citar uma informação, ligue para a página de origem.

## Sobre e contactos

- [Página inicial](${SITE}/): áreas de prática, perguntas frequentes e formulário de contacto
- [Sobre Margarida A. Oliveira](${SITE}${ABOUT_PATH.pt}): percurso, formação, inscrição na Ordem e forma de trabalhar
- [LinkedIn](https://www.linkedin.com/in/margarida-a-oliveira-a43a022b5/) · [Google Maps](https://maps.google.com/?cid=12841964359839193768)
- [English: home](${SITE}/en) · [About](${SITE}${ABOUT_PATH.en})
- [Français : accueil](${SITE}/fr) · [À propos](${SITE}${ABOUT_PATH.fr})
`

export function buildLlms(rows: LlmsRow[]): string {
  const of = (lang: Lang) => rows.filter(r => (isLang(r.lang) ? r.lang : 'pt') === lang)
  const pt = of('pt')
  const services = pt.filter(r => r.kind !== 'guia' && r.kind !== 'cidade')
  const guides = pt.filter(r => r.kind === 'guia')
  const places = pt.filter(r => r.kind === 'cidade')

  const out: string[] = [HEAD]
  if (services.length) out.push('## Áreas de prática\n', ...services.map(r => link(r, true)), '')
  // Guias agrupados pela área a que pertencem
  for (const s of services) {
    const g = guides.filter(r => s.topic && root(r.topic) === s.topic)
    if (g.length) out.push(`## Guias: ${clean(s.title).replace(/^Advogad[ao] (de |em )?/, '').replace(/ em Albufeira$/, '')}\n`, ...g.map(r => link(r, true)), '')
  }
  const loose = guides.filter(r => !services.some(s => s.topic && root(r.topic) === s.topic))
  if (loose.length) out.push('## Outros guias\n', ...loose.map(r => link(r, true)), '')
  if (places.length) out.push('## Localidades\n', ...places.map(r => link(r, true)), '')

  // Traduções: só títulos, para não repetir as descrições
  for (const [lang, name] of [['en', 'English'], ['fr', 'Français']] as const) {
    const list = of(lang)
    if (list.length) out.push(`## ${name}\n`, ...list.filter(r => r.kind !== 'guia').map(r => link(r, false)), ...list.filter(r => r.kind === 'guia').map(r => link(r, false)), '')
  }
  out.push('## Optional\n', `- [Mapa do site](${SITE}/sitemap.xml): todos os endereços, com as versões em português, inglês e francês`, '')
  return out.join('\n')
}
