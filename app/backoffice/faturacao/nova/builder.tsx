'use client'

import { useEffect, useMemo, useRef, useState } from 'react'
import { ActionForm } from '@/components/action-form'
import { SubmitButton } from '@/components/submit-button'
import { eur, fmtMinutes } from '@/lib/format'
import { createFeeNote } from '../actions'
import { VAT_RATES, vatLabel } from '@/lib/billing/vat'

export type BuilderTask = { id: string | null; reference: string | null; title: string; entries: number; minutes: number; billableMinutes: number; amount: number; ready: boolean }
export type BuilderCase = { id: string; reference: string; title: string; tasks: BuilderTask[] }

// Chave de cada linha: a tarefa, ou "o tempo sem tarefa" do caso
const keyOf = (c: BuilderCase, t: BuilderTask) => t.id ?? `outros:${c.id}`

function CaseCheckbox({ state, onChange, label, disabled }: { state: 'all' | 'some' | 'none'; onChange: (v: boolean) => void; label: string; disabled?: boolean }) {
  const ref = useRef<HTMLInputElement>(null)
  useEffect(() => { if (ref.current) ref.current.indeterminate = state === 'some' }, [state])
  return <input ref={ref} type="checkbox" checked={state === 'all' && !disabled} disabled={disabled} onChange={e => onChange(e.target.checked)} aria-label={label} />
}

export function FeeNoteBuilder({ clientId, clientName, cases, onlyCase, defaultVat }: { clientId: string; clientName: string; cases: BuilderCase[]; onlyCase?: string; defaultVat: number }) {
  // Taxa de IVA: começa na do modelo; se o modelo tiver uma taxa fora da lista, entra como opção
  const rates = VAT_RATES.some(r => r.rate === defaultVat) ? [...VAT_RATES] : [{ key: String(defaultVat), rate: defaultVat, label: `${vatLabel(defaultVat)} · Taxa do modelo` }, ...VAT_RATES]
  const [vatKey, setVatKey] = useState(rates.find(r => r.rate === defaultVat)!.key)
  const vatRate = rates.find(r => r.key === vatKey)?.rate ?? defaultVat
  // Só as tarefas concluídas (e o tempo sem tarefa) podem ser escolhidas
  const readyKeys = (c: BuilderCase) => c.tasks.filter(t => t.ready).map(t => keyOf(c, t))
  const all = useMemo(() => cases.flatMap(readyKeys), [cases]) // eslint-disable-line react-hooks/exhaustive-deps
  const [sel, setSel] = useState<Set<string>>(() => new Set(onlyCase ? cases.filter(c => c.id === onlyCase).flatMap(readyKeys) : all))
  const [open, setOpen] = useState<Set<string>>(() => new Set(cases.length <= 3 ? cases.map(c => c.id) : onlyCase ? [onlyCase] : []))

  const toggle = (keys: string[], on: boolean) => setSel(prev => {
    const next = new Set(prev)
    for (const k of keys) on ? next.add(k) : next.delete(k)
    return next
  })
  const caseState = (c: BuilderCase) => {
    const ready = c.tasks.filter(t => t.ready)
    const n = ready.filter(t => sel.has(keyOf(c, t))).length
    return n === 0 ? 'none' : n === ready.length ? 'all' : 'some'
  }
  const picked = cases.flatMap(c => c.tasks.filter(t => sel.has(keyOf(c, t))))
  const sum = { minutes: picked.reduce((s, t) => s + t.minutes, 0), amount: picked.reduce((s, t) => s + t.amount, 0) }
  const vat = Math.round(sum.amount * vatRate) / 100
  const total = Math.round((sum.amount + vat) * 100) / 100
  const nCases = cases.filter(c => caseState(c) !== 'none').length
  const pending = cases.reduce((s, c) => s + c.tasks.filter(t => !t.ready).length, 0)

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
        <p className="small muted" style={{ marginBottom: '1rem' }}>
          Só as tarefas concluídas podem entrar na nota. As tarefas não faturáveis entram com o tempo e 0 €.
          {pending > 0 && <> {pending} {pending === 1 ? 'tarefa ainda por concluir fica' : 'tarefas ainda por concluir ficam'} de fora.</>}
        </p>

        <div className="fee-cases">
          {cases.map(c => {
            const st = caseState(c)
            const nReady = c.tasks.filter(t => t.ready).length
            const cMin = c.tasks.reduce((s, t) => s + t.minutes, 0), cAmt = c.tasks.reduce((s, t) => s + t.amount, 0)
            const isOpen = open.has(c.id)
            return (
              <div key={c.id} className={`fee-case${st === 'none' ? ' is-off' : ''}`}>
                <div className="fee-case__head">
                  <CaseCheckbox state={st} disabled={!nReady} label={`Incluir o caso ${c.reference}`} onChange={v => toggle(readyKeys(c), v)} />
                  <button type="button" className="fee-case__title" aria-expanded={isOpen}
                    onClick={() => setOpen(prev => { const n = new Set(prev); n.has(c.id) ? n.delete(c.id) : n.add(c.id); return n })}>
                    <span className="ref">{c.reference}</span> {c.title}
                    <span className="small muted"> · {c.tasks.filter(t => sel.has(keyOf(c, t))).length}/{nReady} {nReady === 1 ? 'pronta' : 'prontas'}{nReady < c.tasks.length ? ` · ${c.tasks.length - nReady} por concluir` : ''}</span>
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
                          <label className={`fee-task${t.ready ? '' : ' is-pending'}`} title={t.ready ? undefined : 'Conclua a tarefa para a poder faturar'}>
                            <input type="checkbox" checked={t.ready && sel.has(k)} disabled={!t.ready} onChange={e => toggle([k], e.target.checked)} />
                            <span className="fee-task__title">
                              {t.reference && <span className="ref">{t.reference}</span>} {t.title}
                              {!t.ready && <> <span className="badge badge--warn">Por concluir</span></>}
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
                {c.tasks.filter(t => t.ready && sel.has(keyOf(c, t))).map(t => t.id
                  ? <input key={t.id} type="hidden" name="task" value={t.id} />
                  : <input key={`o${c.id}`} type="hidden" name="case_other" value={c.id} />)}
              </div>
            )
          })}
        </div>
      </div>

      <div className="card fee-summary">
        <div className="fee-summary__fields">
          <div className="field field--grow">
            <label htmlFor="notes">Observações na nota (opcional)</label>
            <textarea id="notes" name="notes" rows={2} maxLength={2000} placeholder="Ex.: Provisão de 500 € já recebida." />
          </div>
          <div className="field fee-summary__vat">
            <label htmlFor="vat_key">Taxa de IVA</label>
            <select id="vat_key" value={vatKey} onChange={e => setVatKey(e.target.value)}>
              {rates.map(r => <option key={r.key} value={r.key}>{r.label}</option>)}
            </select>
            <input type="hidden" name="vat_rate" value={String(vatRate)} />
            <p className="fee-summary__hint">{vatRate === defaultVat ? 'Taxa definida no modelo da nota.' : `A taxa do modelo é ${vatLabel(defaultVat)}; esta nota usa ${vatLabel(vatRate)}.`}</p>
          </div>
        </div>
        <div className="fee-summary__total" aria-live="polite">
          <p className="fee-summary__meta">{nCases} {nCases === 1 ? 'caso' : 'casos'} · {picked.length} {picked.length === 1 ? 'tarefa' : 'tarefas'} · {fmtMinutes(sum.minutes)}</p>
          <dl className="fee-summary__lines">
            <dt>Subtotal</dt><dd>{eur(sum.amount)}</dd>
            <dt>IVA {vatLabel(vatRate)}</dt><dd>{eur(vat)}</dd>
          </dl>
          <p className="fee-summary__grand"><span>Total</span><strong>{eur(total)}</strong></p>
          <SubmitButton className="btn fee-summary__submit" pendingText="A criar…" confirm={picked.length ? `Criar a nota de honorários para ${clientName}? Subtotal ${eur(sum.amount)} + IVA ${vatLabel(vatRate)} (${eur(vat)}) = ${eur(total)}.` : undefined}>Criar nota de honorários</SubmitButton>
        </div>
      </div>
    </ActionForm>
  )
}
