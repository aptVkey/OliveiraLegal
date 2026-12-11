// Filtros da lista «Páginas do site» no backoffice: pesquisa por texto, categoria, língua, estado e revisão

type Row = { slug: string; kind: string; nav_label: string; title: string; status: string; topic: string | null; lang: string | null; reviewed_at?: string | null; legal_basis?: string | null }
export type PageFilters = { q?: string; categoria?: string; lingua?: string; estado?: string; revisao?: string }

// Estado da revisão jurídica: «por aprovar» = tem base legal proposta e ainda não foi revista
export const REVIEW_OPTIONS = [
  { value: 'por-aprovar', label: 'Base legal por aprovar' },
  { value: 'por-rever', label: 'Por rever' },
  { value: 'revistas', label: 'Revistas' },
]
export const reviewState = (p: { reviewed_at?: string | null; legal_basis?: string | null }) =>
  p.reviewed_at ? 'revistas' : p.legal_basis ? 'por-aprovar' : 'por-rever'

// Nomes legíveis dos temas (área) e subtemas dos guias
const TOPIC: Record<string, string> = {
  imobiliario: 'Imobiliário', 'familia-e-sucessoes': 'Família e Sucessões', trabalho: 'Trabalho',
  comercial: 'Comercial e Societário', penal: 'Penal e Penitenciário', contencioso: 'Contencioso e Arbitragem',
  'imobiliario/vizinhos-e-licencas': 'Vizinhos e licenças', 'familia-e-sucessoes/divorcio-e-filhos': 'Divórcio e filhos',
  'familia-e-sucessoes/protecao-e-casamento': 'Idosos e casamento', 'contencioso/acidentes-e-seguros': 'Acidentes e seguros',
}
export const topicLabel = (t: string) => {
  const [root, sub] = t.split('/')
  const r = TOPIC[root] ?? root
  return sub ? `${r} › ${TOPIC[t] ?? sub}` : r
}
// Pesquisa sem distinguir maiúsculas nem acentos
const norm = (s: string | null | undefined) => (s ?? '').normalize('NFD').replace(/[\u0300-\u036f]/g, '').toLowerCase()

// Categorias: áreas de prática, localidades e cada tema/subtema que exista
export function categoryOptions(rows: Row[]) {
  const topics = [...new Set(rows.flatMap(p => (p.topic ? [p.topic.split('/')[0], p.topic] : [])))]
    .sort((a, b) => topicLabel(a).localeCompare(topicLabel(b), 'pt'))
  return [
    { value: 'servicos', label: 'Áreas de prática' },
    { value: 'localidades', label: 'Localidades' },
    ...topics.map(t => ({ value: t, label: topicLabel(t) })),
  ]
}

export const isFiltered = (f: PageFilters) => !!(f.q?.trim() || f.categoria || f.lingua || f.estado || f.revisao)

// Um tema (ex.: imobiliario) inclui a página da área e os guias dos seus subtemas
export function filterPages<T extends Row>(rows: T[], f: PageFilters): T[] {
  const q = norm(f.q).trim()
  const cat = f.categoria ?? ''
  return rows.filter(p => {
    if (q && !norm(`${p.nav_label} ${p.title} ${p.slug}`).includes(q)) return false
    if (f.lingua && (p.lang ?? 'pt') !== f.lingua) return false
    if (f.estado && p.status !== f.estado) return false
    // «Por rever» inclui as que têm base legal por aprovar
    if (f.revisao === 'revistas' && !p.reviewed_at) return false
    if (f.revisao === 'por-rever' && p.reviewed_at) return false
    if (f.revisao === 'por-aprovar' && reviewState(p) !== 'por-aprovar') return false
    if (cat === 'servicos') return p.kind === 'servico'
    if (cat === 'localidades') return p.kind === 'cidade' || p.kind === 'servico_cidade'
    if (cat) return !!p.topic && (p.topic === cat || (!cat.includes('/') && p.topic.startsWith(`${cat}/`)))
    return true
  })
}
