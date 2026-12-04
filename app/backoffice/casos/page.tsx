import type { Metadata } from 'next'
import Link from 'next/link'
import { requireMember } from '@/lib/auth'
import { LiveSearch } from '@/components/live-search'
import { createClient } from '@/lib/supabase/server'
import { getTablePrefs } from '@/lib/queries'
import { orderColumns } from '@/lib/columns'
import { CASE_STATUS, label } from '@/lib/labels'
import { fmtDate } from '@/lib/format'
import { Badge, Empty, PageHead } from '@/components/ui'
import { MemberAvatar } from '@/components/avatars'
import { ColumnPicker } from '@/components/column-picker'
import { SortTh } from '@/components/sort-th'
import { ActionForm } from '@/components/action-form'
import { SubmitButton } from '@/components/submit-button'
import { EditIcon, TrashIcon } from '@/components/row-icons'
import { deleteCase } from './actions'
import { Pagination } from '@/components/pagination'
import { fetchAll, pageInfo, paging } from '@/lib/paging'

export const metadata: Metadata = { title: 'Casos' }

const FILTERS = { ativos: 'Ativos', fechado: 'Concluídos', todos: 'Todos' } as const

const COLUMNS = [
  { key: 'ref', label: 'Ref.' },
  { key: 'assunto', label: 'Assunto', locked: true },
  { key: 'cliente', label: 'Cliente' },
  { key: 'responsavel', label: 'Responsável' },
  { key: 'tarefas', label: 'Tarefas' },
  { key: 'estado', label: 'Estado' },
]


type Row = {
  id: string; reference: string; client_seq: number; title: string; status: string; opened_at: string; opposing_party: string | null
  client: { id: string; name: string; number: number } | null; area: { name: string } | null; responsible: { full_name: string } | null
}

export default async function Casos({ searchParams }: {
  searchParams: Promise<{ q?: string; estado?: string; dir?: string; apagado?: string; editado?: string; pagina?: string; por?: string }>
}) {
  const me = await requireMember()
  const sp = await searchParams
  const { q = '', estado = 'ativos', dir: dirParam, apagado, editado } = sp
  const pg = paging(sp)
  const admin = me.role === 'socio'
  const dir = dirParam === 'desc' ? 'desc' : 'asc' // só a Ref. ordena: crescente ou decrescente
  const db = await createClient()

  // Lista paginada e ordenada pela Ref. na base de dados (vista case_list: cliente, área e responsável já juntos)
  // Pesquisa: ref., assunto, parte contrária, nome do cliente ou do responsável
  const term = q.replace(/[%,()"\\:]/g, ' ').trim()
  const like = `"%${term}%"`
  const listQ = (from: number, to: number) => {
    let b = db.from('case_list')
      .select('id, reference, client_seq, title, status, opened_at, opposing_party, client_id, client_name, client_number, area_name, responsible_name', { count: 'exact' })
    if (estado === 'ativos') b = b.neq('status', 'fechado')
    else if (estado === 'fechado') b = b.eq('status', 'fechado')
    if (term) b = b.or([`title.ilike.${like}`, `reference.ilike.${like}`, `opposing_party.ilike.${like}`, `client_name.ilike.${like}`, `responsible_name.ilike.${like}`].join(','))
    const asc = dir === 'asc'
    return b.order('client_number', { ascending: asc }).order('client_seq', { ascending: asc }).range(from, to)
  }
  let [first, { hidden, order }] = await Promise.all([listQ(pg.from, pg.to), getTablePrefs('casos')])
  const total = first.error || first.count == null ? ((await listQ(0, 0)).count ?? 0) : first.count
  const info = pageInfo(pg, total)
  if (info.page !== pg.page || first.error) first = await listQ((info.page - 1) * pg.size, info.page * pg.size - 1)
  const pageRows: Row[] = (first.data ?? []).map(k => ({
    id: k.id, reference: k.reference, client_seq: k.client_seq, title: k.title, status: k.status, opened_at: k.opened_at,
    opposing_party: k.opposing_party,
    client: k.client_id ? { id: k.client_id, name: k.client_name, number: k.client_number } : null,
    area: k.area_name ? { name: k.area_name } : null,
    responsible: k.responsible_name ? { full_name: k.responsible_name } : null,
  }))

  // Tarefas por caso (só os da página): concluídas e total (as canceladas não contam)
  const ids = pageRows.map(k => k.id)
  // Em grupos de 100 casos (o endereço do pedido não pode ser demasiado longo)
  const chunks: string[][] = []
  for (let i = 0; i < ids.length; i += 100) chunks.push(ids.slice(i, i + 100))
  const taskRows = (await Promise.all(chunks.map(c =>
    fetchAll((a, b) => db.from('tasks').select('case_id, status').in('case_id', c).order('id').range(a, b))))).flat()
  const tasks = new Map<string, { done: number; total: number }>()
  for (const t of taskRows ?? []) {
    if (t.status === 'cancelada') continue
    const c = tasks.get(t.case_id!) ?? { done: 0, total: 0 }
    c.total++
    if (t.status === 'concluida') c.done++
    tasks.set(t.case_id!, c)
  }

  const show = (k: string) => !hidden.has(k)
  // Colunas pela ordem escolhida pelo utilizador (o assunto aparece sempre)
  const cols = orderColumns(COLUMNS.map(c => c.key), order).filter(k => k === 'assunto' || show(k))
  const href = (extra: Record<string, string | undefined>) => {
    const p = new URLSearchParams()
    if (q) p.set('q', q)
    if (estado !== 'ativos') p.set('estado', estado)
    if (dir !== 'asc') p.set('dir', dir)
    if (pg.size !== 25) p.set('por', String(pg.size))
    for (const [k, v] of Object.entries(extra)) v ? p.set(k, v) : p.delete(k)
    const s = p.toString()
    return `/backoffice/casos${s ? `?${s}` : ''}`
  }
  const th = { sort: 'ref', dir, href: (_: string, d: 'asc' | 'desc') => href({ dir: d === 'asc' ? undefined : d }) } as const
  const canCreate = ['socio', 'advogado', 'associado'].includes(me.role)

  return (
    <>
      <PageHead eyebrow="Escritório" title="Casos" desc={`${total} ${label(FILTERS, estado).toLowerCase()}`}
        actions={canCreate ? <Link className="btn btn--sm" href="/backoffice/casos/novo">Novo caso</Link> : undefined} />
      {apagado && <p className="alert alert--info" role="status" style={{ marginBottom: '1.25rem' }}>Caso <strong>{apagado}</strong> apagado.</p>}
      {editado && <p className="alert alert--info" role="status" style={{ marginBottom: '1.25rem' }}>Caso <strong>{editado}</strong> guardado.</p>}
      <div className="toolbar">
        <LiveSearch placeholder="Ref., assunto, cliente, responsável ou parte contrária" />
        <nav className="tabs" aria-label="Estado">
          {Object.entries(FILTERS).map(([k, v]) => (
            <Link key={k} href={href({ estado: k === 'ativos' ? undefined : k })} aria-current={estado === k ? 'page' : undefined}>{v}</Link>
          ))}
        </nav>
        <ColumnPicker table="casos" columns={COLUMNS} hidden={[...hidden]} order={order} note="O assunto aparece sempre." />
      </div>
      {!pageRows.length ? (
        <Empty title={q ? 'Sem resultados' : 'Sem casos'}>
          {q ? 'Experimente outra pesquisa.' : me.role === 'socio' || me.role === 'financeiro' ? 'Ainda não há casos.' : 'Só vê os casos em que faz parte da equipa.'}
        </Empty>
      ) : (
        <div className="card table-wrap">
          <table className="table">
            <thead><tr>
              {cols.map(c => ({
                ref: <SortTh key={c} col="ref" {...th}>Ref.</SortTh>,
                assunto: <th key={c} data-primary>Assunto</th>,
                cliente: <th key={c}>Cliente</th>,
                responsavel: <th key={c}>Responsável</th>,
                tarefas: <th key={c} title="Tarefas concluídas / total">Tarefas</th>,
                estado: <th key={c}>Estado</th>,
              } as Record<string, React.ReactNode>)[c])}
              {admin && <th className="num"><span className="sr-only">Ações</span></th>}
            </tr></thead>
            <tbody>
              {pageRows.map(k => {
                const t = tasks.get(k.id)
                return (
                  <tr key={k.id}>
                    {cols.map(c => ({
                      ref: <td key={c} className="ref nowrap">{k.reference}</td>,
                      assunto: <td key={c}><Link className="row-link" href={`/backoffice/casos/${k.id}`}>{k.title}</Link>
                        <div className="small muted">{[k.area?.name, k.opposing_party && `vs. ${k.opposing_party}`].filter(Boolean).join(' · ') || `Aberto a ${fmtDate(k.opened_at)}`}</div></td>,
                      cliente: <td key={c}>{k.client ? <Link className="row-link" data-aside href={`/backoffice/clientes/${k.client.id}`}>{k.client.name}</Link> : '—'}</td>,
                      responsavel: <td key={c} className="small"><MemberAvatar name={k.responsible?.full_name} /></td>,
                      tarefas: <td key={c} className="small" title={t ? `${t.done} concluídas de ${t.total}` : undefined}>
                        {t?.total ? <span className="task-progress"><span className="task-progress__bar"><span style={{ width: `${Math.round(t.done / t.total * 100)}%` }} /></span>{t.done}/{t.total}</span> : <span className="muted">—</span>}</td>,
                      estado: <td key={c}><Badge tone={k.status === 'fechado' ? 'off' : k.status === 'suspenso' ? 'warn' : undefined}>{label(CASE_STATUS, k.status)}</Badge></td>,
                    } as Record<string, React.ReactNode>)[c])}
                    {admin && (
                      <td className="num cell-actions">
                        <div className="row-actions">
                          <Link className="icon-btn" href={`/backoffice/casos/${k.id}/editar`} title={`Editar ${k.reference}`} aria-label={`Editar o caso ${k.reference}`}><EditIcon /></Link>
                          <ActionForm action={deleteCase}>
                            <input type="hidden" name="id" value={k.id} />
                            <SubmitButton className="icon-btn icon-btn--danger" pendingText="…"
                              confirm={`Apagar definitivamente o caso ${k.reference} "${k.title}" e as suas tarefas? Esta ação não pode ser desfeita.`}><TrashIcon /><span className="sr-only">Apagar o caso {k.reference}</span></SubmitButton>
                          </ActionForm>
                        </div>
                      </td>
                    )}
                  </tr>
                )
              })}
            </tbody>
          </table>
        </div>
      )}
      <Pagination info={info} path="/backoffice/casos" label="casos"
        params={{ q: q || undefined, estado: estado !== 'ativos' ? estado : undefined, dir: dir !== 'asc' ? dir : undefined }} />
    </>
  )
}
