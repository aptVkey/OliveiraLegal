'use client'

import { useFormStatus } from 'react-dom'
import { confirmDialog } from './dialogs'

export function SubmitButton({ children, pendingText, className = 'btn', confirm, confirmLabel, name, value }: {
  children: React.ReactNode; pendingText?: string; className?: string; confirm?: string; confirmLabel?: string
  // Para formulários com mais de um botão: o valor chega à ação (ex.: name="intent" value="aprovar")
  name?: string; value?: string
}) {
  const { pending } = useFormStatus()
  return (
    <button
      className={className}
      type="submit"
      name={name}
      value={value}
      disabled={pending}
      onClick={confirm ? e => {
        // Pede confirmação na janela da aplicação; só depois envia o formulário (com este botão)
        e.preventDefault()
        const btn = e.currentTarget
        confirmDialog({
          message: confirm,
          confirmLabel: confirmLabel ?? (typeof children === 'string' ? children : undefined),
          danger: className.includes('danger') ? true : undefined,
        }).then(ok => { if (ok) btn.form?.requestSubmit(btn) })
      } : undefined}
    >
      {pending ? pendingText ?? 'A guardar…' : children}
    </button>
  )
}
