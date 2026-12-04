'use client'

import { useState, useTransition } from 'react'
import { CASE_STATUS } from '@/lib/labels'
import { setCaseStatus } from './actions'
import { alertDialog, confirmDialog } from '@/components/dialogs'

// Estado do caso na tabela: muda logo ao escolher, sem abrir a edição
export function CaseStatusSelect({ id, status, title }: { id: string; status: string; title: string }) {
  const [pending, start] = useTransition()
  const [value, setValue] = useState(status)
  return (
    <select name="status" value={value} disabled={pending} aria-label={`Estado do caso ${title}`}
      className={`status-select status-select--case-${value}`}
      onChange={async e => {
        const next = e.target.value, prev = value
        const el = e.currentTarget
        el.blur() // sem o contorno de foco depois de escolher
        if (next === 'fechado' && !(await confirmDialog({ message: `Marcar o caso "${title}" como concluído?`, confirmLabel: 'Marcar como concluído' }))) return
        setValue(next)
        start(async () => {
          const fd = new FormData()
          fd.set('id', id); fd.set('status', next)
          const r = await setCaseStatus(fd)
          if (r?.error) { setValue(prev); alertDialog(r.error) }
        })
      }}>
      {Object.entries(CASE_STATUS).map(([k, v]) => <option key={k} value={k}>{v}</option>)}
    </select>
  )
}
