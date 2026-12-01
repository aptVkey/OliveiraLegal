'use client'

import { useEffect } from 'react'
import { useRouter } from 'next/navigation'

// Linha de tabela (ou cartão de lead) inteira clicável: abre a ligação principal da linha.
// Cliques em ligações, botões, campos e seleções de texto continuam a funcionar como sempre.
const INTERACTIVE = 'a, button, input, select, textarea, label, summary, [role="button"], [contenteditable="true"]'
const MAIN_LINK = 'a.row-link:not([data-aside]), a.lead-card__link'

export function RowClick() {
  const router = useRouter()
  useEffect(() => {
    const go = (e: MouseEvent) => {
      if (e.defaultPrevented || e.button !== 0 || e.shiftKey || e.altKey) return
      const t = e.target as Element | null
      if (!t || t.closest(INTERACTIVE)) return
      const box = t.closest('.table tbody tr, .lead-card')
      const href = box?.querySelector<HTMLAnchorElement>(MAIN_LINK)?.getAttribute('href')
      if (!href) return
      if (window.getSelection()?.toString()) return
      if (e.metaKey || e.ctrlKey) window.open(href, '_blank', 'noopener')
      else router.push(href)
    }
    document.addEventListener('click', go)
    return () => document.removeEventListener('click', go)
  }, [router])
  return null
}
