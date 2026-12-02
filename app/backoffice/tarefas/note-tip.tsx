'use client'

import { useEffect, useId, useLayoutEffect, useRef, useState } from 'react'
import { NoteIcon } from '@/components/row-icons'

// Balão "tem nota": ao passar o rato (ou com foco/toque) mostra a descrição da tarefa.
// O tooltip é fixo ao ecrã para não ficar cortado pelo scroll horizontal da tabela.
export function NoteTip({ note, title }: { note: string; title: string }) {
  const id = useId()
  const btn = useRef<HTMLButtonElement>(null)
  const bubble = useRef<HTMLDivElement>(null)
  const [pos, setPos] = useState<{ top: number; left: number; above: boolean } | null>(null)

  const show = () => {
    const r = btn.current?.getBoundingClientRect()
    if (!r) return
    const above = r.top > window.innerHeight / 2
    setPos({ left: r.left + r.width / 2, top: above ? r.top - 8 : r.bottom + 8, above })
  }

  // Centra o balão no ícone sem sair do ecrã
  useLayoutEffect(() => {
    const el = bubble.current, r = btn.current?.getBoundingClientRect()
    if (!el || !r) return
    const w = el.offsetWidth
    el.style.left = `${Math.max(16, Math.min(r.left + r.width / 2 - w / 2, window.innerWidth - w - 16))}px`
  }, [pos])
  const hide = () => setPos(null)

  useEffect(() => {
    if (!pos) return
    const close = () => setPos(null)
    const onKey = (e: KeyboardEvent) => { if (e.key === 'Escape') close() }
    window.addEventListener('scroll', close, true)
    window.addEventListener('resize', close)
    window.addEventListener('keydown', onKey)
    return () => { window.removeEventListener('scroll', close, true); window.removeEventListener('resize', close); window.removeEventListener('keydown', onKey) }
  }, [pos])

  return (
    <>
      <button ref={btn} type="button" className="note-tip" aria-label={`Ver nota de ${title}`} aria-describedby={pos ? id : undefined}
        onMouseEnter={show} onMouseLeave={hide} onFocus={show} onBlur={hide} onClick={() => (pos ? hide() : show())}>
        <NoteIcon />
      </button>
      {pos && (
        <div ref={bubble} id={id} role="tooltip" className={`note-tip__bubble${pos.above ? ' is-above' : ''}`} style={{ top: pos.top, left: pos.left }}>
          {note}
        </div>
      )}
    </>
  )
}
