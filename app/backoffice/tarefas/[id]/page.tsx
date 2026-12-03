import type { Metadata } from 'next'
import Link from 'next/link'
import { notFound } from 'next/navigation'
import { requireMember } from '@/lib/auth'
import { CAN } from '@/lib/roles'
import { createClient } from '@/lib/supabase/server'
import { ENTRY_STATUS, PRIORITY, label } from '@/lib/labels'
import { eur, fmtDate, fmtDateTime, fmtMinutes, isOverdue } from '@/lib/format'
import { fetchAll } from '@/lib/paging'
import { ActionForm } from '@/components/action-form'
import { SubmitButton } from '@/components/submit-button'
import { Badge, BackLink, PageHead } from '@/components/ui'
import { MemberAvatar } from '@/components/avatars'
import { CheckIcon, EditIcon } from '@/components/row-icons'
import { startTaskTimer } from '../../tempo/actions'
import { setTaskStatus } from '../actions'
import { StatusSelect } from '../status-select'
import { TaskNotice } from '../task-notice'
import { DocumentsCard } from '../../documentos/documents-card'

export const metadata: Metadata = { title: 'Tarefa' }

type Entry = {
  id: string; started_at: string; minutes: number | null; billable: boolean; amount: number; cost_amount: number
  status: string; description: string | null; member: { full_name: string } | null
}

export default async function Tarefa({ params, searchParams }: {
  params: Promise<{ id: string }>; searchParams: Promise<{ voltar?: string; editada?: string; apagada?: string }>
}) {
  const me = await requireMember()
  const { id } = await params
  const { voltar, editada } = await searchParams
  const back = voltar && /^\/backoffice(\/|$|\?)/.test(voltar) ? voltar : '/backoffice/tarefas'
  const db = await createClient()
  const [{ data: t }, entries, { data: running }] = await Promise.all([
    db.from('tasks')
      .select('*, case:cases(id, reference, title, client:clients(id, name, number)), assignee:profiles!tasks_assignee_id_fkey(full_name), creator:profiles!tasks_created_by_fkey(full_name)')
      .eq('id', id).maybeSingle(),
    fetchAll((a, b) => db.from('time_entries')
      .select('id, started_at, minutes, billable, amount, cost_amount, status, description, member:profiles!time_entries_member_id_fkey(full_name)')
      .eq('task_id', id).not('ended_at', 'is', null).order('started_at', { ascending: false }).order('id').range(a, b)),
    db.from('time_entries').select('task_id').eq('member_id', me.id).is('ended_at', null).maybeSingle(),
  ])
  if (!t) notFound()

  const kase = t.case as { id: string; reference: string; title: string; client: { id: string; name: string } | null } | null
  const rows = entries as unknown as Entry[]
  const manager = CAN.billing(me.role)
  const done = t.status === 'concluida'
  const closed = done || t.status === 'cancelada'
  const late = !closed && isOverdue(t.due_date)
  const mine = t.assignee_id === me.id
  const self = `/backoffice/tarefas/${t.id}?voltar=${encodeURIComponent(back)}`
  const sum = (f: (e: Entry) => boolean, k: 'minutes' | 'amount' | 'cost_amount') => rows.filter(f).reduce((s, e) => s + Number(e[k] ?? 0), 0)

  return (
    <>
      <BackLink href={back}>Voltar</BackLink>
      <PageHead
        eyebrow={`Tarefa ${t.reference}`}
        title={t.title}
        desc={kase
          ? <><Link className="link" href={`/backoffice/casos/${kase.id}`}>{kase.reference} · {kase.title}</Link>
              {kase.client && <> · <Link className="link" href={`/backoffice/clientes/${kase.client.id}`}>{kase.client.name}</Link></>}</>
          : 'Tarefa interna (sem caso)'}
        actions={
          <>
            {mine && !closed && running?.task_id !== t.id && (
              <ActionForm action={startTaskTimer}>
                <input type="hidden" name="task_id" value={t.id} />
                <SubmitButton className="btn btn--ghost btn--sm" pendingText="A iniciar…">▶ Contar tempo</SubmitButton>
              </ActionForm>
            )}
            <form action={setTaskStatus}>
              <input type="hidden" name="id" value={t.id} />
              <input type="hidden" name="status" value={done ? 'por_fazer' : 'concluida'} />
              <button className="btn btn--ghost btn--sm" type="submit"><CheckIcon /> {done ? 'Reabrir' : 'Marcar como realizada'}</button>
            </form>
            <Link className="btn btn--sm" href={`/backoffice/tarefas/${t.id}/editar?voltar=${encodeURIComponent(self)}`}><EditIcon /> Editar</Link>
          </>
        }
      />
      <TaskNotice editada={editada} />

      <div className="cols">
        <div className="stack">
          <div className="card">
            <h2>Descrição / notas</h2>
            {t.description?.trim()
              ? <p className="task-desc">{t.description}</p>
              : <p className="small muted">Sem descrição. <Link className="link" href={`/backoffice/tarefas/${t.id}/editar?voltar=${encodeURIComponent(self)}`}>Acrescentar</Link></p>}
          </div>


          <div className="card">
            <h2>Tempo registado</h2>
            <div className="totals">
              <div><p>Faturável</p><p>{fmtMinutes(sum(e => e.billable, 'minutes'))}</p></div>
              <div><p>Não faturável</p><p>{fmtMinutes(sum(e => !e.billable, 'minutes'))}</p></div>
              <div><p>Valor</p><p>{eur(sum(() => true, 'amount'))}</p></div>
              {manager && <div><p>Custo</p><p>{eur(sum(() => true, 'cost_amount'))}</p></div>}
            </div>
            {!rows.length ? <p className="small muted">Ainda sem tempo registado nesta tarefa.{mine && !closed ? ' Use ▶ Contar tempo.' : ''}</p> : (
              <div className="table-wrap">
                <table className="table">
                  <thead><tr><th>Data</th><th>Membro</th><th data-primary>Descrição</th><th className="num">Tempo</th><th className="num">Valor</th><th>Estado</th></tr></thead>
                  <tbody>{rows.map(e => (
                    <tr key={e.id}>
                      <td className="small nowrap">{fmtDate(e.started_at)}</td>
                      <td className="small"><MemberAvatar name={e.member?.full_name} /></td>
                      <td className="small">{e.description && e.description !== t.title ? e.description : <span className="muted">—</span>}{!e.billable && <> <Badge tone="off">Não faturável</Badge></>}</td>
                      <td className="num">{fmtMinutes(e.minutes)}</td>
                      <td className="num">{e.billable ? eur(e.amount) : '—'}</td>
                      <td><Badge tone={e.status === 'faturado' ? 'ok' : undefined}>{label(ENTRY_STATUS, e.status)}</Badge></td>
                    </tr>
                  ))}</tbody>
                </table>
              </div>
            )}
          </div>
        </div>

        <div className="stack">
          <DocumentsCard kind="tarefas" targetId={t.id} me={me} />

          <div className="card">
            <h2>Ficha</h2>
            <dl className="dl">
              <dt>Estado</dt><dd><StatusSelect id={t.id} status={t.status} title={t.title} /></dd>
              <dt>Prioridade</dt><dd><Badge tone={t.priority === 'alta' ? 'warn' : t.priority === 'baixa' ? 'off' : undefined}>{label(PRIORITY, t.priority)}</Badge></dd>
              <dt>Prazo</dt><dd>{!t.due_date ? <span className="muted">Sem prazo</span> : late ? <Badge tone="danger">{fmtDate(t.due_date)} · em atraso</Badge> : fmtDate(t.due_date)}</dd>
              <dt>Responsável</dt><dd>{(t.assignee as any)?.full_name ?? '—'}</dd>
              <dt>Faturável</dt><dd>{t.billable === false ? <Badge tone="off">Não faturável</Badge> : 'Sim'}</dd>
              <dt>Criada</dt><dd>{fmtDateTime(t.created_at)}{(t.creator as any)?.full_name ? ` · ${(t.creator as any).full_name}` : ''}</dd>
              {t.completed_at && <><dt>Concluída</dt><dd>{fmtDateTime(t.completed_at)}</dd></>}
              {t.datalex_id && <><dt>dataLEX</dt><dd className="small muted">Importada (id {t.datalex_id})</dd></>}
            </dl>
          </div>
        </div>
      </div>
    </>
  )
}
