'use client'

import { useEffect, useRef } from 'react'

// Janela modal (dialog nativo: Esc fecha, o foco fica dentro, o resto da página fica inerte)
export function Modal({ open, onClose, title, children }: {
  open: boolean; onClose: () => void; title: string; children: React.ReactNode
}) {
  const ref = useRef<HTMLDialogElement>(null)
  useEffect(() => {
    const d = ref.current
    if (!d) return
    if (open && !d.open) d.showModal()
    if (!open && d.open) d.close()
  }, [open])
  return (
    <dialog ref={ref} className="modal" aria-labelledby="modal-title" onClose={onClose}
      onClick={e => { if (e.target === ref.current) onClose() }}>
      <div className="modal__box">
        <div className="modal__head">
          <h2 id="modal-title">{title}</h2>
          <button type="button" className="icon-btn" onClick={onClose} aria-label="Fechar">×</button>
        </div>
        {open && children}
      </div>
    </dialog>
  )
}
