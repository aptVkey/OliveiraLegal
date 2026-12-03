'use client'

import { useEffect, useRef, useState, useTransition } from 'react'
import { useRouter } from 'next/navigation'
import { saveTableColumns } from '@/app/backoffice/actions'
import { orderColumns } from '@/lib/columns'

/** `locked`: sempre visível (ex.: nome do cliente), mas pode mudar de posição */
type Column = { key: string; label: string; locked?: boolean }

const Eye = ({ open }: { open: boolean }) => (
  <svg viewBox="0 0 24 24" aria-hidden="true" fill="none" stroke="currentColor" strokeWidth="1.5" strokeLinecap="round" strokeLinejoin="round">
    <path d="M2 12s3.6-7 10-7 10 7 10 7-3.6 7-10 7S2 12 2 12z" />
    <circle cx="12" cy="12" r="3" />
    {!open && <path d="M3 3l18 18" />}
  </svg>
)

const Grip = () => (
  <svg viewBox="0 0 24 24" aria-hidden="true" fill="currentColor"><circle cx="9" cy="6" r="1.4" /><circle cx="15" cy="6" r="1.4" /><circle cx="9" cy="12" r="1.4" /><circle cx="15" cy="12" r="1.4" /><circle cx="9" cy="18" r="1.4" /><circle cx="15" cy="18" r="1.4" /></svg>
)
const Lock = () => (
  <svg viewBox="0 0 24 24" aria-hidden="true" fill="none" stroke="currentColor" strokeWidth="1.5" strokeLinecap="round"><rect x="5" y="11" width="14" height="9" rx="2" /><path d="M8 11V8a4 4 0 0 1 8 0v3" /></svg>
)

// Botão "Colunas": o utilizador escolhe com o olho que colunas vê e arrasta (ou usa ↑ ↓) para as ordenar.
// Quanto mais acima, mais à esquerda na tabela. Ao guardar fica na conta dele.
export function ColumnPicker({ table, columns, hidden, order = [], note }: { table: string; columns: Column[]; hidden: string[]; order?: string[]; note?: string }) {
  const router = useRouter()
  const ref = useRef<HTMLDetailsElement>(null)
  const defaults = columns.map(c => c.key)
  const savedSeq = orderColumns(defaults, order)
  const [off, setOff] = useState(() => new Set(hidden))
  const [seq, setSeq] = useState(savedSeq)
  const [drag, setDrag] = useState<string | null>(null)
  const [error, setError] = useState('')
  const [pending, start] = useTransition()
  const byKey = new Map(columns.map(c => [c.key, c]))

  // Ao abrir, parte sempre do que está guardado
  const reset = () => { setOff(new Set(hidden)); setSeq(savedSeq); setError('') }
  useEffect(reset, [hidden.join(','), savedSeq.join(',')]) // eslint-disable-line react-hooks/exhaustive-deps

  const move = (k: string, to: number) => setSeq(s => {
    const from = s.indexOf(k)
    if (from < 0 || to < 0 || to >= s.length || from === to) return s
    const n = [...s]; n.splice(from, 1); n.splice(to, 0, k); return n
  })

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
  const changed = [...off].sort().join(',') !== [...hidden].sort().join(',') || seq.join(',') !== savedSeq.join(',')
  const isDefault = !off.size && seq.join(',') === defaults.join(',')
  const visible = columns.length - columns.filter(c => off.has(c.key)).length

  const save = () => start(async () => {
    const r = await saveTableColumns(table, [...off], seq)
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
        <p className="colpick__hint">Arraste ou use ↑ ↓ para ordenar: o de cima fica mais à esquerda.</p>
        <ul>
          {seq.map((k, i) => {
            const c = byKey.get(k)!
            const on = !off.has(k)
            return (
              <li key={k} draggable className={`colpick__row${drag === k ? ' is-drag' : ''}`}
                onDragStart={e => { setDrag(k); e.dataTransfer.effectAllowed = 'move'; e.dataTransfer.setData('text/plain', k) }}
                onDragOver={e => { e.preventDefault(); if (drag && drag !== k) move(drag, i) }}
                onDragEnd={() => setDrag(null)}
                onDrop={e => { e.preventDefault(); setDrag(null) }}>
                <span className="colpick__grip" aria-hidden="true"><Grip /></span>
                {c.locked
                  ? <span className="colpick__item is-locked" title="Aparece sempre"><span>{c.label}</span><Lock /></span>
                  : <button type="button" className={`colpick__item${on ? '' : ' is-off'}`} aria-pressed={on} onClick={() => toggle(k)}
                      title={on ? `Esconder ${c.label}` : `Mostrar ${c.label}`}>
                      <span>{c.label}</span><Eye open={on} />
                    </button>}
                <span className="colpick__move">
                  <button type="button" onClick={() => move(k, i - 1)} disabled={i === 0} aria-label={`Mover ${c.label} para cima`}>↑</button>
                  <button type="button" onClick={() => move(k, i + 1)} disabled={i === seq.length - 1} aria-label={`Mover ${c.label} para baixo`}>↓</button>
                </span>
              </li>
            )
          })}
        </ul>
        {note && <p className="colpick__note">{note}</p>}
        {error && <p className="alert alert--error form-msg" role="alert">{error}</p>}
        <div className="colpick__actions">
          <button type="button" className="btn btn--ghost btn--sm" onClick={() => { setOff(new Set()); setSeq(defaults) }} disabled={isDefault || pending}
            title="Mostrar todas as colunas pela ordem original">Repor</button>
          <button type="button" className="btn btn--sm" onClick={save} disabled={!changed || pending}>{pending ? 'A guardar…' : 'Guardar'}</button>
        </div>
      </div>
    </details>
  )
}
