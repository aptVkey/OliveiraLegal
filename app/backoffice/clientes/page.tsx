import type { Metadata } from 'next'
import Link from 'next/link'
import { requireMember } from '@/lib/auth'
import { LiveSearch } from '@/components/live-search'
import { CAN } from '@/lib/roles'
import { createClient } from '@/lib/supabase/server'
import { CLIENT_KIND, label } from '@/lib/labels'
import { eur, fmtMinutes } from '@/lib/format'
import { Badge, Empty, PageHead } from '@/components/ui'

export const metadata: Metadata = { title: 'Clientes' }

type Totals = {
  cases_total: number; cases_open: number; billable_minutes: number; nonbillable_minutes: number
  amount: number; cost: number; unbilled: number
}

const tel = (phone: string) => `tel:${phone.replace(/[^\d+]/g, '')}`

export default async function Clientes({ searchParams }: { searchParams: Promise<{ q?: string; arquivo?: string; ordem?: string }> }) {
  const me = await requireMember()
  const manager = CAN.billing(me.role)
  const { q = '', arquivo, ordem } = await searchParams
  const archived = arquivo === '1'
  const desc = ordem === 'desc'
  const db = await createClient()
  let query = db.from('clients')
    .select('id, number, kind, name, nif, email, phone, rgpd_consent, responsible:profiles!clients_responsible_id_fkey(full_name)')
    .eq('archived', archived).order('number', { ascending: !desc })
  const term = q.replace(/[%,()]/g, '')
  if (term) {
    const n = /^\d+$/.test(term) ? `,number.eq.${term}` : ''
    query = query.or(`name.ilike.%${term}%,nif.ilike.%${term}%,email.ilike.%${term}%,phone.ilike.%${term}%${n}`)
  }
  // Lista e totais em paralelo (os totais são poucos e filtrados aqui para os clientes listados)
  const [{ data: clients }, { data: totalsRows }] = await Promise.all([query, db.from('client_totals').select('*')])

  const ids = new Set((clients ?? []).map(c => c.id))
  const totals = new Map<string, Totals>((totalsRows ?? []).filter(t => ids.has(t.client_id)).map(t => [t.client_id, t]))
  const sum = (k: keyof Totals) => [...totals.values()].reduce((s, t) => s + Number(t[k] ?? 0), 0)
  const qs = (extra: Record<string, string | undefined>) => {
    const p = new URLSearchParams()
    if (q) p.set('q', q)
    if (archived) p.set('arquivo', '1')
    if (desc) p.set('ordem', 'desc')
    for (const [k, v] of Object.entries(extra)) v ? p.set(k, v) : p.delete(k)
    const s = p.toString()
    return `/backoffice/clientes${s ? `?${s}` : ''}`
  }

  return (
    <>
      <PageHead
        eyebrow="Escritório"
        title="Clientes"
        desc={`${clients?.length ?? 0} ${archived ? 'arquivados' : 'ativos'}`}
        actions={<Link className="btn btn--sm" href="/backoffice/clientes/novo">Novo cliente</Link>}
      />

      {!!clients?.length && (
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
          <Link href={qs({ arquivo: undefined })} aria-current={!archived ? 'page' : undefined}>Ativos</Link>
          <Link href={qs({ arquivo: '1' })} aria-current={archived ? 'page' : undefined}>Arquivados</Link>
        </nav>
      </div>

      {!clients?.length ? (
        <Empty title={q ? 'Sem resultados' : archived ? 'Sem clientes arquivados' : 'Ainda sem clientes'}>
          {q ? 'Experimente outra pesquisa.' : archived ? '' : 'Crie o primeiro cliente ou converta uma lead.'}
        </Empty>
      ) : (
        <div className="card table-wrap">
          <table className="table table--dense">
            <thead><tr>
              <th className="num">
                <Link className="th-sort" href={qs({ ordem: desc ? undefined : 'desc' })}
                  title={desc ? 'Ordenar por ordem crescente' : 'Ordenar por ordem decrescente'}>Nº <span aria-hidden="true">{desc ? '↓' : '↑'}</span></Link>
              </th>
              <th data-primary>Cliente</th><th>Telemóvel</th><th>E-mail</th><th>Responsável</th>
              <th className="num" title="Ativos / total">Casos</th><th className="num">Horas</th>
              {manager && <th className="num" title="Já faturado (pré-faturas)">Cobrado</th>}
              {manager && <th className="num">Por faturar</th>}
              <th className="num">Valor total</th>
              {manager && <th className="num" title="Custo interno do escritório com este cliente">Custo</th>}
              <th>RGPD</th>
            </tr></thead>
            <tbody>
              {clients.map(c => {
                const t = totals.get(c.id)
                const amount = Number(t?.amount ?? 0), unbilled = Number(t?.unbilled ?? 0)
                return (
                  <tr key={c.id}>
                    <td className="num muted card-hide">{c.number}</td>
                    <td>
                      <Link className="row-link" href={`/backoffice/clientes/${c.id}`}>{c.name}</Link>
                      <div className="small muted">{[`Nº ${c.number}`, label(CLIENT_KIND, c.kind), c.nif && `NIF ${c.nif}`].filter(Boolean).join(' · ')}</div>
                    </td>
                    <td className="small nowrap">{c.phone ? <a href={tel(c.phone)}>{c.phone}</a> : <span className="muted">—</span>}</td>
                    <td className="small">{c.email ? <a className="cell-clip" href={`mailto:${c.email}`} title={c.email}>{c.email}</a> : <span className="muted">—</span>}</td>
                    <td className="small nowrap">{(c.responsible as any)?.full_name ?? <span className="muted">—</span>}</td>
                    <td className="num cases-count"><b>{t?.cases_open ?? 0}</b><span className="muted small"> / {t?.cases_total ?? 0}</span></td>
                    <td className="num">
                      {fmtMinutes(t?.billable_minutes ?? 0)}
                      {!!t?.nonbillable_minutes && <div className="small muted">+{fmtMinutes(t.nonbillable_minutes)} n/ fat.</div>}
                    </td>
                    {manager && <td className="num">{eur(amount - unbilled)}</td>}
                    {manager && <td className="num">{eur(unbilled)}</td>}
                    <td className="num"><strong style={{ fontWeight: 500 }}>{eur(amount)}</strong></td>
                    {manager && <td className="num">{eur(t?.cost ?? 0)}</td>}
                    <td>{c.rgpd_consent ? <Badge tone="ok">Sim</Badge> : <Badge tone="warn">Em falta</Badge>}</td>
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
