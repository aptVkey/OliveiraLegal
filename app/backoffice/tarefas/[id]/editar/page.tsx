import type { Metadata } from 'next'
import { notFound } from 'next/navigation'
import { requireMember } from '@/lib/auth'
import { createClient } from '@/lib/supabase/server'
import { getMembers, getOpenCasesLite } from '@/lib/queries'
import { PRIORITY, TASK_STATUS } from '@/lib/labels'
import { ActionForm } from '@/components/action-form'
import { SubmitButton } from '@/components/submit-button'
import { BackLink, Options, PageHead } from '@/components/ui'
import { deleteTask, updateTask } from '../../actions'
import { DueField } from '../../due-field'
import { SearchSelect } from '@/components/search-select'

export const metadata: Metadata = { title: 'Editar tarefa' }

export default async function EditarTarefa({ params, searchParams }: {
  params: Promise<{ id: string }>; searchParams: Promise<{ voltar?: string }>
}) {
  const me = await requireMember()
  const { id } = await params
  const { voltar } = await searchParams
  const back = voltar && /^\/backoffice(\/|$|\?)/.test(voltar) ? voltar : '/backoffice/tarefas'
  const db = await createClient()
  const [{ data: t }, members, openCases] = await Promise.all([
    db.from('tasks').select('*, case:cases(id, reference, title)').eq('id', id).maybeSingle(),
    getMembers(), getOpenCasesLite(),
  ])
  if (!t) notFound()
  const kase = t.case as { id: string; reference: string; title: string } | null
  // O caso atual aparece sempre, mesmo que já esteja fechado
  const cases = kase && !openCases.some(c => c.id === kase.id) ? [kase, ...openCases] : openCases
  const canDelete = me.role === 'socio' || t.created_by === me.id

  return (
    <>
      <BackLink href={back}>Voltar</BackLink>
      <PageHead eyebrow={`Tarefa ${t.reference}`} title={<>Editar <em>{t.title}</em></>} />
      <div className="card">
        <ActionForm action={updateTask} className="form">
          <input type="hidden" name="id" value={t.id} />
          <input type="hidden" name="voltar" value={back} />
          <div className="field full"><label htmlFor="title">Tarefa *</label><input id="title" name="title" required defaultValue={t.title} /></div>
          <div className="field"><label htmlFor="case_id">Caso</label>
            <SearchSelect id="case_id" name="case_id" defaultValue={t.case_id ?? ''} emptyLabel="Interna (sem caso)" placeholder="Pesquisar caso (ref., título, cliente)…"
              options={cases.map(c => ({ value: c.id, label: `${c.reference} · ${c.title}`, hint: (c as { client?: string | null }).client ?? undefined }))} /></div>
          <div className="field"><label htmlFor="seq">Nº da tarefa</label>
            <div className="input-prefix">
              <span aria-hidden="true">{kase?.reference ?? 'INT'}-</span>
              <input id="seq" name="seq" inputMode="numeric" pattern="[0-9]{1,4}" maxLength={4} required
                defaultValue={String(t.seq).padStart(4, '0')} aria-describedby="seq_hint" />
            </div>
            <span id="seq_hint" className="small muted">Ref. = Ref. do caso - 4 dígitos. Se mudar de caso e não mexer no nº, recebe o próximo livre.</span></div>
          <div className="field"><label htmlFor="assignee_id">Responsável</label>
            <select id="assignee_id" name="assignee_id" defaultValue={t.assignee_id ?? ''}>
              {members.map(m => <option key={m.id} value={m.id}>{m.full_name || '—'}</option>)}
            </select></div>
          <DueField id="due_date" defaultValue={t.due_date ?? null} />
          <div className="field"><label htmlFor="priority">Prioridade</label>
            <select id="priority" name="priority" defaultValue={t.priority}><Options map={PRIORITY} /></select></div>
          <div className="field"><label htmlFor="status">Estado</label>
            <select id="status" name="status" defaultValue={t.status}><Options map={TASK_STATUS} /></select></div>
          <div className="field full">
            <label className="check"><input type="checkbox" name="billable" defaultChecked={t.billable !== false} /> Faturável</label>
            <span className="small muted">Sem esta opção, o tempo registado nesta tarefa não conta para faturar (o tempo ainda por faturar desta tarefa acompanha a alteração).</span>
          </div>
          <div className="field full"><label htmlFor="description">Descrição</label><textarea id="description" name="description" defaultValue={t.description ?? ''} /></div>
          <div className="form__actions"><SubmitButton>Guardar alterações</SubmitButton></div>
        </ActionForm>
      </div>

      {canDelete && (
        <div className="card danger-zone" style={{ marginTop: '1.25rem' }}>
          <h2>Apagar tarefa</h2>
          <p className="small muted">O tempo já registado nesta tarefa continua no caso, mas deixa de estar ligado à tarefa.</p>
          <ActionForm action={deleteTask}>
            <input type="hidden" name="id" value={t.id} />
            <input type="hidden" name="voltar" value={back} />
            <SubmitButton className="btn btn--danger btn--sm" pendingText="A apagar…"
              confirm={`Apagar a tarefa ${t.reference} "${t.title}"? Esta ação não pode ser desfeita.`}>Apagar tarefa</SubmitButton>
          </ActionForm>
        </div>
      )}
    </>
  )
}
