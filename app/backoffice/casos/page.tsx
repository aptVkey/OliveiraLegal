import type { Metadata } from 'next'
import Link from 'next/link'
import { requireMember } from '@/lib/auth'
import { LiveSearch } from '@/components/live-search'
import { createClient } from '@/lib/supabase/server'
import { getHiddenColumns } from '@/lib/queries'
import { CASE_STATUS, label } from '@/lib/labels'
import { fmtDate } from '@/lib/format'
import { Badge, Empty, PageHead } from '@/components/ui'
import { MemberAvatar } from '@/components/avatars'
import { ColumnPicker } from '@/components/column-picker'
import { SortTh } from '@/components/sort-th'

export const metadata: Metadata = { title: 'Casos' }

const FILTERS = { ativos: 'Ativos', fechado: 'Fechados', todos: 'Todos' } as const

const COLUMNS = [
  { key: 'ref', label: 'Ref.' },
  { key: 'cliente', label: 'Cliente' },
  { key: 'responsavel', label: 'Responsável' },
  { key: 'tarefas', label: 'Tarefas' },
  { key: 'estado', label: 'Estado' },
]

const SORTS = ['ref', 'assunto', 'cliente', 'responsavel', 'tarefas', 'estado'] as const
type Sort = typeof SORTS[number]
const STATUS_ORDER: Record<string, number> = { aberto: 0, em_curso: 1, suspenso: 2, fechado: 3 }

type Row = {
  id: string; reference: string; client_seq: number; title: string; status: string; opened_at: string; opposing_party: string | null
  client: { id: string; name: string; number: number } | null; area: { name: string } | null; responsible: { full_name: string } | null
}

export default async function Casos({ searchParams }: {
  searchParams: Promise<{ q?: string; estado?: string; ordem?: string; dir?: string }>
}) {
  const me = await requireMember()
  const { q = '', estado = 'ativos', ordem, dir: dirParam } = await searchParams
  const sort: Sort = (SORTS as readonly string[]).includes(ordem ?? '') ? ordem as Sort : 'ref'
  const dir = dirParam === 'desc' ? 'desc' : 'asc'
  const db = await createClient()

  let query = db.from('cases')
    .select('id, reference, client_seq, title, status, opened_at, opposing_party, client:clients(id, name, number), area:practice_areas(name), responsible:profiles!cases_responsible_id_fkey(full_name)')
  if (estado === 'ativos') query = query.neq('status', 'fechado')
  else if (estado === 'fechado') query = query.eq('status', 'fechado')

  // Pesquisa: ref., assunto, parte contrária, nome do cliente ou do responsável
  const term = q.replace(/[%,()"\\:]/g, ' ').trim()
  if (term) {
    const like = `"%${term}%"`
    const [{ data: cl }, { data: pr }] = await Promise.all([
      db.from('clients').select('id').ilike('name', `%${term}%`).limit(200),
      db.from('profiles').select('id').ilike('full_name', `%${term}%`).limit(50),
    ])
    const or = [`title.ilike.${like}`, `reference.ilike.${like}`, `opposing_party.ilike.${like}`]
    if (cl?.length) or.push(`client_id.in.(${cl.map(c => c.id).join(',')})`)
    if (pr?.length) or.push(`responsible_id.in.(${pr.map(p => p.id).join(',')})`)
    query = query.or(or.join(','))
  }

  const [{ data }, hidden] = await Promise.all([query, getHiddenColumns('casos')])
  const cases = (data ?? []) as unknown as Row[]

  // Tarefas por caso: total e por terminar (por fazer + em curso)
  const ids = cases.map(k => k.id)
  const { data: taskRows } = ids.length
    ? await db.from('tasks').select('case_id, status').in('case_id', ids)
    : { data: [] as { case_id: string; status: string }[] }
  const tasks = new Map<string, { open: number; total: number }>()
  for (const t of taskRows ?? []) {
    const c = tasks.get(t.case_id!) ?? { open: 0, total: 0 }
    c.total++
    if (t.status !== 'concluida') c.open++
    tasks.set(t.case_id!, c)
  }

  // Ordenação (feita aqui: inclui colunas calculadas, como as tarefas)
  const txt = (a: string | null | undefined, b: string | null | undefined) => (a ?? '').localeCompare(b ?? '', 'pt', { sensitivity: 'base' })
  const byRef = (a: Row, b: Row) => (a.client?.number ?? 0) - (b.client?.number ?? 0) || a.client_seq - b.client_seq
  const cmp: Record<Sort, (a: Row, b: Row) => number> = {
    ref: byRef,
    assunto: (a, b) => txt(a.title, b.title),
    cliente: (a, b) => txt(a.client?.name, b.client?.name) || byRef(a, b),
    responsavel: (a, b) => txt(a.responsible?.full_name, b.responsible?.full_name) || byRef(a, b),
    tarefas: (a, b) => (tasks.get(a.id)?.open ?? 0) - (tasks.get(b.id)?.open ?? 0) || (tasks.get(a.id)?.total ?? 0) - (tasks.get(b.id)?.total ?? 0) || byRef(a, b),
    estado: (a, b) => (STATUS_ORDER[a.status] ?? 9) - (STATUS_ORDER[b.status] ?? 9) || byRef(a, b),
  }
  cases.sort((a, b) => (dir === 'asc' ? 1 : -1) * cmp[sort](a, b))

  const show = (k: string) => !hidden.has(k)
  const href = (extra: Record<string, string | undefined>) => {
    const p = new URLSearchParams()
    if (q) p.set('q', q)
    if (estado !== 'ativos') p.set('estado', estado)
    if (sort !== 'ref') p.set('ordem', sort)
    if (dir !== 'asc') p.set('dir', dir)
    for (const [k, v] of Object.entries(extra)) v ? p.set(k, v) : p.delete(k)
    const s = p.toString()
    return `/backoffice/casos${s ? `?${s}` : ''}`
  }
  const sortHref = (s: string, d: 'asc' | 'desc') => href({ ordem: s === 'ref' ? undefined : s, dir: d === 'asc' ? undefined : d })
  const th = { sort, dir, href: sortHref } as const
  const canCreate = ['socio', 'advogado', 'associado'].includes(me.role)

  return (
    <>
      <PageHead eyebrow="Escritório" title="Casos" desc={`${cases.length} ${label(FILTERS, estado).toLowerCase()}`}
        actions={canCreate ? <Link className="btn btn--sm" href="/backoffice/casos/novo">Novo caso</Link> : undefined} />
      <div className="toolbar">
        <LiveSearch placeholder="Ref., assunto, cliente, responsável ou parte contrária" />
        <nav className="tabs" aria-label="Estado">
          {Object.entries(FILTERS).map(([k, v]) => (
            <Link key={k} href={href({ estado: k === 'ativos' ? undefined : k })} aria-current={estado === k ? 'page' : undefined}>{v}</Link>
          ))}
        </nav>
        <ColumnPicker table="casos" columns={COLUMNS} hidden={[...hidden]} note="O assunto aparece sempre." />
      </div>
      {!cases.length ? (
        <Empty title={q ? 'Sem resultados' : 'Sem casos'}>
          {q ? 'Experimente outra pesquisa.' : me.role === 'socio' || me.role === 'financeiro' ? 'Ainda não há casos.' : 'Só vê os casos em que faz parte da equipa.'}
        </Empty>
      ) : (
        <div className="card table-wrap">
          <table className="table">
            <thead><tr>
              {show('ref') && <SortTh col="ref" {...th}>Ref.</SortTh>}
              <SortTh col="assunto" primary {...th}>Assunto</SortTh>
              {show('cliente') && <SortTh col="cliente" {...th}>Cliente</SortTh>}
              {show('responsavel') && <SortTh col="responsavel" {...th}>Responsável</SortTh>}
              {show('tarefas') && <SortTh col="tarefas" className="num" title="Por terminar / total" {...th}>Tarefas</SortTh>}
              {show('estado') && <SortTh col="estado" {...th}>Estado</SortTh>}
            </tr></thead>
            <tbody>
              {cases.map(k => {
                const t = tasks.get(k.id)
                return (
                  <tr key={k.id}>
                    {show('ref') && <td className="ref nowrap">{k.reference}</td>}
                    <td><Link className="row-link" href={`/backoffice/casos/${k.id}`}>{k.title}</Link>
                      <div className="small muted">{[k.area?.name, k.opposing_party && `vs. ${k.opposing_party}`].filter(Boolean).join(' · ') || `Aberto a ${fmtDate(k.opened_at)}`}</div></td>
                    {show('cliente') && <td>{k.client ? <Link className="row-link" data-aside href={`/backoffice/clientes/${k.client.id}`}>{k.client.name}</Link> : '—'}</td>}
                    {show('responsavel') && <td className="small"><MemberAvatar name={k.responsible?.full_name} /></td>}
                    {show('tarefas') && <td className="num cases-count"><b>{t?.open ?? 0}</b><span className="muted small"> / {t?.total ?? 0}</span></td>}
                    {show('estado') && <td><Badge tone={k.status === 'fechado' ? 'off' : k.status === 'suspenso' ? 'warn' : undefined}>{label(CASE_STATUS, k.status)}</Badge></td>}
                  </tr>
                )
              })}
            </tbody>
          </table>
        </div>
      )}
    </>
  )
}
