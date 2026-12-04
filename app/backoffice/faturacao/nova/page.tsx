import type { Metadata } from 'next'
import Link from 'next/link'
import { requireMember } from '@/lib/auth'
import { CAN } from '@/lib/roles'
import { createClient } from '@/lib/supabase/server'
import { fetchAll } from '@/lib/paging'
import { getTemplate } from '@/lib/billing/note'
import { BackLink, Empty, PageHead } from '@/components/ui'
import { SearchSelect } from '@/components/search-select'
import { FeeNoteBuilder, type BuilderCase } from './builder'

export const metadata: Metadata = { title: 'Nova nota de honorários' }

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i

// Passo 1: cliente · Passos 2 e 3: casos e tarefas (com o tempo por faturar de cada uma)
export default async function NovaNota({ searchParams }: { searchParams: Promise<{ cliente?: string; caso?: string }> }) {
  const me = await requireMember()
  if (!CAN.billing(me.role)) return <Empty title="Sem acesso">A faturação está disponível apenas para sócios e financeiro.</Empty>
  const { cliente, caso } = await searchParams
  const db = await createClient()
  const clientId = cliente && UUID.test(cliente) ? cliente : null

  const [{ data: client }, rows, tpl] = clientId ? await Promise.all([
    db.from('clients').select('id, name, nif, email').eq('id', clientId).maybeSingle(),
    fetchAll((a, b) => db.from('unbilled_by_task')
      .select('case_id, case_reference, case_title, task_id, task_reference, task_title, task_status, entries, minutes, billable_minutes, amount')
      .eq('client_id', clientId).order('case_id').order('task_id', { nullsFirst: false }).range(a, b)),
    getTemplate(db),
  ]) : [{ data: null }, [], null]

  const byCase = new Map<string, BuilderCase>()
  for (const r of rows as any[]) {
    let c = byCase.get(r.case_id)
    if (!c) { c = { id: r.case_id, reference: r.case_reference ?? '', title: r.case_title ?? '', tasks: [] }; byCase.set(r.case_id, c) }
    c.tasks.push({
      id: r.task_id ?? null, reference: r.task_reference ?? null, title: r.task_id ? (r.task_title ?? 'Tarefa') : 'Outros serviços (tempo sem tarefa)',
      entries: r.entries, minutes: r.minutes, billableMinutes: r.billable_minutes, amount: Number(r.amount),
      // Só tarefas concluídas podem ser faturadas; o tempo sem tarefa entra sempre
      ready: !r.task_id || r.task_status === 'concluida',
    })
  }
  const cases = [...byCase.values()].sort((a, b) => a.reference.localeCompare(b.reference, 'pt', { numeric: true }))
  for (const c of cases) c.tasks.sort((a, b) => Number(a.id === null) - Number(b.id === null) || (a.reference ?? '').localeCompare(b.reference ?? '', 'pt', { numeric: true }))

  return (
    <>
      <BackLink href="/backoffice/faturacao">Faturação</BackLink>
      <PageHead eyebrow="Faturação" title="Nova nota de honorários"
        desc="Escolha o cliente, os casos e as tarefas concluídas. O que ficar de fora continua por faturar." />

      <div className="card" style={{ marginBottom: '1.25rem' }}>
        <h2>1 · Cliente</h2>
        <form className="inline-form" action="/backoffice/faturacao/nova">
          <div className="field field--grow">
            <label htmlFor="cliente">Cliente</label>
            <SearchSelect id="cliente" name="cliente" source="clientes" defaultValue={client?.id ?? ''} defaultLabel={client?.name ?? undefined} placeholder="Pesquisar cliente…" />
          </div>
          <button className="btn btn--sm" type="submit">{client ? 'Mudar' : 'Continuar'}</button>
        </form>
        {client && <p className="small muted" style={{ marginTop: '.75rem' }}>
          {client.nif ? `NIF ${client.nif}` : 'Sem NIF na ficha'} · {client.email || 'sem e-mail na ficha'} · <Link className="link" href={`/backoffice/clientes/${client.id}`}>Abrir ficha</Link>
        </p>}
      </div>

      {client && (!cases.length
        ? <Empty title="Nada por faturar">Este cliente não tem tempo registado por faturar.</Empty>
        : <FeeNoteBuilder clientId={client.id} clientName={client.name} cases={cases} onlyCase={caso && byCase.has(caso) ? caso : undefined} defaultVat={tpl?.vat_rate ?? 23} />)}
    </>
  )
}
