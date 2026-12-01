'use client'

import { useEffect } from 'react'

// Em telemóvel as tabelas viram cartões (CSS): cada célula mostra o nome da coluna.
// Lê os cabeçalhos de cada tabela e escreve-os em data-label (respeita colSpan). Acompanha mudanças de página.
function label(root: ParentNode) {
  root.querySelectorAll<HTMLTableElement>('table.table').forEach(table => {
    const heads: string[] = []
    let primaryCol = -1 // <th data-primary> escolhe a coluna principal do cartão; senão é a primeira com nome
    table.querySelectorAll('thead tr:first-child th').forEach(th => {
      const span = (th as HTMLTableCellElement).colSpan || 1
      if (th.hasAttribute('data-primary') && primaryCol < 0) primaryCol = heads.length
      const text = (th as HTMLElement).dataset.label ?? th.textContent?.trim() ?? ''
      for (let i = 0; i < span; i++) heads.push(text)
    })
    table.querySelectorAll<HTMLTableRowElement>('tbody tr, tfoot tr').forEach(tr => {
      let col = 0, primary = false
      for (const td of Array.from(tr.cells)) {
        const text = heads[col] ?? ''
        if (td.dataset.label !== text) td.dataset.label = text
        const isPrimary = primaryCol >= 0 ? col === primaryCol : !primary && text !== ''
        if (isPrimary) primary = true
        if (isPrimary !== td.hasAttribute('data-primary')) td.toggleAttribute('data-primary', isPrimary)
        col += td.colSpan || 1
      }
    })
  })
}

export function ResponsiveTables() {
  useEffect(() => {
    let frame = 0
    const run = () => { cancelAnimationFrame(frame); frame = requestAnimationFrame(() => label(document)) }
    run()
    const mo = new MutationObserver(run)
    mo.observe(document.body, { childList: true, subtree: true })
    return () => { mo.disconnect(); cancelAnimationFrame(frame) }
  }, [])
  return null
}
