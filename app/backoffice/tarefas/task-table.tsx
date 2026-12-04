import Link from 'next/link'
import { PRIORITY, label } from '@/lib/labels'
import { eur, fmtDate, fmtMinutes, isOverdue } from '@/lib/format'
import { ActionForm } from '@/components/action-form'
import { SubmitButton } from '@/components/submit-button'
import { Badge } from '@/components/ui'
import { MemberAvatar } from '@/components/avatars'
import { CheckIcon, EditIcon, TrashIcon } from '@/components/row-icons'
import { startTaskTimer } from '../tempo/actions'
import { deleteTask, setTaskStatus } from './actions'
import { StatusSelect } from './status-select'
import { NoteTip } from './note-tip'

export type TaskRow = {
  id: string; reference?: string | null; title: string; description?: string | null; billable?: boolean; status: string; priority: string; due_date: string | null
  assignee_id?: string | null; created_by?: string | null
  assignee?: { full_name: string } | null; case?: { id: string; reference: string; title: string } | null
}
export type TaskTotal = { minutes: number; amount: number; cost: number }

export function TaskTable({ tasks, showCase = true, totals, meId, meRole, showCost = false, runningTaskId, back = '/backoffice/tarefas' }: {
  tasks: TaskRow[]; showCase?: boolean
  totals?: Record<string, TaskTotal>; meId?: string; meRole?: string; showCost?: boolean; runningTaskId?: string | null
  /** Para onde voltar depois de editar ou apagar */
  back?: string
}) {
  return (
    <div className="table-wrap">
      <table className="table">
        <thead><tr>
          <th>Ref.</th><th data-primary>Tarefa</th>{showCase && <th>Caso</th>}<th>Responsável</th><th>Prazo</th><th>Prioridade</th><th>Estado</th><th>Notas</th>
          {totals && <th className="num">Tempo</th>}{totals && <th className="num">Valor</th>}{totals && showCost && <th className="num">Custo</th>}
          <th className="num"><span className="sr-only">Ações</span></th>
        </tr></thead>
        <tbody>
          {tasks.map(t => {
            const done = t.status === 'concluida' || t.status === 'cancelada'
            const late = !done && isOverdue(t.due_date)
            const tt = totals?.[t.id]
            const mine = !!meId && t.assignee_id === meId
            const canDelete = meRole === 'socio' || (!!meId && t.created_by === meId)
            const editHref = `/backoffice/tarefas/${t.id}/editar?voltar=${encodeURIComponent(back)}`
            return (
              <tr key={t.id} className={done ? 'is-done' : undefined}>
                <td className="ref nowrap">{t.reference ?? '—'}</td>
                <td>
                  <Link className="row-link task-title" href={`/backoffice/tarefas/${t.id}?voltar=${encodeURIComponent(back)}`}>{t.title}</Link>
                  {runningTaskId === t.id && <> <Badge tone="ok"><span className="dot-live" />A contar</Badge></>}
                </td>
                {showCase && <td className="small">{t.case ? <Link className="row-link" data-aside href={`/backoffice/casos/${t.case.id}`}>{t.case.title}</Link> : <span className="muted">Interna</span>}</td>}
                <td className="small"><MemberAvatar name={t.assignee?.full_name} /></td>
                <td className="small nowrap">{!t.due_date ? <span className="muted">Sem prazo</span> : late ? <Badge tone="danger">{fmtDate(t.due_date)}</Badge> : fmtDate(t.due_date)}</td>
                <td><Badge tone={t.priority === 'alta' ? 'warn' : t.priority === 'baixa' ? 'off' : undefined}>{label(PRIORITY, t.priority)}</Badge></td>
                <td><StatusSelect id={t.id} status={t.status} title={t.title} /></td>
                <td>{t.description?.trim() ? <NoteTip note={t.description.trim()} title={t.title} /> : <span className="muted small">—</span>}</td>
                {totals && <td className="num small nowrap">{tt ? fmtMinutes(tt.minutes) : '—'}</td>}
                {totals && <td className="num small nowrap">{t.billable === false ? <Badge tone="off">Não faturável</Badge> : tt ? eur(tt.amount) : '—'}</td>}
                {totals && showCost && <td className="num small nowrap">{tt ? eur(tt.cost) : '—'}</td>}
                <td className="num cell-actions">
                  <div className="row-actions">
                    {mine && !done && runningTaskId !== t.id && (
                      <ActionForm action={startTaskTimer}>
                        <input type="hidden" name="task_id" value={t.id} />
                        <SubmitButton className="icon-btn" pendingText="…"><span aria-hidden="true">▶</span><span className="sr-only">Contar tempo em {t.title}</span></SubmitButton>
                      </ActionForm>
                    )}
                    <form action={setTaskStatus}>
                      <input type="hidden" name="id" value={t.id} />
                      <input type="hidden" name="status" value={t.status === 'concluida' ? 'por_fazer' : 'concluida'} />
                      <button className={`icon-btn${t.status === 'concluida' ? ' is-on' : ''}`} type="submit" title={t.status === 'concluida' ? 'Reabrir tarefa' : 'Marcar como realizada'}
                        aria-label={t.status === 'concluida' ? `Reabrir ${t.title}` : `Marcar ${t.title} como realizada`}><CheckIcon /></button>
                    </form>
                    <Link className="icon-btn" href={editHref} title="Editar tarefa" aria-label={`Editar ${t.title}`}><EditIcon /></Link>
                    {/* Uma tarefa concluída não pode ser apagada (reabra-a primeiro) */}
                    {canDelete && t.status !== 'concluida' && (
                      <ActionForm action={deleteTask}>
                        <input type="hidden" name="id" value={t.id} />
                        <input type="hidden" name="voltar" value={back} />
                        <SubmitButton className="icon-btn icon-btn--danger" pendingText="…"
                          confirm={`Apagar a tarefa ${t.reference ?? ''} "${t.title}"? O tempo registado fica no caso. Esta ação não pode ser desfeita.`}><TrashIcon /><span className="sr-only">Apagar {t.title}</span></SubmitButton>
                      </ActionForm>
                    )}
                  </div>
                </td>
              </tr>
            )
          })}
        </tbody>
      </table>
    </div>
  )
}
