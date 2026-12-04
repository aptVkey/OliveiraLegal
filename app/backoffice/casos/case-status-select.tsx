'use client'

import { useState, useTransition } from 'react'
import { CASE_STATUS } from '@/lib/labels'
import { setCaseStatus } from './actions'

// Estado do caso na tabela: muda logo ao escolher, sem abrir a edição
export function CaseStatusSelect({ id, status, title }: { id: string; status: string; title: string }) {
  const [pending, start] = useTransition()
  const [value, setValue] = useState(status)
  return (
    <select name="status" value={value} disabled={pending} aria-label={`Estado do caso ${title}`}
      className={`status-select status-select--case-${value}`}
      onChange={e => {
        const next = e.target.value, prev = value
        if (next === 'fechado' && !window.confirm(`Marcar o caso "${title}" como concluído?`)) return
        setValue(next)
        e.currentTarget.blur() // sem o contorno de foco depois de escolher
        start(async () => {
          const fd = new FormData()
          fd.set('id', id); fd.set('status', next)
          const r = await setCaseStatus(fd)
          if (r?.error) { setValue(prev); window.alert(r.error) }
        })
      }}>
      {Object.entries(CASE_STATUS).map(([k, v]) => <option key={k} value={k}>{v}</option>)}
    </select>
  )
}
