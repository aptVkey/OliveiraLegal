'use client'

import { useEffect, useMemo, useRef, useState } from 'react'
import { ActionForm } from '@/components/action-form'
import { SubmitButton } from '@/components/submit-button'
import { eur, fmtMinutes } from '@/lib/format'
import { createFeeNote } from '../actions'

export type BuilderTask = { id: string | null; reference: string | null; title: string; entries: number; minutes: number; billableMinutes: number; amount: number }
export type BuilderCase = { id: string; reference: string; title: string; tasks: BuilderTask[] }

// Chave de cada linha: a tarefa, ou "o tempo sem tarefa" do caso
const keyOf = (c: BuilderCase, t: BuilderTask) => t.id ?? `outros:${c.id}`

function CaseCheckbox({ state, onChange, label }: { state: 'all' | 'some' | 'none'; onChange: (v: boolean) => void; label: string }) {
  const ref = useRef<HTMLInputElement>(null)
  useEffect(() => { if (ref.current) ref.current.indeterminate = state === 'some' }, [state])
  return <input ref={ref} type="checkbox" checked={state === 'all'} onChange={e => onChange(e.target.checked)} aria-label={label} />
}

export function FeeNoteBuilder({ clientId, clientName, cases, onlyCase }: { clientId: string; clientName: string; cases: BuilderCase[]; onlyCase?: string }) {
  const all = useMemo(() => cases.flatMap(c => c.tasks.map(t => keyOf(c, t))), [cases])
  const [sel, setSel] = useState<Set<string>>(() => new Set(onlyCase ? cases.filter(c => c.id === onlyCase).flatMap(c => c.tasks.map(t => keyOf(c, t))) : all))
  const [open, setOpen] = useState<Set<string>>(() => new Set(cases.length <= 3 ? cases.map(c => c.id) : onlyCase ? [onlyCase] : []))

  const toggle = (keys: string[], on: boolean) => setSel(prev => {
    const next = new Set(prev)
    for (const k of keys) on ? next.add(k) : next.delete(k)
    return next
  })
  const caseState = (c: BuilderCase) => {
    const n = c.tasks.filter(t => sel.has(keyOf(c, t))).length
    return n === 0 ? 'none' : n === c.tasks.length ? 'all' : 'some'
  }
  const picked = cases.flatMap(c => c.tasks.filter(t => sel.has(keyOf(c, t))))
  const sum = { minutes: picked.reduce((s, t) => s + t.minutes, 0), amount: picked.reduce((s, t) => s + t.amount, 0) }
  const nCases = cases.filter(c => caseState(c) !== 'none').length

  return (
    <ActionForm action={createFeeNote}>
      <input type="hidden" name="client_id" value={clientId} />
      <div className="card" style={{ marginBottom: '1.25rem' }}>
        <div className="fee-head">
          <h2>2 · Casos e 3 · Tarefas</h2>
          <div className="fee-head__actions">
            <button type="button" className="link small" onClick={() => setSel(new Set(all))}>Marcar tudo</button>
            <button type="button" className="link small" onClick={() => setSel(new Set())}>Desmarcar tudo</button>
            <button type="button" className="link small" onClick={() => setOpen(open.size === cases.length ? new Set() : new Set(cases.map(c => c.id)))}>{open.size === cases.length ? 'Fechar todos' : 'Abrir todos'}</button>
          </div>
        </div>
        <p className="small muted" style={{ marginBottom: '1rem' }}>As tarefas não faturáveis entram na nota com o tempo e 0 €.</p>

        <div className="fee-cases">
          {cases.map(c => {
            const st = caseState(c)
            const cMin = c.tasks.reduce((s, t) => s + t.minutes, 0), cAmt = c.tasks.reduce((s, t) => s + t.amount, 0)
            const isOpen = open.has(c.id)
            return (
              <div key={c.id} className={`fee-case${st === 'none' ? ' is-off' : ''}`}>
                <div className="fee-case__head">
                  <CaseCheckbox state={st} label={`Incluir o caso ${c.reference}`} onChange={v => toggle(c.tasks.map(t => keyOf(c, t)), v)} />
                  <button type="button" className="fee-case__title" aria-expanded={isOpen}
                    onClick={() => setOpen(prev => { const n = new Set(prev); n.has(c.id) ? n.delete(c.id) : n.add(c.id); return n })}>
                    <span className="ref">{c.reference}</span> {c.title}
                    <span className="small muted"> · {c.tasks.filter(t => sel.has(keyOf(c, t))).length}/{c.tasks.length} tarefas</span>
                  </button>
                  <span className="num small">{fmtMinutes(cMin)}</span>
                  <span className="num">{eur(cAmt)}</span>
                </div>
                {isOpen && (
                  <ul className="fee-tasks">
                    {c.tasks.map(t => {
                      const k = keyOf(c, t)
                      const nonBill = t.billableMinutes === 0
                      return (
                        <li key={k}>
                          <label className="fee-task">
                            <input type="checkbox" checked={sel.has(k)} onChange={e => toggle([k], e.target.checked)} />
                            <span className="fee-task__title">
                              {t.reference && <span className="ref">{t.reference}</span>} {t.title}
                              <span className="small muted"> · {t.entries} {t.entries === 1 ? 'registo' : 'registos'}{nonBill ? ' · não faturável' : t.billableMinutes < t.minutes ? ` · ${fmtMinutes(t.minutes - t.billableMinutes)} não faturável` : ''}</span>
                            </span>
                            <span className="num small">{fmtMinutes(t.minutes)}</span>
                            <span className="num">{eur(t.amount)}</span>
                          </label>
                        </li>
                      )
                    })}
                  </ul>
                )}
                {/* Campos enviados (também para casos fechados na lista) */}
                {c.tasks.filter(t => sel.has(keyOf(c, t))).map(t => t.id
                  ? <input key={t.id} type="hidden" name="task" value={t.id} />
                  : <input key={`o${c.id}`} type="hidden" name="case_other" value={c.id} />)}
              </div>
            )
          })}
        </div>
      </div>

      <div className="card fee-summary">
        <div className="field field--grow">
          <label htmlFor="notes">Observações na nota (opcional)</label>
          <textarea id="notes" name="notes" rows={2} maxLength={2000} placeholder="Ex.: Provisão de 500 € já recebida." />
        </div>
        <div className="fee-summary__total">
          <p className="small muted">{nCases} {nCases === 1 ? 'caso' : 'casos'} · {picked.length} {picked.length === 1 ? 'tarefa' : 'tarefas'} · {fmtMinutes(sum.minutes)}</p>
          <p className="fee-summary__amount">{eur(sum.amount)} <span className="small muted">sem IVA</span></p>
          <SubmitButton pendingText="A criar…" confirm={picked.length ? `Criar a nota de honorários para ${clientName} (${eur(sum.amount)} sem IVA)?` : undefined}>Criar nota de honorários</SubmitButton>
        </div>
      </div>
    </ActionForm>
  )
}
