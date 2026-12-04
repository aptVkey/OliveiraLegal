'use client'

import { useEffect, useRef, useState } from 'react'

// Diálogos da aplicação (em vez do confirm/alert/prompt do browser).
// Uso: `if (!(await confirmDialog('Apagar esta nota?'))) return` · `await alertDialog(erro)`
// O <DialogHost/> está montado no layout raiz; sem ele, cai para o diálogo do browser.

type Req = {
  kind: 'confirm' | 'alert'
  title: string
  body?: string
  confirmLabel: string
  cancelLabel: string
  danger: boolean
  copyText?: string
  resolve: (ok: boolean) => void
}
export type ConfirmOptions = { title?: string; message?: string; confirmLabel?: string; cancelLabel?: string; danger?: boolean }

let show: ((r: Req) => void) | null = null

// "Apagar o caso X? Esta ação não pode ser desfeita." → título = a pergunta, texto = o resto
function split(message: string) {
  const i = message.indexOf('? ')
  return i > 0 ? { title: message.slice(0, i + 1), body: message.slice(i + 2).trim() } : { title: message, body: undefined }
}
const DANGER = /^(apagar|anular|eliminar|remover|cancelar|desfazer)\b/i

export function confirmDialog(input: string | ConfirmOptions): Promise<boolean> {
  const o: ConfirmOptions = typeof input === 'string' ? { message: input } : input
  const s = o.title ? { title: o.title, body: o.message } : split(o.message ?? '')
  if (!show) return Promise.resolve(window.confirm([s.title, s.body].filter(Boolean).join('\n\n')))
  return new Promise(resolve => show!({
    kind: 'confirm', title: s.title, body: s.body,
    confirmLabel: o.confirmLabel ?? 'Confirmar', cancelLabel: o.cancelLabel ?? 'Cancelar',
    danger: o.danger ?? DANGER.test(s.title), resolve,
  }))
}

export function alertDialog(message: string, opts: { title?: string; copyText?: string } = {}): Promise<void> {
  if (!show) { if (opts.copyText) window.prompt(message, opts.copyText); else window.alert(message); return Promise.resolve() }
  return new Promise(resolve => show!({
    kind: 'alert', title: opts.title ?? 'Atenção', body: message, copyText: opts.copyText,
    confirmLabel: 'OK', cancelLabel: '', danger: false, resolve: () => resolve(),
  }))
}

export function DialogHost() {
  const ref = useRef<HTMLDialogElement>(null)
  const okRef = useRef<HTMLButtonElement>(null)
  const cancelRef = useRef<HTMLButtonElement>(null)
  const [queue, setQueue] = useState<Req[]>([])
  const cur = queue[0]

  useEffect(() => {
    show = r => setQueue(q => [...q, r])
    return () => { show = null }
  }, [])

  useEffect(() => {
    const d = ref.current
    if (!d) return
    // Em ações destrutivas o foco fica em "Cancelar" (um Enter distraído não apaga nada)
    if (cur && !d.open) { d.showModal(); (cur.danger ? cancelRef : okRef).current?.focus() }
    if (!cur && d.open) d.close()
  }, [cur])

  function done(ok: boolean) {
    if (!cur) return
    cur.resolve(ok)
    setQueue(q => q.slice(1))
  }

  return (
    <dialog ref={ref} className="modal modal--confirm" aria-labelledby="dlg-title" aria-describedby={cur?.body ? 'dlg-body' : undefined}
      role={cur?.kind === 'alert' ? 'alertdialog' : undefined}
      onCancel={e => { e.preventDefault(); done(false) }}
      onClick={e => { if (e.target === ref.current) done(false) }}>
      {cur && (
        <form method="dialog" className="modal__box" onSubmit={e => { e.preventDefault(); done(true) }}>
          <h2 id="dlg-title" className="confirm__title">{cur.title}</h2>
          {cur.body && <p id="dlg-body" className="confirm__body">{cur.body}</p>}
          {cur.copyText && <input className="confirm__copy" readOnly value={cur.copyText} onFocus={e => e.currentTarget.select()} />}
          <div className="confirm__actions">
            {cur.kind === 'confirm' && <button ref={cancelRef} type="button" className="btn btn--ghost btn--sm" onClick={() => done(false)}>{cur.cancelLabel}</button>}
            <button ref={okRef} type="submit" className={`btn btn--sm${cur.danger ? ' btn--danger-solid' : ''}`}>{cur.confirmLabel}</button>
          </div>
        </form>
      )}
    </dialog>
  )
}
