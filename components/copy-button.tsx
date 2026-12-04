'use client'

import { useState } from 'react'
import { alertDialog } from './dialogs'

export function CopyButton({ text, label = 'Copiar', className = 'btn btn--ghost btn--sm' }: { text: string; label?: string; className?: string }) {
  const [done, setDone] = useState(false)
  return (
    <button type="button" className={className} onClick={async () => {
      try { await navigator.clipboard.writeText(text); setDone(true); setTimeout(() => setDone(false), 1800) } catch { alertDialog('Não foi possível copiar automaticamente. Selecione o link e copie-o.', { title: 'Copiar link', copyText: text }) }
    }}>{done ? 'Copiado' : label}</button>
  )
}
