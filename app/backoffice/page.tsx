import type { Metadata } from 'next'
import Link from 'next/link'
import { requireMember } from '@/lib/auth'
import { CAN } from '@/lib/roles'
import { createClient } from '@/lib/supabase/server'
import { eur, fmtMinutes, todayISO } from '@/lib/format'
import { PageHead, Stat } from '@/components/ui'
import { TaskTable, type TaskRow } from './tarefas/task-table'
import { TaskNotice } from './tarefas/task-notice'
import { DUE_FILTERS, applyDue, dueFilter, type DueFilter } from '@/lib/task-due'
import { fetchAll } from '@/lib/paging'

export const metadata: Metadata = { title: 'Painel' }

export default async function Painel({ searchParams }: { searchParams: Promise<{ editada?: string; apagada?: string; prazo?: string }> }) {
  const { prazo, ...notice } = await searchParams
  const due = dueFilter(prazo)
  const me = await requireMember()
  const db = await createClient()
  const today = todayISO()
  const monthStart = `${today.slice(0, 8)}01T00:00:00Z`
  const SHOW = 10
  // As minhas tarefas em aberto (com ou sem filtro de prazo)
  const mine = () => db.from('tasks').select('id', { count: 'exact', head: true })
    .eq('assignee_id', me.id).not('status', 'in', '(concluida,cancelada)')
  const keys = Object.keys(DUE_FILTERS) as DueFilter[]

  const [leads, cases, myTasks, myTime, unbilled, ...counts] = await Promise.all([
    db.from('leads').select('estimated_value').not('stage', 'in', '(ganho,perdido)'),
    db.from('cases').select('id', { count: 'exact', head: true }).neq('status', 'fechado'),
    applyDue(db.from('tasks').select('id, reference, title, description, billable, status, created_by, priority, due_date, assignee_id, assignee:profiles!tasks_assignee_id_fkey(full_name), case:cases(id, reference, title)')
      .eq('assignee_id', me.id).not('status', 'in', '(concluida,cancelada)'), due)
      .order('due_date', { ascending: true, nullsFirst: false }).order('created_at', { ascending: false }).limit(SHOW),
    db.from('time_entries').select('minutes, billable, amount').eq('member_id', me.id).not('ended_at', 'is', null).gte('started_at', monthStart),
    // Todas as horas por faturar (em blocos de 1000)
    CAN.billing(me.role)
      ? fetchAll((a, b) => db.from('time_entries').select('id, amount').eq('status', 'por_faturar').eq('billable', true).not('ended_at', 'is', null).order('id').range(a, b)).then(data => ({ data }))
      : Promise.resolve({ data: null }),
    ...keys.map(k => applyDue(mine(), k)),
  ])
  const count = Object.fromEntries(keys.map((k, i) => [k, counts[i]?.count ?? 0])) as Record<DueFilter, number>

  const openLeads = leads.data ?? []
  const pipeline = openLeads.reduce((s, l) => s + Number(l.estimated_value ?? 0), 0)
  const tasks = (myTasks.data ?? []) as unknown as TaskRow[]
  const billMin = (myTime.data ?? []).filter(e => e.billable).reduce((s, e) => s + (e.minutes ?? 0), 0)
  const billAmount = (myTime.data ?? []).reduce((s, e) => s + Number(e.amount ?? 0), 0)
  const unbilledAmount = (unbilled.data ?? []).reduce((s: number, e: any) => s + Number(e.amount ?? 0), 0)

  const first = me.fullName.split(' ')[0]
  const hour = Number(new Intl.DateTimeFormat('pt-PT', { hour: 'numeric', hour12: false, timeZone: 'Europe/Lisbon' }).format(new Date()))
  const greeting = hour < 12 ? 'Bom dia' : hour < 20 ? 'Boa tarde' : 'Boa noite'

  return (
    <>
      <PageHead eyebrow="Painel" title={<>{greeting}, <em>{first}.</em></>} />
      <TaskNotice {...notice} />
      <section className="grid" aria-label="Indicadores">
        <Stat label="Leads em aberto" value={openLeads.length} hint={`${eur(pipeline)} em pipeline`} href="/backoffice/leads" />
        <Stat label="Casos ativos" value={cases.count ?? 0} hint="Dos casos a que tem acesso" href="/backoffice/casos" />
        <Stat label="As minhas tarefas" value={count.todas} hint={`${count.semana} com prazo nos próximos 7 dias${count.atraso ? ` · ${count.atraso} em atraso` : ''}`} href="/backoffice/tarefas" />
        {CAN.billing(me.role)
          ? <Stat label="Por faturar (escritório)" value={eur(unbilledAmount)} hint={`As minhas horas este mês: ${fmtMinutes(billMin)}`} href="/backoffice/faturacao" />
          : <Stat label="Horas faturáveis (mês)" value={fmtMinutes(billMin)} hint={eur(billAmount)} href="/backoffice/tempo?periodo=mes" />}
      </section>

      <div className="section-head">
        <h2 className="section-title">As minhas próximas tarefas</h2>
        <nav className="tabs" aria-label="Prazo">
          {keys.map(k => (
            <Link key={k} href={k === 'todas' ? '/backoffice' : `/backoffice?prazo=${k}`} scroll={false} aria-current={due === k ? 'page' : undefined}>
              {DUE_FILTERS[k]} <span className="tabs__count">{count[k]}</span>
            </Link>
          ))}
        </nav>
      </div>
      {tasks.length ? <>
          <div className="card"><TaskTable tasks={tasks} meId={me.id} meRole={me.role} back={due === 'todas' ? '/backoffice' : `/backoffice?prazo=${due}`} /></div>
          {count[due] > tasks.length && (
            <p className="small" style={{ marginTop: '.75rem' }}>
              <Link className="link" href={`/backoffice/tarefas?vista=minhas&estado=abertas${due === 'todas' ? '' : `&prazo=${due}`}`}>Ver as {count[due]} tarefas →</Link>
            </p>
          )}
        </>
        : <div className="empty"><h2>{due === 'todas' ? 'Tudo em dia' : 'Nada por aqui'}</h2>
            <p>{due === 'todas' ? 'Não tem tarefas pendentes.' : `Não tem tarefas com prazo ${DUE_FILTERS[due].toLowerCase()}.`}</p></div>}
    </>
  )
}
