import 'server-only'
import { isAdminConfigured } from '@/lib/supabase/admin'
import { isStripeConfigured, isWebhookConfigured } from '@/lib/booking/server'

// Endereço público do site (links nos e-mails e no PDF)
export const SITE = (process.env.SITE_URL ?? 'https://www.oliveiralegal.com').replace(/\/$/, '')

// O pagamento online só aparece com o Stripe e o webhook ligados (é o webhook que marca a nota como paga)
export const isOnlinePaymentReady = isAdminConfigured && isStripeConfigured && isWebhookConfigured
// A página pública e o acompanhamento precisam da chave de servidor do Supabase
export const isPublicNoteReady = isAdminConfigured

// o: de onde veio o clique (email, pdf, pagina, link)
export const noteUrl = (token: string, o?: string) => `${SITE}/nota/${token}${o ? `?o=${o}` : ''}`
export const payUrl = (token: string, o?: string) => `${SITE}/nota/${token}/pagar${o ? `?o=${o}` : ''}`
export const pixelUrl = (token: string) => `${SITE}/api/nota/aberta/${token}`

export const TOKEN = /^[0-9a-f]{40,128}$/
export const ORIGINS = ['email', 'pdf', 'pagina', 'link'] as const
export const originOf = (v: string | null | undefined) => (ORIGINS as readonly string[]).includes(v ?? '') ? v! : 'link'

// Dispositivo, browser e sistema a partir do user-agent (sem bibliotecas; só para leitura humana)
export function parseUA(ua: string) {
  const u = ua || ''
  const device = /iPad|Tablet|(Android(?!.*Mobile))/i.test(u) ? 'Tablet' : /Mobi|iPhone|Android/i.test(u) ? 'Telemóvel' : 'Computador'
  const os = /iPhone|iPad|iPod/.test(u) ? 'iOS' : /Android/.test(u) ? 'Android' : /Mac OS X|Macintosh/.test(u) ? 'macOS'
    : /Windows/.test(u) ? 'Windows' : /Linux/.test(u) ? 'Linux' : null
  const browser = /Edg\//.test(u) ? 'Edge' : /OPR\/|Opera/.test(u) ? 'Opera' : /SamsungBrowser/.test(u) ? 'Samsung Internet'
    : /Firefox|FxiOS/.test(u) ? 'Firefox' : /Chrome|CriOS/.test(u) ? 'Chrome' : /Safari/.test(u) ? 'Safari' : null
  return { device, os, browser }
}

// Local aproximado dado pela Vercel (sem guardar o IP)
export function geoOf(req: Request) {
  const dec = (v: string | null) => { try { return v ? decodeURIComponent(v) : null } catch { return v } }
  return { city: dec(req.headers.get('x-vercel-ip-city')), country: req.headers.get('x-vercel-ip-country') }
}
