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
import { getHiddenColumns } from '@/lib/queries'

export const metadata: Metadata = { title: 'Clientes' }

type Totals = {
  cases_total: number; cases_open: number; billable_minutes: number; nonbillable_minutes: number
  amount: number; cost: number; unbilled: number
}

const COLUMNS = [
  { key: 'numero', label: 'Nº' },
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

const PENCIL = 'M4 20h4L19 9a2.8 2.8 0 0 0-4-4L4 16v4zM13.5 6.5l4 4'
const TRASH = 'M4 7h16M9 7V4h6v3M6 7l1 13h10l1-13M10 11v6M14 11v6'
const Icon = ({ d }: { d: string }) => (
  <svg viewBox="0 0 24 24" aria-hidden="true" width="14" height="14"><path d={d} fill="none" stroke="currentColor" strokeWidth="1.5" strokeLinecap="round" strokeLinejoin="round" /></svg>
)

const tel = (phone: string) => `tel:${phone.replace(/[^\d+]/g, '')}`

export default async function Clientes({ searchParams }: { searchParams: Promise<{ q?: string; arquivo?: string; ordem?: string; apagado?: string; editado?: string }> }) {
  const me = await requireMember()
  const manager = CAN.billing(me.role)
  const { q = '', arquivo, ordem, apagado, editado } = await searchParams
  const admin = me.role === 'socio'
  const archived = arquivo === '1'
  const desc = ordem === 'desc'
  const db = await createClient()
  let query = db.from('clients')
    .select('id, number, kind, name, nif, email, phone, rgpd_consent, responsible:profiles!clients_responsible_id_fkey(full_name)')
    .eq('archived', archived).order('number', { ascending: !desc })
  // Pesquisa por nº de cliente, nome, NIF, telemóvel ou e-mail.
  // Telemóvel e NIF ignoram espaços e outros separadores ("912345678" encontra "912 345 678").
  const term = q.replace(/[%,()"\\:]/g, ' ').trim()
  if (term) {
    const like = `"%${term}%"`
    const or = [`name.ilike.${like}`, `email.ilike.${like}`, `nif.ilike.${like}`, `phone.ilike.${like}`]
    const num = term.match(/^(?:n[º°o.]?\s*|#)?(\d{1,9})$/i)
    if (num) or.push(`number.eq.${Number(num[1])}`)
    const digits = term.replace(/\D/g, '')
    if (digits.length >= 3 && digits.length === term.replace(/[\s.+\-\/]/g, '').length) {
      const loose = digits.split('').join('[^0-9]*')
      or.push(`phone.imatch."${loose}"`, `nif.imatch."${loose}"`)
    }
    query = query.or(or.join(','))
  }
  // Lista e totais em paralelo (os totais são poucos e filtrados aqui para os clientes listados)
  const [{ data: clients }, { data: totalsRows }, hidden] = await Promise.all([query, db.from('client_totals').select('*'), getHiddenColumns('clientes')])
  const columns = COLUMNS.filter(c => !c.manager || manager)
  const show = (k: string) => columns.some(c => c.key === k) && !hidden.has(k)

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

      {apagado && <p className="alert alert--info" role="status" style={{ marginBottom: '1.25rem' }}>Cliente <strong>{apagado}</strong> apagado.</p>}
      {editado && <p className="alert alert--info" role="status" style={{ marginBottom: '1.25rem' }}>Dados de <strong>{editado}</strong> guardados.</p>}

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
        <ColumnPicker table="clientes" columns={columns.map(({ key, label }) => ({ key, label }))} hidden={[...hidden]} note="O nome do cliente aparece sempre." />
      </div>

      {!clients?.length ? (
        <Empty title={q ? 'Sem resultados' : archived ? 'Sem clientes arquivados' : 'Ainda sem clientes'}>
          {q ? 'Experimente outra pesquisa.' : archived ? '' : 'Crie o primeiro cliente ou converta uma lead.'}
        </Empty>
      ) : (
        <div className="card table-wrap">
          <table className="table table--dense">
            <thead><tr>
              {show('numero') && <th className="num">
                <Link className="th-sort" href={qs({ ordem: desc ? undefined : 'desc' })}
                  title={desc ? 'Ordenar por ordem crescente' : 'Ordenar por ordem decrescente'}>Nº <span aria-hidden="true">{desc ? '↓' : '↑'}</span></Link>
              </th>}
              <th data-primary>Cliente</th>
              {show('telemovel') && <th>Telemóvel</th>}
              {show('email') && <th>E-mail</th>}
              {show('responsavel') && <th>Responsável</th>}
              {show('casos') && <th className="num" title="Ativos / total">Casos</th>}
              {show('horas') && <th className="num">Horas</th>}
              {show('cobrado') && <th className="num" title="Já faturado (pré-faturas)">Cobrado</th>}
              {show('por_faturar') && <th className="num">Por faturar</th>}
              {show('total') && <th className="num">Valor total</th>}
              {show('custo') && <th className="num" title="Custo interno do escritório com este cliente">Custo</th>}
              {show('rgpd') && <th>RGPD</th>}
              {admin && <th className="num"><span className="sr-only">Ações</span></th>}
            </tr></thead>
            <tbody>
              {clients.map(c => {
                const t = totals.get(c.id)
                const amount = Number(t?.amount ?? 0), unbilled = Number(t?.unbilled ?? 0)
                return (
                  <tr key={c.id}>
                    {show('numero') && <td className="num muted card-hide">{c.number}</td>}
                    <td>
                      <Link className="row-link" href={`/backoffice/clientes/${c.id}`}>{c.name}</Link>
                      <div className="small muted">{[label(CLIENT_KIND, c.kind), c.nif && `NIF ${c.nif}`].filter(Boolean).join(' · ')}</div>
                    </td>
                    {show('telemovel') && <td className="small nowrap">{c.phone ? <a href={tel(c.phone)}>{c.phone}</a> : <span className="muted">—</span>}</td>}
                    {show('email') && <td className="small">{c.email ? <a className="cell-clip" href={`mailto:${c.email}`} title={c.email}>{c.email}</a> : <span className="muted">—</span>}</td>}
                    {show('responsavel') && <td className="small"><MemberAvatar name={(c.responsible as any)?.full_name} /></td>}
                    {show('casos') && <td className="num cases-count"><b>{t?.cases_open ?? 0}</b><span className="muted small"> / {t?.cases_total ?? 0}</span></td>}
                    {show('horas') && <td className="num">
                      {fmtMinutes(t?.billable_minutes ?? 0)}
                      {!!t?.nonbillable_minutes && <div className="small muted">+{fmtMinutes(t.nonbillable_minutes)} n/ fat.</div>}
                    </td>}
                    {show('cobrado') && <td className="num">{eur(amount - unbilled)}</td>}
                    {show('por_faturar') && <td className="num">{eur(unbilled)}</td>}
                    {show('total') && <td className="num"><strong style={{ fontWeight: 500 }}>{eur(amount)}</strong></td>}
                    {show('custo') && <td className="num">{eur(t?.cost ?? 0)}</td>}
                    {show('rgpd') && <td>{c.rgpd_consent ? <Badge tone="ok">Sim</Badge> : <Badge tone="warn">Em falta</Badge>}</td>}
                    {admin && (
                      <td className="num cell-actions">
                        <div className="row-actions">
                          <Link className="icon-btn" href={`/backoffice/clientes/${c.id}/editar`} title={`Editar ${c.name}`} aria-label={`Editar ${c.name}`}><Icon d={PENCIL} /></Link>
                          <ActionForm action={deleteClientRecord}>
                            <input type="hidden" name="id" value={c.id} />
                            <SubmitButton className="icon-btn icon-btn--danger" pendingText="…"
                              confirm={`Apagar definitivamente o cliente "${c.name}"? Esta ação não pode ser desfeita.`}><Icon d={TRASH} /><span className="sr-only">Apagar {c.name}</span></SubmitButton>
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
    </>
  )
}
