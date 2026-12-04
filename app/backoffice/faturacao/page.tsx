import type { Metadata } from 'next'
import Link from 'next/link'
import { requireMember } from '@/lib/auth'
import { CAN } from '@/lib/roles'
import { createClient } from '@/lib/supabase/server'
import { INVOICE_STATUS, label } from '@/lib/labels'
import { eur, fmtDate, fmtMinutes } from '@/lib/format'
import { LiveSearch } from '@/components/live-search'
import { SortTh } from '@/components/sort-th'
import { Badge, Empty, PageHead } from '@/components/ui'
import { Pagination } from '@/components/pagination'
import { fetchAll, pageInfo, paging, slicePage } from '@/lib/paging'
import { syncFeeNotePayment } from '@/lib/billing/payment'

export const metadata: Metadata = { title: 'Faturação' }

const PATH = '/backoffice/faturacao'
const VALUE_FILTERS = { todos: 'Todos', com: 'Com valor', sem: 'Sem valor (0 €)' } as const
const STATUS_FILTERS = { todas: 'Todas', ...INVOICE_STATUS } as const
// Ordenações possíveis em cada separador (a 1.ª é a predefinida)
const PENDING_SORTS = ['valor', 'cliente', 'registos', 'tempo'] as const
const INVOICE_SORTS = ['data', 'numero', 'total'] as const

type SP = { vista?: string; q?: string; valor?: string; estado?: string; ordem?: string; dir?: string; pagina?: string; por?: string }

// Pesquisa sem acentos nem maiúsculas
const fold = (s: string) => s.normalize('NFD').replace(/[\u0300-\u036f]/g, '').toLowerCase()

export default async function Faturacao({ searchParams }: { searchParams: Promise<SP> }) {
  const me = await requireMember()
  if (!CAN.billing(me.role)) return <Empty title="Sem acesso">A faturação está disponível apenas para sócios e financeiro.</Empty>

  const sp = await searchParams
  const vista = sp.vista === 'notas' || sp.vista === 'pre-faturas' ? 'notas' : 'por-faturar'
  const q = (sp.q ?? '').trim()
  const valor = sp.valor && sp.valor in VALUE_FILTERS ? sp.valor : 'todos'
  const estado = sp.estado && sp.estado in STATUS_FILTERS ? sp.estado : 'todas'
  const sorts: readonly string[] = vista === 'por-faturar' ? PENDING_SORTS : INVOICE_SORTS
  const ordem = sp.ordem && sorts.includes(sp.ordem) ? sp.ordem : sorts[0]
  // Valores e datas começam pelo maior/mais recente; textos por ordem alfabética
  const defaultDir = ordem === 'cliente' || ordem === 'numero' ? 'asc' : 'desc'
  const dir: 'asc' | 'desc' = sp.dir === 'asc' || sp.dir === 'desc' ? sp.dir : defaultDir
  const pg = paging(sp)
  const db = await createClient()

  // Parâmetros atuais (para links de filtros, ordenação e paginação)
  const params = (extra: Partial<Record<keyof SP, string | undefined>> = {}) => {
    const base: Partial<Record<keyof SP, string | undefined>> = {
      vista: vista !== 'por-faturar' ? vista : undefined,
      q: q || undefined,
      valor: vista === 'por-faturar' && valor !== 'todos' ? valor : undefined,
      estado: vista === 'notas' && estado !== 'todas' ? estado : undefined,
      ordem: ordem !== sorts[0] ? ordem : undefined,
      dir: dir !== defaultDir ? dir : undefined,
      ...extra,
    }
    return base
  }
  const href = (extra: Partial<Record<keyof SP, string | undefined>> = {}) => {
    const p = new URLSearchParams()
    for (const [k, v] of Object.entries(params(extra))) if (v) p.set(k, v)
    if (pg.size !== 25 && !('por' in extra)) p.set('por', String(pg.size))
    const s = p.toString()
    return `${PATH}${s ? `?${s}` : ''}`
  }
  const th = {
    sort: ordem, dir,
    href: (col: string, d: 'asc' | 'desc') => {
      // 1.º clique numa coluna usa a ordem natural dessa coluna
      const natural = col === 'cliente' || col === 'numero' ? 'asc' : 'desc'
      const next = col === ordem ? d : natural
      return href({ ordem: col === sorts[0] ? undefined : col, dir: next === natural ? undefined : next, pagina: undefined })
    },
  }

  // Horas por faturar já agrupadas por cliente na base de dados (uma linha por cliente)
  const [allPending, invCount] = await Promise.all([
    fetchAll((a, b) => db.from('unbilled_by_client').select('client_id, client_name, entries, minutes, amount').order('client_id').range(a, b)),
    db.from('invoices').select('id', { count: 'exact', head: true }),
  ])
  const pendingAll = allPending.map(r => ({ id: r.client_id as string, name: (r.client_name ?? '') as string, minutes: Number(r.minutes), amount: Number(r.amount), count: Number(r.entries) }))
  const totalPending = pendingAll.reduce((s, r) => s + r.amount, 0)

  const tabs = (
    <nav className="tabs" aria-label="Separador">
      <Link href={PATH} aria-current={vista === 'por-faturar' ? 'page' : undefined}>Por faturar · {eur(totalPending)}</Link>
      <Link href={`${PATH}?vista=notas`} aria-current={vista === 'notas' ? 'page' : undefined}>Notas de honorários{invCount.count ? ` · ${invCount.count}` : ''}</Link>
    </nav>
  )

  return (
    <>
      <PageHead eyebrow="Escritório" title="Faturação"
        desc="Notas de honorários com o tempo de cada caso e tarefa. A fatura oficial é emitida no software certificado pela AT."
        actions={<>
          <Link className="btn btn--ghost btn--sm" href={`${PATH}/modelo`}>Configurar modelo</Link>
          <Link className="btn btn--sm" href={`${PATH}/nova`}>Nova nota de honorários</Link>
        </>} />
      {vista === 'por-faturar' ? await pendingView() : await invoicesView()}
    </>
  )

  // ── Por faturar ────────────────────────────────────────────────────────
  async function pendingView() {
    const term = fold(q)
    const sign = dir === 'asc' ? 1 : -1
    const rows = pendingAll
      .filter(r => valor === 'com' ? r.amount > 0 : valor === 'sem' ? r.amount <= 0 : true)
      .filter(r => !term || fold(r.name).includes(term))
      .sort((a, b) => sign * (
        ordem === 'cliente' ? a.name.localeCompare(b.name, 'pt') :
        ordem === 'registos' ? a.count - b.count :
        ordem === 'tempo' ? a.minutes - b.minutes :
        a.amount - b.amount) || a.name.localeCompare(b.name, 'pt'))
    const { rows: page, info } = slicePage(rows, pg)
    const filtered = valor !== 'todos' || !!term
    const sum = rows.reduce((s, r) => s + r.amount, 0)

    return (
      <>
        <div className="toolbar">
          {tabs}
          <LiveSearch placeholder="Pesquisar cliente" />
          <nav className="tabs" aria-label="Valor">
            {Object.entries(VALUE_FILTERS).map(([k, v]) => (
              <Link key={k} href={href({ valor: k === 'todos' ? undefined : k, pagina: undefined })} aria-current={valor === k ? 'page' : undefined}>{v}</Link>
            ))}
          </nav>
        </div>
        <div className="card">
          <h2>Por faturar · {eur(filtered ? sum : totalPending)}{filtered && <span className="small muted"> · {rows.length} de {pendingAll.length} clientes</span>}</h2>
          {!page.length ? <p className="small muted">{filtered ? 'Nenhum cliente corresponde aos filtros.' : 'Não há horas faturáveis por faturar.'}</p> : (
            <div className="table-wrap">
              <table className="table">
                <thead><tr>
                  <SortTh col="cliente" {...th} primary>Cliente</SortTh>
                  <SortTh col="registos" {...th} className="num">Registos</SortTh>
                  <SortTh col="tempo" {...th} className="num">Tempo</SortTh>
                  <SortTh col="valor" {...th} className="num">Valor</SortTh>
                  <th><span className="sr-only">Ações</span></th>
                </tr></thead>
                <tbody>{page.map(r => (
                  <tr key={r.id}>
                    <td><Link className="row-link" href={`/backoffice/clientes/${r.id}`}>{r.name}</Link></td>
                    <td className="num">{r.count}</td>
                    <td className="num">{fmtMinutes(r.minutes)}</td>
                    <td className="num">{eur(r.amount)}</td>
                    <td className="num"><Link className="btn btn--sm" href={`${PATH}/nova?cliente=${r.id}`}>Criar nota</Link></td>
                  </tr>
                ))}</tbody>
              </table>
            </div>
          )}
          <Pagination info={info} path={PATH} label="clientes" params={params()} />
        </div>
      </>
    )
  }

  // ── Notas de honorários ────────────────────────────────────────────────────────
  async function invoicesView() {
    // Pesquisa: número da nota ou nome do cliente
    const term = q.replace(/[%,()"\\:]/g, ' ').trim()
    let clientIds: string[] = []
    if (term) {
      const { data } = await db.from('clients').select('id').ilike('name', `%${term}%`).limit(300)
      clientIds = (data ?? []).map(c => c.id)
    }
    const listQ = (from: number, to: number) => {
      let b = db.from('invoices').select('id, number, status, total, vat_rate, created_at, sent_at, paid_at, client_id, client:clients(name)', { count: 'exact' })
      if (estado !== 'todas') b = b.eq('status', estado as keyof typeof INVOICE_STATUS)
      if (term) b = b.or([`number.ilike."%${term}%"`, ...(clientIds.length ? [`client_id.in.(${clientIds.join(',')})`] : [])].join(','))
      const asc = dir === 'asc'
      if (ordem === 'numero') b = b.order('number', { ascending: asc })
      else if (ordem === 'total') b = b.order('total', { ascending: asc })
      else b = b.order('created_at', { ascending: asc })
      return b.order('id').range(from, to)
    }
    let inv = await listQ(pg.from, pg.to)
    const total = inv.error || inv.count == null ? ((await listQ(0, 0)).count ?? 0) : inv.count
    const info = pageInfo(pg, total)
    if (info.page !== pg.page || inv.error) inv = await listQ((info.page - 1) * pg.size, info.page * pg.size - 1)
    const invoices = inv.data ?? []
    // Notas já abertas pelo cliente (só as desta página)
    const { data: evRows } = invoices.length
      ? await db.from('fee_note_events').select('invoice_id, kind').in('kind', ['visualizada', 'pagamento_iniciado']).in('invoice_id', invoices.map(i => i.id))
      : { data: [] as { invoice_id: string; kind: string }[] }
    const seen = new Set((evRows ?? []).filter(r => r.kind === 'visualizada').map(r => r.invoice_id))
    // Pagamentos iniciados ainda sem confirmação do webhook: confirma no Stripe (só os desta página)
    const started = new Set((evRows ?? []).filter(r => r.kind === 'pagamento_iniciado').map(r => r.invoice_id))
    await Promise.all(invoices.filter(i => !i.paid_at && i.status !== 'anulada' && started.has(i.id)).map(async i => {
      if (await syncFeeNotePayment(i.id)) i.paid_at = new Date().toISOString()
    }))
    const filtered = estado !== 'todas' || !!term

    return (
      <>
        <div className="toolbar">
          {tabs}
          <LiveSearch placeholder="Número ou cliente" />
          <nav className="tabs" aria-label="Estado">
            {Object.entries(STATUS_FILTERS).map(([k, v]) => (
              <Link key={k} href={href({ estado: k === 'todas' ? undefined : k, pagina: undefined })} aria-current={estado === k ? 'page' : undefined}>{v}</Link>
            ))}
          </nav>
        </div>
        <div className="card">
          <h2>Notas de honorários{total ? ` · ${total}` : ''}</h2>
          {!invoices.length ? <p className="small muted">{filtered ? 'Nenhuma nota corresponde aos filtros.' : 'Ainda não há notas de honorários.'}</p> : (
            <div className="table-wrap">
              <table className="table">
                <thead><tr>
                  <SortTh col="numero" {...th} primary>Número</SortTh>
                  <th>Cliente</th>
                  <SortTh col="data" {...th}>Data</SortTh>
                  <SortTh col="total" {...th} className="num" title="Sem IVA">Honorários</SortTh>
                  <th>Estado</th>
                  <th>Acompanhamento</th>
                </tr></thead>
                <tbody>{invoices.map(i => (
                  <tr key={i.id}>
                    <td><Link className="row-link" href={`/backoffice/faturacao/${i.id}`}>{i.number}</Link></td>
                    <td>{(i.client as any)?.name ?? '—'}</td>
                    <td className="small">{fmtDate(i.created_at)}</td>
                    <td className="num">{eur(i.total)}</td>
                    <td><Badge tone={i.status === 'emitida' ? 'ok' : i.status === 'anulada' ? 'off' : undefined}>{label(INVOICE_STATUS, i.status)}</Badge></td>
                    <td>{i.paid_at ? <Badge tone="ok">Paga</Badge> : seen.has(i.id) ? <Badge>Vista</Badge> : i.sent_at ? <Badge tone="warn">Enviada · {fmtDate(i.sent_at)}</Badge> : <span className="muted small">Por enviar</span>}</td>
                  </tr>
                ))}</tbody>
              </table>
            </div>
          )}
          <Pagination info={info} path={PATH} label="notas" params={params()} />
        </div>
      </>
    )
  }
}
