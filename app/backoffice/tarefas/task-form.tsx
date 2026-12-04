import { PRIORITY } from '@/lib/labels'
import { ActionForm } from '@/components/action-form'
import { SubmitButton } from '@/components/submit-button'
import { Options } from '@/components/ui'
import { createTask } from './actions'
import { DueField } from './due-field'
import { SearchSelect } from '@/components/search-select'

export function TaskForm({ members, chooseCase = false, caseId, meId }: {
  members: { id: string; full_name: string }[]
  /** Mostra o campo Caso (com pesquisa; a lista é pedida só quando se abre) */
  chooseCase?: boolean
  caseId?: string
  meId: string
}) {
  return (
    <ActionForm action={createTask} className="inline-form task-quick" resetOnSuccess>
      {caseId && <input type="hidden" name="case_id" value={caseId} />}
      <div className="field field--grow"><label htmlFor="t-title">Nova tarefa</label><input id="t-title" name="title" required placeholder="O que é preciso fazer?" /></div>
      {!caseId && chooseCase && (
        <div className="field"><label htmlFor="t-case">Caso</label>
          <SearchSelect id="t-case" name="case_id" source="casos" emptyLabel="Interna" placeholder="Pesquisar caso (ref., título, cliente)…" /></div>
      )}
      <div className="field"><label htmlFor="t-assignee">Responsável</label>
        <select id="t-assignee" name="assignee_id" defaultValue={meId}>
          {members.map(m => <option key={m.id} value={m.id}>{m.full_name || '—'}</option>)}
        </select></div>
      <DueField id="t-due" withDue />
      <div className="field task-quick__prio"><label htmlFor="t-priority">Prioridade</label>
        <select id="t-priority" name="priority" defaultValue="media"><Options map={PRIORITY} /></select></div>
      <label className="check" style={{ height: '3rem' }} title="O tempo registado nesta tarefa conta para faturar"><input type="checkbox" name="billable" defaultChecked /> Faturável</label>
      <SubmitButton className="btn" pendingText="A criar…">Adicionar</SubmitButton>
    </ActionForm>
  )
}
