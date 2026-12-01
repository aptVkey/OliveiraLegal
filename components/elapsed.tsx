'use client'

import { useEffect, useState } from 'react'

function format(ms: number) {
  const s = Math.max(0, Math.floor(ms / 1000))
  const h = Math.floor(s / 3600), m = Math.floor((s % 3600) / 60), r = s % 60
  return `${String(h).padStart(2, '0')}:${String(m).padStart(2, '0')}:${String(r).padStart(2, '0')}`
}

// Tempo decorrido sem contar as pausas; em pausa, fica parado no valor do momento da pausa
export function Elapsed({ since, pausedSeconds = 0, pausedAt = null }: { since: string; pausedSeconds?: number; pausedAt?: string | null }) {
  const start = new Date(since).getTime() + pausedSeconds * 1000
  const frozen = pausedAt ? new Date(pausedAt).getTime() : null
  const [now, setNow] = useState<number | null>(null)
  useEffect(() => {
    if (frozen != null) return
    setNow(Date.now())
    const t = setInterval(() => setNow(Date.now()), 1000)
    return () => clearInterval(t)
  }, [frozen])
  const end = frozen ?? now
  return <span suppressHydrationWarning>{end == null ? '--:--:--' : format(end - start)}</span>
}
