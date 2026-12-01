'use client'

import { useEffect, useRef, useState, useTransition } from 'react'
import { useRouter } from 'next/navigation'
import { saveTableColumns } from '@/app/backoffice/actions'

type Column = { key: string; label: string }

const Eye = ({ open }: { open: boolean }) => (
  <svg viewBox="0 0 24 24" aria-hidden="true" fill="none" stroke="currentColor" strokeWidth="1.5" strokeLinecap="round" strokeLinejoin="round">
    <path d="M2 12s3.6-7 10-7 10 7 10 7-3.6 7-10 7S2 12 2 12z" />
    <circle cx="12" cy="12" r="3" />
    {!open && <path d="M3 3l18 18" />}
  </svg>
)

// Botão "Colunas": o utilizador escolhe com o olho que colunas vê; ao guardar fica na conta dele
export function ColumnPicker({ table, columns, hidden, note }: { table: string; columns: Column[]; hidden: string[]; note?: string }) {
  const router = useRouter()
  const ref = useRef<HTMLDetailsElement>(null)
  const [off, setOff] = useState(() => new Set(hidden))
  const [error, setError] = useState('')
  const [pending, start] = useTransition()

  // Ao abrir, parte sempre do que está guardado
  const reset = () => { setOff(new Set(hidden)); setError('') }
  useEffect(reset, [hidden.join(',')]) // eslint-disable-line react-hooks/exhaustive-deps

  // Fecha ao clicar fora ou com Esc
  useEffect(() => {
    const close = (e: Event) => {
      const d = ref.current
      if (!d?.open) return
      if (e instanceof KeyboardEvent ? e.key === 'Escape' : !d.contains(e.target as Node)) { d.open = false; reset() }
    }
    document.addEventListener('click', close)
    document.addEventListener('keydown', close)
    return () => { document.removeEventListener('click', close); document.removeEventListener('keydown', close) }
  }) // eslint-disable-line react-hooks/exhaustive-deps

  const toggle = (k: string) => setOff(s => { const n = new Set(s); n.has(k) ? n.delete(k) : n.add(k); return n })
  const changed = [...off].sort().join(',') !== [...hidden].sort().join(',')
  const visible = columns.length - columns.filter(c => off.has(c.key)).length

  const save = () => start(async () => {
    const r = await saveTableColumns(table, [...off])
    if (r.error) { setError(r.error); return }
    if (ref.current) ref.current.open = false
    router.refresh()
  })

  return (
    <details className="colpick" ref={ref} onToggle={e => { if (!(e.currentTarget as HTMLDetailsElement).open) reset() }}>
      <summary className="colpick__btn">
        <svg viewBox="0 0 24 24" aria-hidden="true" fill="none" stroke="currentColor" strokeWidth="1.4" strokeLinecap="round"><path d="M4 6h10M18 6h2M4 12h4M12 12h8M4 18h12M20 18h0" /><circle cx="16" cy="6" r="2" /><circle cx="10" cy="12" r="2" /><circle cx="18" cy="18" r="2" /></svg>
        Colunas{hidden.length ? <span className="colpick__count">{columns.length - hidden.filter(k => columns.some(c => c.key === k)).length}/{columns.length}</span> : null}
      </summary>
      <div className="colpick__panel" role="group" aria-label="Colunas visíveis">
        <p className="colpick__title">Colunas visíveis <span>{visible} de {columns.length}</span></p>
        <ul>
          {columns.map(c => {
            const on = !off.has(c.key)
            return (
              <li key={c.key}>
                <button type="button" className={`colpick__item${on ? '' : ' is-off'}`} aria-pressed={on} onClick={() => toggle(c.key)}
                  title={on ? `Esconder ${c.label}` : `Mostrar ${c.label}`}>
                  <span>{c.label}</span><Eye open={on} />
                </button>
              </li>
            )
          })}
        </ul>
        {note && <p className="colpick__note">{note}</p>}
        {error && <p className="alert alert--error form-msg" role="alert">{error}</p>}
        <div className="colpick__actions">
          <button type="button" className="btn btn--ghost btn--sm" onClick={() => setOff(new Set())} disabled={!off.size || pending}>Mostrar todas</button>
          <button type="button" className="btn btn--sm" onClick={save} disabled={!changed || pending}>{pending ? 'A guardar…' : 'Guardar'}</button>
        </div>
      </div>
    </details>
  )
}
