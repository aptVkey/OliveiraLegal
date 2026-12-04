'use client'

import { useActionState, useEffect, useState } from 'react'
import { PRIORITY } from '@/lib/labels'
import type { FormState } from '@/lib/forms'
import { Modal } from '@/components/modal'
import { SubmitButton } from '@/components/submit-button'
import { Options } from '@/components/ui'
import { createTask } from './actions'
import { DueField } from './due-field'

// Botão "Nova tarefa" que abre o formulário num modal (usado na ficha do caso)
export function NewTaskButton({ members, caseId, caseLabel, meId }: {
  members: { id: string; full_name: string }[]
  caseId: string
  caseLabel: string
  meId: string
}) {
  const [open, setOpen] = useState(false)
  return (
    <>
      <button type="button" className="btn btn--sm" onClick={() => setOpen(true)}>Nova tarefa</button>
      <Modal open={open} onClose={() => setOpen(false)} title="Nova tarefa">
        <NewTaskForm members={members} caseId={caseId} caseLabel={caseLabel} meId={meId} onDone={() => setOpen(false)} />
      </Modal>
    </>
  )
}

function NewTaskForm({ members, caseId, caseLabel, meId, onDone }: {
  members: { id: string; full_name: string }[]; caseId: string; caseLabel: string; meId: string; onDone: () => void
}) {
  const [state, action] = useActionState(createTask, {} as FormState)
  const [caseRef, ...rest] = caseLabel.split(' · ')
  const caseTitle = rest.join(' · ')
  useEffect(() => { if (state.ok) onDone() }, [state, onDone])
  return (
    <form action={action} className="task-modal">
      <input type="hidden" name="case_id" value={caseId} />
      <p className="task-modal__case" title={caseLabel}><span className="ref">{caseRef}</span><span>{caseTitle}</span></p>
      <div className="field task-modal__title"><label htmlFor="nt-title">Tarefa *</label>
        <input id="nt-title" name="title" required autoFocus placeholder="O que é preciso fazer?" /></div>
      <div className="task-modal__row">
        <div className="field"><label htmlFor="nt-assignee">Responsável</label>
          <select id="nt-assignee" name="assignee_id" defaultValue={meId}>
            {members.map(m => <option key={m.id} value={m.id}>{m.full_name || '—'}</option>)}
          </select></div>
        <div className="field"><label htmlFor="nt-priority">Prioridade</label>
          <select id="nt-priority" name="priority" defaultValue="media"><Options map={PRIORITY} /></select></div>
      </div>
      <DueField id="nt-due" withDue />
      <div className="field"><label htmlFor="nt-desc">Descrição / notas <span style={{ textTransform: 'none', letterSpacing: 0 }}>(opcional)</span></label>
        <textarea id="nt-desc" name="description" placeholder="Detalhes, documentos necessários, contactos…" /></div>
      <label className="task-modal__bill">
        <input type="checkbox" name="billable" defaultChecked />
        <span><strong>Faturável</strong><span>O tempo registado nesta tarefa entra na nota de honorários.</span></span>
      </label>
      {state.error && <p className="alert alert--error" role="alert">{state.error}</p>}
      <div className="task-modal__actions">
        <button type="button" className="btn btn--ghost" onClick={onDone}>Cancelar</button>
        <SubmitButton pendingText="A criar…">Criar tarefa</SubmitButton>
      </div>
    </form>
  )
}
