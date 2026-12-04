'use client'

import { useEffect } from 'react'

// Acompanhamento da leitura: só começa depois de a página abrir no browser
// (os robôs que pré-visualizam links nos e-mails não executam isto).
// Conta o tempo com a página visível e o scroll máximo; envia a cada 10 s e ao sair.
export function NoteTracker({ token, origin }: { token: string; origin: string }) {
  useEffect(() => {
    let view: string | null = null
    let seconds = 0, scroll = 0, sentScroll = -1
    let stopped = false
    const post = (body: object, beacon = false) => {
      const data = JSON.stringify({ token, ...body })
      if (beacon && navigator.sendBeacon) return void navigator.sendBeacon('/api/nota/track', new Blob([data], { type: 'text/plain' }))
      return fetch('/api/nota/track', { method: 'POST', body: data, keepalive: true, headers: { 'Content-Type': 'text/plain' } })
        .then(r => r.json()).catch(() => null)
    }
    const measure = () => {
      const doc = document.documentElement
      const pct = Math.round(Math.min(1, (window.scrollY + window.innerHeight) / Math.max(1, doc.scrollHeight)) * 100)
      if (pct > scroll) scroll = pct
    }
    const flush = (beacon = false) => {
      if (!view || (seconds === 0 && scroll === sentScroll)) return
      post({ a: 'beat', view, s: seconds, sc: scroll }, beacon)
      seconds = 0; sentScroll = scroll
    }
    measure()
    post({ a: 'start', o: origin })?.then((r: any) => {
      if (stopped || !r?.view) return
      view = r.view
      ;(window as any).__noteView = view // usado no link do PDF
      flush()
    })
    const tick = setInterval(() => { if (document.visibilityState === 'visible') seconds++ }, 1000)
    const send = setInterval(() => flush(), 10000)
    const onScroll = () => measure()
    const onHide = () => { if (document.visibilityState === 'hidden') flush(true) }
    window.addEventListener('scroll', onScroll, { passive: true })
    window.addEventListener('resize', onScroll)
    document.addEventListener('visibilitychange', onHide)
    window.addEventListener('pagehide', () => flush(true))
    return () => {
      stopped = true
      clearInterval(tick); clearInterval(send)
      window.removeEventListener('scroll', onScroll); window.removeEventListener('resize', onScroll)
      document.removeEventListener('visibilitychange', onHide)
      flush(true)
    }
  }, [token, origin])
  return null
}

// Link do PDF com a visita atual (para ligar a descarga à visita)
export function PdfLink({ href, className, children }: { href: string; className?: string; children: React.ReactNode }) {
  return (
    <a className={className} href={href}
      onClick={e => { const v = (window as any).__noteView; if (v) e.currentTarget.href = `${href}&v=${v}` }}>{children}</a>
  )
}
