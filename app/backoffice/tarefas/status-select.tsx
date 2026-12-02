'use client'

import { useTransition } from 'react'
import { TASK_STATUS } from '@/lib/labels'
import { setTaskStatus } from './actions'

// Estado da tarefa na tabela: muda logo ao escolher, sem abrir a edição
export function StatusSelect({ id, status, title }: { id: string; status: string; title: string }) {
  const [pending, start] = useTransition()
  return (
    <form action={fd => start(() => setTaskStatus(fd))}>
      <input type="hidden" name="id" value={id} />
      <select name="status" defaultValue={status} key={status} disabled={pending} aria-label={`Estado de ${title}`}
        className={`status-select status-select--${status}`} onChange={e => e.currentTarget.form?.requestSubmit()}>
        {Object.entries(TASK_STATUS).map(([k, v]) => <option key={k} value={k}>{v}</option>)}
      </select>
    </form>
  )
}
