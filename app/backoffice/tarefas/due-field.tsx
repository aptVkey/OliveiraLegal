'use client'

import { useState } from 'react'

// Prazo da tarefa com opção "Sem prazo" na linha do rótulo
// (um campo de data já preenchido é difícil de limpar em alguns browsers)
export function DueField({ id, defaultValue, className = 'field' }: { id: string; defaultValue?: string | null; className?: string }) {
  const [none, setNone] = useState(defaultValue === null)
  const [value, setValue] = useState(defaultValue ?? '')
  return (
    <div className={className}>
      <div className="due-label">
        <label htmlFor={id}>Prazo</label>
        <label className="due-none"><input type="checkbox" checked={none} onChange={e => setNone(e.target.checked)} /> Sem prazo</label>
      </div>
      <input id={id} name="due_date" type="date" value={none ? '' : value} disabled={none}
        onChange={e => setValue(e.target.value)} />
    </div>
  )
}
