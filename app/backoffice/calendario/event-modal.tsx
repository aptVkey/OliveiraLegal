'use client'

import { useActionState, useEffect, useState } from 'react'
import { useRouter } from 'next/navigation'
import type { FormState } from '@/lib/forms'
import { Modal } from '@/components/modal'
import { SubmitButton } from '@/components/submit-button'
import { SearchSelect } from '@/components/search-select'
import { deleteEvent, saveEvent } from './actions'

export type EventDraft = {
  id?: string
  kind: 'bloqueio' | 'marcacao'
  ownerId: string
  title: string
  day: string; until: string
  start: string; end: string
  allDay: boolean
  location: string; notes: string
  clientId: string; clientLabel: string
}

// Janela para criar ou alterar um bloqueio / marcação (aberta a partir do calendário)
export function EventModal({ draft, members, canChooseOwner, agendaOwnerId, closeHref }: {
  draft: EventDraft
  members: { id: string; name: string }[]
  canChooseOwner: boolean
  agendaOwnerId: string | null
  closeHref: string
}) {
  const router = useRouter()
  const [open, setOpen] = useState(true)
  const close = () => { setOpen(false); router.replace(closeHref, { scroll: false }) }
  return (
    <Modal open={open} onClose={close} title={draft.id ? 'Editar evento' : 'Novo evento'}>
      <EventForm draft={draft} members={members} canChooseOwner={canChooseOwner} agendaOwnerId={agendaOwnerId} onDone={close} />
    </Modal>
  )
}

function EventForm({ draft, members, canChooseOwner, agendaOwnerId, onDone }: {
  draft: EventDraft; members: { id: string; name: string }[]; canChooseOwner: boolean; agendaOwnerId: string | null; onDone: () => void
}) {
  const [state, action] = useActionState(saveEvent, {} as FormState)
  const [delState, delAction] = useActionState(deleteEvent, {} as FormState)
  const [kind, setKind] = useState(draft.kind)
  const [allDay, setAllDay] = useState(draft.allDay)
  const [owner, setOwner] = useState(draft.ownerId)
  useEffect(() => { if (state.ok || delState.ok) onDone() }, [state, delState, onDone])

  return (
    <>
      <form action={action} className="ev-form">
        {draft.id && <input type="hidden" name="id" value={draft.id} />}
        <div className="ev-form__kind" role="radiogroup" aria-label="Tipo">
          {(['bloqueio', 'marcacao'] as const).map(k => (
            <label key={k} className={kind === k ? 'is-on' : ''}>
              <input type="radio" name="kind" value={k} checked={kind === k} onChange={() => setKind(k)} />
              {k === 'bloqueio' ? 'Bloqueio' : 'Marcação'}
            </label>
          ))}
        </div>

        <div className="field"><label htmlFor="ev-title">Título</label>
          <input id="ev-title" name="title" maxLength={160} defaultValue={draft.title}
            placeholder={kind === 'bloqueio' ? 'Indisponível, tribunal, férias…' : 'Reunião com cliente, diligência…'} /></div>

        {canChooseOwner && (
          <div className="field"><label htmlFor="ev-owner">Calendário de</label>
            <select id="ev-owner" name="owner_id" value={owner} onChange={e => setOwner(e.target.value)}>
              {members.map(m => <option key={m.id} value={m.id}>{m.name}{m.id === agendaOwnerId ? ' (agenda do site)' : ''}</option>)}
            </select></div>
        )}

        <label className="check"><input type="checkbox" name="all_day" checked={allDay} onChange={e => setAllDay(e.target.checked)} /> Dia inteiro</label>

        <div className="ev-form__row">
          <div className="field"><label htmlFor="ev-day">{allDay ? 'De' : 'Dia'}</label>
            <input id="ev-day" name="day" type="date" required defaultValue={draft.day} /></div>
          {allDay ? (
            <div className="field"><label htmlFor="ev-until">Até</label>
              <input id="ev-until" name="until" type="date" defaultValue={draft.until} /></div>
          ) : (
            <>
              <div className="field"><label htmlFor="ev-start">Das</label>
                <input id="ev-start" name="start" type="time" required defaultValue={draft.start} step={300} /></div>
              <div className="field"><label htmlFor="ev-end">Às</label>
                <input id="ev-end" name="end" type="time" required defaultValue={draft.end} step={300} /></div>
            </>
          )}
        </div>

        {kind === 'marcacao' && (
          <div className="field"><label htmlFor="ev-client">Cliente <span className="opt">(opcional)</span></label>
            <SearchSelect id="ev-client" name="client_id" source="clientes" defaultValue={draft.clientId} defaultLabel={draft.clientLabel} emptyLabel="Sem cliente" placeholder="Pesquisar cliente…" /></div>
        )}
        <div className="field"><label htmlFor="ev-location">Local <span className="opt">(opcional)</span></label>
          <input id="ev-location" name="location" maxLength={300} defaultValue={draft.location} placeholder="Escritório, tribunal, videochamada…" /></div>
        <div className="field"><label htmlFor="ev-notes">Notas internas <span className="opt">(não vão para o Google)</span></label>
          <textarea id="ev-notes" name="notes" maxLength={2000} defaultValue={draft.notes} /></div>

        <p className="small muted ev-form__hint">
          {owner === agendaOwnerId
            ? 'Este horário deixa de aparecer como disponível na marcação de consultas do site.'
            : 'Não altera as vagas da marcação de consultas do site (só a agenda do site conta).'}
        </p>
        {state.error && <p className="alert alert--error" role="alert">{state.error}</p>}
        <div className="ev-form__actions">
          <button type="button" className="btn btn--ghost" onClick={onDone}>Cancelar</button>
          <SubmitButton pendingText="A guardar…">{draft.id ? 'Guardar' : kind === 'bloqueio' ? 'Bloquear' : 'Criar marcação'}</SubmitButton>
        </div>
      </form>
      {draft.id && (
        <form action={delAction} className="ev-form__delete">
          <input type="hidden" name="id" value={draft.id} />
          {delState.error && <p className="alert alert--error" role="alert">{delState.error}</p>}
          <SubmitButton className="btn btn--sm btn--danger" pendingText="A apagar…" confirm="Apagar este evento? Sai também do Google Calendar.">Apagar evento</SubmitButton>
        </form>
      )}
    </>
  )
}
