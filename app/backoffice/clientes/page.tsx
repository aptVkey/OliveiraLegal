import type { Metadata } from 'next'
import Link from 'next/link'
import { requireMember } from '@/lib/auth'
import { LiveSearch } from '@/components/live-search'
import { CAN } from '@/lib/roles'
import { createClient } from '@/lib/supabase/server'
import { CLIENT_KIND, label } from '@/lib/labels'
import { eur, fmtMinutes } from '@/lib/format'
import { Badge, Empty, PageHead } from '@/components/ui'
import { ActionForm } from '@/components/action-form'
import { SubmitButton } from '@/components/submit-button'
import { deleteClientRecord } from './actions'
import { ColumnPicker } from '@/components/column-picker'
import { MemberAvatar } from '@/components/avatars'
import { getTablePrefs } from '@/lib/queries'
import { orderColumns } from '@/lib/columns'
import { EditIcon, TrashIcon } from '@/components/row-icons'
import { SortTh } from '@/components/sort-th'
import { Pagination } from '@/components/pagination'
import { fetchAll, pageInfo, paging } from '@/lib/paging'

export const metadata: Metadata = { title: 'Clientes' }

const COLUMNS = [
  { key: 'numero', label: 'Nº' },
  { key: 'cliente', label: 'Cliente', locked: true },
  { key: 'telemovel', label: 'Telemóvel' },
  { key: 'email', label: 'E-mail' },
  { key: 'responsavel', label: 'Responsável' },
  { key: 'casos', label: 'Casos' },
  { key: 'horas', label: 'Horas' },
  { key: 'cobrado', label: 'Cobrado', manager: true },
  { key: 'por_faturar', label: 'Por faturar', manager: true },
  { key: 'total', label: 'Valor total' },
  { key: 'custo', label: 'Custo', manager: true },
  { key: 'rgpd', label: 'RGPD' },
]

const SORTS = ['numero', 'cliente', 'telemovel', 'email', 'responsavel', 'casos', 'horas', 'cobrado', 'por_faturar', 'total', 'custo', 'rgpd'] as const
type Sort = typeof SORTS[number]

const tel = (phone: string) => `tel:${phone.replace(/[^\d+]/g, '')}`

export default async function Clientes({ searchParams }: { searchParams: Promise<{ q?: string; arquivo?: string; ordem?: string; dir?: string; apagado?: string; editado?: string; pagina?: string; por?: string }> }) {
  const me = await requireMember()
  const manager = CAN.billing(me.role)
  const sp = await searchParams
  const { q = '', arquivo, ordem, dir: dirParam, apagado, editado } = sp
  const pg = paging(sp)
  const admin = me.role === 'socio'
  // ?arquivo=1 → arquivados · ?arquivo=todos → todos · sem parâmetro → ativos
  const view: 'ativos' | 'arquivados' | 'todos' = arquivo === '1' ? 'arquivados' : arquivo === 'todos' ? 'todos' : 'ativos'
  const archived = view === 'arquivados'
  const arquivoParam = view === 'arquivados' ? '1' : view === 'todos' ? 'todos' : undefined
  // Ordenação: ?ordem=<coluna>&dir=desc (o antigo ?ordem=desc continua a significar Nº decrescente)
  const sort: Sort = (SORTS as readonly string[]).includes(ordem ?? '') ? ordem as Sort : 'numero'
  const dir: 'asc' | 'desc' = dirParam === 'desc' || ordem === 'desc' ? 'desc' : 'asc'
  const db = await createClient()
  // Lista paginada, ordenada e filtrada na base de dados (vista client_list já traz os totais)
  const SORT_COL: Record<Sort, string> = {
    numero: 'number', cliente: 'name', telemovel: 'phone', email: 'email', responsavel: 'responsible_name',
    casos: 'cases_total', horas: 'billable_minutes', cobrado: 'billed', por_faturar: 'unbilled', total: 'amount', custo: 'cost', rgpd: 'rgpd_consent',
  }
  // Pesquisa por nº de cliente, nome, NIF, telemóvel ou e-mail.
  // Telemóvel e NIF ignoram espaços e outros separadores ("912345678" encontra "912 345 678").
  const term = q.replace(/[%,()"\\:]/g, ' ').trim()
  const or: string[] = []
  if (term) {
    const like = `"%${term}%"`
    or.push(`name.ilike.${like}`, `email.ilike.${like}`, `nif.ilike.${like}`, `phone.ilike.${like}`)
    const num = term.match(/^(?:n[º°o.]?\s*|#)?(\d{1,9})$/i)
    if (num) or.push(`number.eq.${Number(num[1])}`)
    const digits = term.replace(/\D/g, '')
    if (digits.length >= 3 && digits.length === term.replace(/[\s.+\-\/]/g, '').length) {
      const loose = digits.split('').join('[^0-9]*')
      or.push(`phone.imatch."${loose}"`, `nif.imatch."${loose}"`)
    }
  }
  const filtered = <T,>(sel: string, opts?: { count: 'exact' }) => {
    let b = db.from('client_list').select(sel, opts)
    if (view !== 'todos') b = b.eq('archived', archived)
    if (or.length) b = b.or(or.join(','))
    return b as unknown as T
  }
  type Row = {
    id: string; number: number; kind: string; name: string; nif: string | null; email: string | null; phone: string | null
    rgpd_consent: boolean; archived: boolean; responsible_name: string | null
    cases_total: number; cases_open: number; billable_minutes: number; nonbillable_minutes: number
    amount: number; cost: number; unbilled: number; billed: number
  }
  const listQ = (from: number, to: number) => filtered<any>('*', { count: 'exact' })
    .order(SORT_COL[sort], { ascending: dir === 'asc', nullsFirst: false }).order('number', { ascending: true }).range(from, to)
  // Totais do topo: todos os clientes filtrados (só colunas numéricas)
  type Sums = Pick<Row, 'cases_open' | 'billable_minutes' | 'amount' | 'unbilled' | 'cost'>
  const sumsQ = fetchAll<Sums>((a, b) => filtered<any>('id, cases_open, billable_minutes, amount, unbilled, cost').order('id').range(a, b))

  let [first, sumRows, { hidden, order }] = await Promise.all([listQ(pg.from, pg.to), sumsQ, getTablePrefs('clientes')])
  const total = first.error || first.count == null ? sumRows.length : first.count
  const info = pageInfo(pg, total)
  if (info.page !== pg.page || first.error) first = await listQ((info.page - 1) * pg.size, info.page * pg.size - 1)
  const pageRows = (first.data ?? []) as Row[]

  const columns = COLUMNS.filter(c => !c.manager || manager)
  const show = (k: string) => columns.some(c => c.key === k) && !hidden.has(k)
  // Colunas pela ordem escolhida pelo utilizador (o nome do cliente aparece sempre)
  const cols = orderColumns(columns.map(c => c.key), order).filter(k => k === 'cliente' || show(k))
  const sum = (k: keyof Sums) => sumRows.reduce((s, t) => s + Number(t[k] ?? 0), 0)
  const qs = (extra: Record<string, string | undefined>) => {
    const p = new URLSearchParams()
    if (q) p.set('q', q)
    if (arquivoParam) p.set('arquivo', arquivoParam)
    if (sort !== 'numero') p.set('ordem', sort)
    if (dir !== 'asc') p.set('dir', dir)
    if (pg.size !== 25) p.set('por', String(pg.size))
    for (const [k, v] of Object.entries(extra)) v ? p.set(k, v) : p.delete(k)
    const s = p.toString()
    return `/backoffice/clientes${s ? `?${s}` : ''}`
  }
  const th = { sort, dir, href: (c: string, d: 'asc' | 'desc') => qs({ ordem: c === 'numero' ? undefined : c, dir: d === 'asc' ? undefined : d }) } as const

  const HEAD: Record<string, () => React.ReactNode> = {
    numero: () => <SortTh key="numero" col="numero" className="num" {...th}>Nº</SortTh>,
    cliente: () => <SortTh key="cliente" col="cliente" primary {...th}>Cliente</SortTh>,
    telemovel: () => <SortTh key="telemovel" col="telemovel" {...th}>Telemóvel</SortTh>,
    email: () => <SortTh key="email" col="email" {...th}>E-mail</SortTh>,
    responsavel: () => <SortTh key="responsavel" col="responsavel" {...th}>Responsável</SortTh>,
    casos: () => <SortTh key="casos" col="casos" title="Casos concluídos / total" {...th}>Casos</SortTh>,
    horas: () => <SortTh key="horas" col="horas" className="num" {...th}>Horas</SortTh>,
    cobrado: () => <SortTh key="cobrado" col="cobrado" className="num" title="Já faturado (notas de honorários)" {...th}>Cobrado</SortTh>,
    por_faturar: () => <SortTh key="por_faturar" col="por_faturar" className="num" {...th}>Por faturar</SortTh>,
    total: () => <SortTh key="total" col="total" className="num" {...th}>Valor total</SortTh>,
    custo: () => <SortTh key="custo" col="custo" className="num" title="Custo interno do escritório com este cliente" {...th}>Custo</SortTh>,
    rgpd: () => <SortTh key="rgpd" col="rgpd" {...th}>RGPD</SortTh>,
  }

  return (
    <>
      <PageHead
        eyebrow="Escritório"
        title="Clientes"
        desc={`${total} ${view === 'todos' ? 'no total (ativos e arquivados)' : view}`}
        actions={<Link className="btn btn--sm" href="/backoffice/clientes/novo">Novo cliente</Link>}
      />

      {apagado && <p className="alert alert--info" role="status" style={{ marginBottom: '1.25rem' }}>Cliente <strong>{apagado}</strong> apagado.</p>}
      {editado && <p className="alert alert--info" role="status" style={{ marginBottom: '1.25rem' }}>Dados de <strong>{editado}</strong> guardados.</p>}

      {!!total && (
        <div className="totals">
          <div><p>Casos ativos</p><p>{sum('cases_open')}</p></div>
          <div><p>Horas faturáveis</p><p>{fmtMinutes(sum('billable_minutes'))}</p></div>
          {manager && <div><p>Cobrado</p><p>{eur(sum('amount') - sum('unbilled'))}</p></div>}
          {manager && <div><p>Por faturar</p><p>{eur(sum('unbilled'))}</p></div>}
          <div><p>Valor total</p><p>{eur(sum('amount'))}</p></div>
          {manager && <div><p>Custo</p><p>{eur(sum('cost'))}</p></div>}
        </div>
      )}

      <div className="toolbar">
        <LiveSearch placeholder="Nº, nome, NIF, telemóvel ou e-mail" />
        <nav className="tabs" aria-label="Estado">
          <Link href={qs({ arquivo: undefined })} aria-current={view === 'ativos' ? 'page' : undefined}>Ativos</Link>
          <Link href={qs({ arquivo: '1' })} aria-current={view === 'arquivados' ? 'page' : undefined}>Arquivados</Link>
          <Link href={qs({ arquivo: 'todos' })} aria-current={view === 'todos' ? 'page' : undefined}>Todos</Link>
        </nav>
        <ColumnPicker table="clientes" columns={columns.map(({ key, label, locked }) => ({ key, label, locked }))} hidden={[...hidden]} order={order} note="O nome do cliente aparece sempre." />
      </div>

      {!pageRows.length ? (
        <Empty title={q ? 'Sem resultados' : archived ? 'Sem clientes arquivados' : 'Ainda sem clientes'}>
          {q ? 'Experimente outra pesquisa.' : archived ? '' : 'Crie o primeiro cliente ou converta uma lead.'}
        </Empty>
      ) : (
        <div className="card table-wrap">
          <table className="table table--dense">
            <thead><tr>
              {cols.map(c => HEAD[c]?.())}
              {admin && <th className="num"><span className="sr-only">Ações</span></th>}
            </tr></thead>
            <tbody>
              {pageRows.map(c => {
                const t = c
                const amount = Number(t?.amount ?? 0), unbilled = Number(t?.unbilled ?? 0)
                const CELL: Record<string, () => React.ReactNode> = {
                  numero: () => <td key="numero" className="num muted card-hide">{c.number}</td>,
                  cliente: () => <td key="cliente">
                    <Link className="row-link" href={`/backoffice/clientes/${c.id}`}>{c.name}</Link>
                    {view === 'todos' && c.archived && <> <Badge tone="off">Arquivado</Badge></>}
                    <div className="small muted">{[label(CLIENT_KIND, c.kind), c.nif && `NIF ${c.nif}`].filter(Boolean).join(' · ')}</div>
                  </td>,
                  telemovel: () => <td key="telemovel" className="small nowrap">{c.phone ? <a href={tel(c.phone)}>{c.phone}</a> : <span className="muted">—</span>}</td>,
                  email: () => <td key="email" className="small">{c.email ? <a className="cell-clip" href={`mailto:${c.email}`} title={c.email}>{c.email}</a> : <span className="muted">—</span>}</td>,
                  responsavel: () => <td key="responsavel" className="small"><MemberAvatar name={c.responsible_name} /></td>,
                  // Casos concluídos / total, como as tarefas nos casos
                  casos: () => {
                    const total = t?.cases_total ?? 0, done = total - (t?.cases_open ?? 0)
                    return <td key="casos" className="small" title={`${done} concluídos de ${total} · ${t?.cases_open ?? 0} ativos`}>
                      {total ? <span className="task-progress"><span className="task-progress__bar"><span style={{ width: `${Math.round(done / total * 100)}%` }} /></span>{done}/{total}</span> : <span className="muted">—</span>}</td>
                  },
                  horas: () => <td key="horas" className="num">
                    {fmtMinutes(t?.billable_minutes ?? 0)}
                    {!!t?.nonbillable_minutes && <div className="small muted">+{fmtMinutes(t.nonbillable_minutes)} n/ fat.</div>}
                  </td>,
                  cobrado: () => <td key="cobrado" className="num">{eur(amount - unbilled)}</td>,
                  por_faturar: () => <td key="por_faturar" className="num">{eur(unbilled)}</td>,
                  total: () => <td key="total" className="num"><strong style={{ fontWeight: 500 }}>{eur(amount)}</strong></td>,
                  custo: () => <td key="custo" className="num">{eur(t?.cost ?? 0)}</td>,
                  rgpd: () => <td key="rgpd">{c.rgpd_consent ? <Badge tone="ok">Sim</Badge> : <Badge tone="warn">Em falta</Badge>}</td>,
                }
                return (
                  <tr key={c.id}>
                    {cols.map(c => CELL[c]?.())}
                    {admin && (
                      <td className="num cell-actions">
                        <div className="row-actions">
                          <Link className="icon-btn" href={`/backoffice/clientes/${c.id}/editar`} title={`Editar ${c.name}`} aria-label={`Editar ${c.name}`}><EditIcon /></Link>
                          <ActionForm action={deleteClientRecord}>
                            <input type="hidden" name="id" value={c.id} />
                            <SubmitButton className="icon-btn icon-btn--danger" pendingText="…"
                              confirm={`Apagar definitivamente o cliente "${c.name}"? Esta ação não pode ser desfeita.`}><TrashIcon /><span className="sr-only">Apagar {c.name}</span></SubmitButton>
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
      <Pagination info={info} path="/backoffice/clientes" label="clientes"
        params={{ q: q || undefined, arquivo: arquivoParam, ordem: sort !== 'numero' ? sort : undefined, dir: dir !== 'asc' ? dir : undefined }} />
    </>
  )
}
