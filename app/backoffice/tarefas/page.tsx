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

export const metadata: Metadata = { title: 'Tarefas' }

const VIEWS = { minhas: 'As minhas', equipa: 'Toda a equipa' } as const
const STATES = { abertas: 'Em aberto', concluidas: 'Fechadas' } as const

export default async function Tarefas({ searchParams }: { searchParams: Promise<{ vista?: string; estado?: string; editada?: string; apagada?: string }> }) {
  const me = await requireMember()
  const { vista = 'minhas', estado = 'abertas', editada, apagada } = await searchParams
  const db = await createClient()
  let query = db.from('tasks')
    .select('id, reference, title, description, status, created_by, priority, due_date, assignee_id, assignee:profiles!tasks_assignee_id_fkey(full_name), case:cases(id, reference, title)')
    .order('due_date', { ascending: true, nullsFirst: false })
    .order('created_at', { ascending: false })
  if (vista === 'minhas') query = query.eq('assignee_id', me.id)
  query = estado === 'concluidas' ? query.in('status', ['concluida', 'cancelada']) : query.not('status', 'in', '(concluida,cancelada)')
  const tasksQ = query.limit(300).then(r => r)
  const [{ data: tasks }, members, cases, { data: tt }, { data: running }] = await Promise.all([
    tasksQ, getMembers(), getOpenCasesLite(),
    (async () => {
      const ids = ((await tasksQ).data ?? []).map(t => t.id)
      return { data: ids.length ? ((await db.from('task_totals').select('*').in('task_id', ids)).data ?? []) as any[] : [] }
    })(),
    db.from('time_entries').select('task_id').eq('member_id', me.id).is('ended_at', null).maybeSingle(),
  ])
  const totals: Record<string, TaskTotal> = Object.fromEntries((tt ?? []).map(t => [t.task_id, { minutes: t.minutes, amount: Number(t.amount), cost: Number(t.cost) }]))
  const link = (v: string, e: string) => `/backoffice/tarefas?vista=${v}&estado=${e}`
  return (
    <>
      <PageHead eyebrow="Escritório" title="Tarefas" desc={`${tasks?.length ?? 0} ${estado === 'concluidas' ? 'concluídas ou canceladas' : 'em aberto'}`} />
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
      </div>
      {!tasks?.length ? <Empty title="Nada por aqui">{estado === 'abertas' ? 'Sem tarefas pendentes.' : 'Ainda sem tarefas concluídas ou canceladas.'}</Empty>
        : <div className="card"><TaskTable tasks={tasks as unknown as TaskRow[]} totals={totals} showCost={CAN.billing(me.role)} meId={me.id} meRole={me.role} runningTaskId={running?.task_id} back={link(vista, estado)} /></div>}
    </>
  )
}
