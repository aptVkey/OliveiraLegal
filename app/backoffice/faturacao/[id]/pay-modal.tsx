'use client'

import { useActionState, useEffect, useState } from 'react'
import type { FormState } from '@/lib/forms'
import { eur } from '@/lib/format'
import { Modal } from '@/components/modal'
import { SubmitButton } from '@/components/submit-button'
import { markFeeNotePaid } from '../actions'

const METHOD: Record<string, string> = { transferencia: 'Transferência bancária', numerario: 'Numerário', mbway: 'MB WAY', outro: 'Outro' }

// Botão "Marcar como paga" que abre o registo do pagamento num modal
export function MarkPaidButton({ noteId, number, total, today }: { noteId: string; number: string; total: number; today: string }) {
  const [open, setOpen] = useState(false)
  return (
    <>
      <button type="button" className="btn btn--sm" onClick={() => setOpen(true)}>Marcar como paga</button>
      <Modal open={open} onClose={() => setOpen(false)} title="Registar pagamento">
        <PayForm noteId={noteId} number={number} total={total} today={today} onDone={() => setOpen(false)} />
      </Modal>
    </>
  )
}

function PayForm({ noteId, number, total, today, onDone }: { noteId: string; number: string; total: number; today: string; onDone: () => void }) {
  const [state, action] = useActionState(markFeeNotePaid, {} as FormState)
  useEffect(() => { if (state.ok) onDone() }, [state, onDone])
  return (
    <form action={action} className="task-modal">
      <input type="hidden" name="id" value={noteId} />
      <p className="task-modal__case"><span className="ref">{number}</span><span>Total {eur(total)}</span></p>
      <p className="small muted" style={{ margin: 0 }}>Para pagamentos recebidos por transferência ou outro meio. Os pagamentos online pelo Stripe ficam registados sozinhos.</p>
      <div className="field"><label htmlFor="pay-method">Meio de pagamento</label>
        <select id="pay-method" name="method" defaultValue="transferencia" required autoFocus>
          {Object.entries(METHOD).map(([k, v]) => <option key={k} value={k}>{v}</option>)}
        </select></div>
      <div className="task-modal__row">
        <div className="field"><label htmlFor="pay-date">Data do pagamento</label>
          <input id="pay-date" name="date" type="date" required defaultValue={today} max={today} /></div>
        <div className="field"><label htmlFor="pay-amount">Valor recebido (€)</label>
          <input id="pay-amount" name="amount" inputMode="decimal" required defaultValue={total.toFixed(2).replace('.', ',')} /></div>
      </div>
      {state.error && <p className="alert alert--error" role="alert">{state.error}</p>}
      <div className="task-modal__actions">
        <button type="button" className="btn btn--ghost" onClick={onDone}>Cancelar</button>
        <SubmitButton pendingText="A registar…">Marcar como paga</SubmitButton>
      </div>
    </form>
  )
}
