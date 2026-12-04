import { createAdminClient } from '@/lib/supabase/admin'
import { geoOf, isPublicNoteReady, originOf, parseUA, TOKEN } from '@/lib/billing/links'

export const dynamic = 'force-dynamic'

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i
const ok = (data: unknown = { ok: true }) => Response.json(data, { headers: { 'Cache-Control': 'no-store' } })

// Acompanhamento da página da nota: início da visita, tempo de leitura e scroll (enviado pelo browser)
export async function POST(req: Request) {
  if (!isPublicNoteReady) return ok({ ok: false })
  const body = await req.text().then(t => { try { return JSON.parse(t.slice(0, 2000)) } catch { return null } }) as Record<string, unknown> | null
  const token = typeof body?.token === 'string' ? body.token : ''
  if (!TOKEN.test(token)) return ok({ ok: false })
  const db = createAdminClient()

  if (body?.a === 'start') {
    const { device, browser, os } = parseUA(req.headers.get('user-agent') ?? '')
    // Robôs (pré-visualização de links, antivírus de e-mail) não contam como leitura
    if (/bot|crawl|spider|preview|scan|headless|python|curl|wget/i.test(req.headers.get('user-agent') ?? '')) return ok({ ok: false })
    const { city, country } = geoOf(req)
    const { data, error } = await db.rpc('fee_note_view_start', {
      p_token: token, p_origin: originOf(String(body.o ?? '')), p_device: device, p_browser: browser, p_os: os, p_city: city, p_country: country,
    })
    if (error) console.error('[nota track]', error)
    return ok({ view: data ?? null })
  }

  if (body?.a === 'beat') {
    const view = typeof body.view === 'string' && UUID.test(body.view) ? body.view : null
    if (!view) return ok({ ok: false })
    const { error } = await db.rpc('fee_note_heartbeat', {
      p_token: token, p_view: view, p_seconds: Math.round(Number(body.s) || 0), p_scroll: Math.round(Number(body.sc) || 0),
    })
    if (error) console.error('[nota track]', error)
    return ok()
  }
  return ok({ ok: false })
}
