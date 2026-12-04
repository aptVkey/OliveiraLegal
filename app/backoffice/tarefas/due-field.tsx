'use client'

import { useEffect, useId, useRef, useState } from 'react'

// Prazo da tarefa: escolha "Sem prazo" / "Com prazo"; com prazo aparece o calendário ao lado.
// `withDue`: começa em "Com prazo" mesmo sem data (nas tarefas novas)
export function DueField({ id, defaultValue, className = 'field', withDue = false }: { id: string; defaultValue?: string | null; className?: string; withDue?: boolean }) {
  const startHas = withDue || !!defaultValue
  const [has, setHas] = useState(startHas)
  const [value, setValue] = useState(defaultValue ?? '')
  const date = useRef<HTMLInputElement>(null)
  const box = useRef<HTMLDivElement>(null)
  const name = useId()
  // Depois de criar uma tarefa o formulário é limpo: volta também ao estado inicial
  useEffect(() => {
    const form = box.current?.closest('form')
    if (!form) return
    const reset = () => { setHas(startHas); setValue(defaultValue ?? '') }
    form.addEventListener('reset', reset)
    return () => form.removeEventListener('reset', reset)
  }, [defaultValue, startHas])
  const pick = (v: boolean) => {
    setHas(v)
    // Ao escolher "Com prazo", abre logo o calendário
    if (v) requestAnimationFrame(() => { date.current?.focus(); try { date.current?.showPicker?.() } catch { /* nem todos os browsers */ } })
  }
  return (
    <div ref={box} className={`${className} due-field${has ? ' has-date' : ''}`}>
      <label htmlFor={has ? id : undefined} id={`${id}-label`}>Prazo</label>
      <div className="due-control">
        <div className="due-toggle" role="radiogroup" aria-labelledby={`${id}-label`}>
          <label className={!has ? 'is-on' : undefined}>
            <input type="radio" name={name} checked={!has} onChange={() => pick(false)} /> Sem prazo
          </label>
          <label className={has ? 'is-on' : undefined}>
            <input type="radio" name={name} checked={has} onChange={() => pick(true)} /> Com prazo
          </label>
        </div>
        {has && (
          <input ref={date} id={id} name="due_date" type="date" value={value} required
            onChange={e => setValue(e.target.value)} aria-label="Data do prazo" />
        )}
      </div>
    </div>
  )
}
