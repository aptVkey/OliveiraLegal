import type { Metadata } from 'next'
import Link from 'next/link'
import { requireMember } from '@/lib/auth'
import { createClient } from '@/lib/supabase/server'
import { getMembers, getOpenCasesLite } from '@/lib/queries'
import { Empty, PageHead } from '@/components/ui'
import { TaskForm } from './task-form'
import { TaskNotice } from './task-notice'
import { TaskTable, type TaskRow, type TaskTotal } from './task-table'
import { CAN } from '@/lib/roles'
import { Pagination } from '@/components/pagination'
import { fetchAll, pageInfo, paging } from '@/lib/paging'
import { DUE_FILTERS, applyDue, dueFilter, type DueFilter } from '@/lib/task-due'

export const metadata: Metadata = { title: 'Tarefas' }

const VIEWS = { minhas: 'As minhas', equipa: 'Toda a equipa' } as const
const STATES = { abertas: 'Em aberto', concluidas: 'Fechadas' } as const

export default async function Tarefas({ searchParams }: { searchParams: Promise<{ vista?: string; estado?: string; editada?: string; apagada?: string; pagina?: string; por?: string; prazo?: string }> }) {
  const me = await requireMember()
  const sp = await searchParams
  const { vista = 'minhas', estado = 'abertas', editada, apagada } = sp
  const pg = paging(sp)
  const due = dueFilter(sp.prazo)
  const db = await createClient()
  const query = (from: number, to: number) => {
    let q = db.from('tasks')
      .select('id, reference, title, description, billable, status, created_by, priority, due_date, assignee_id, assignee:profiles!tasks_assignee_id_fkey(full_name), case:cases(id, reference, title)', { count: 'exact' })
      .order('due_date', { ascending: true, nullsFirst: false })
      .order('created_at', { ascending: false })
      .order('id')
    if (vista === 'minhas') q = q.eq('assignee_id', me.id)
    q = estado === 'concluidas' ? q.in('status', ['concluida', 'cancelada']) : q.not('status', 'in', '(concluida,cancelada)')
    return applyDue(q, due).range(from, to)
  }
  // Contagens de cada filtro de prazo (na vista e estado atuais)
  const dueKeys = Object.keys(DUE_FILTERS) as DueFilter[]
  const dueCountsQ = Promise.all(dueKeys.map(k => {
    let q = db.from('tasks').select('id', { count: 'exact', head: true })
    if (vista === 'minhas') q = q.eq('assignee_id', me.id)
    q = estado === 'concluidas' ? q.in('status', ['concluida', 'cancelada']) : q.not('status', 'in', '(concluida,cancelada)')
    return applyDue(q, k)
  }))
  // Uma página de cada vez; se a página pedida já não existir (ex.: depois de concluir tarefas), mostra a última
  let first = await query(pg.from, pg.to)
  // Página para lá do fim: o Supabase responde com erro e sem total, por isso pede só o total
  const total = first.error || first.count == null ? ((await query(0, 0)).count ?? 0) : first.count
  const info = pageInfo(pg, total)
  if (info.page !== pg.page || first.error) first = await query((info.page - 1) * pg.size, info.page * pg.size - 1)
  const tasksQ = Promise.resolve(first)
  const [{ data: tasks }, members, cases, { data: tt }, { data: running }] = await Promise.all([
    tasksQ, getMembers(), getOpenCasesLite(),
    (async () => {
      const ids = ((await tasksQ).data ?? []).map(t => t.id)
      const out: any[] = []
      for (let i = 0; i < ids.length; i += 100) {
        const c = ids.slice(i, i + 100)
        out.push(...await fetchAll((a, b) => db.from('task_totals').select('*').in('task_id', c).order('task_id').range(a, b)))
      }
      return { data: out }
    })(),
    db.from('time_entries').select('task_id').eq('member_id', me.id).is('ended_at', null).maybeSingle(),
  ])
  const totals: Record<string, TaskTotal> = Object.fromEntries((tt ?? []).map(t => [t.task_id, { minutes: t.minutes, amount: Number(t.amount), cost: Number(t.cost) }]))
  const dueRes = await dueCountsQ
  const dueCounts = Object.fromEntries(dueKeys.map((k, i) => [k, dueRes[i]?.count ?? 0])) as Record<DueFilter, number>
  const link = (v: string, e: string, d: DueFilter = due) =>
    `/backoffice/tarefas?vista=${v}&estado=${e}${d !== 'todas' ? `&prazo=${d}` : ''}${pg.size !== 25 ? `&por=${pg.size}` : ''}`
  return (
    <>
      <PageHead eyebrow="Escritório" title="Tarefas" desc={`${info.total} ${estado === 'concluidas' ? 'concluídas ou canceladas' : 'em aberto'}${due !== 'todas' ? ` · prazo: ${DUE_FILTERS[due].toLowerCase()}` : ''}`} />
      <TaskNotice editada={editada} apagada={apagada} />
      <div className="card" style={{ marginBottom: '1.25rem' }}>
        <TaskForm members={members} cases={cases} meId={me.id} />
      </div>
      <div className="toolbar">
        <nav className="tabs" aria-label="Vista">
          {Object.entries(VIEWS).map(([k, v]) => <Link key={k} href={link(k, estado)} aria-current={vista === k ? 'page' : undefined}>{v}</Link>)}
        </nav>
        <nav className="tabs" aria-label="Estado">
          {Object.entries(STATES).map(([k, v]) => <Link key={k} href={link(vista, k)} aria-current={estado === k ? 'page' : undefined}>{v}</Link>)}
        </nav>
        <nav className="tabs" aria-label="Prazo">
          {dueKeys.map(k => (
            <Link key={k} href={link(vista, estado, k)} scroll={false} aria-current={due === k ? 'page' : undefined}>
              {DUE_FILTERS[k]} <span className="tabs__count">{dueCounts[k]}</span>
            </Link>
          ))}
        </nav>
      </div>
      {!tasks?.length ? <Empty title="Nada por aqui">{due !== 'todas' ? `Sem tarefas com prazo ${DUE_FILTERS[due].toLowerCase()}.` : estado === 'abertas' ? 'Sem tarefas pendentes.' : 'Ainda sem tarefas concluídas ou canceladas.'}</Empty>
        : <div className="card"><TaskTable tasks={tasks as unknown as TaskRow[]} totals={totals} showCost={CAN.billing(me.role)} meId={me.id} meRole={me.role} runningTaskId={running?.task_id} back={`${link(vista, estado)}${info.page > 1 ? `&pagina=${info.page}` : ''}`} /></div>}
      <Pagination info={info} path="/backoffice/tarefas" label="tarefas" params={{ vista, estado, prazo: due !== 'todas' ? due : undefined }} />
    </>
  )
}
