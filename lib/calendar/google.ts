import 'server-only'
import { createCipheriv, createDecipheriv, createHash, createHmac, randomBytes, randomUUID, timingSafeEqual } from 'node:crypto'
import { createAdminClient, isAdminConfigured } from '@/lib/supabase/admin'
import { TZ, lisbonDay, lisbonToDate } from './time'

// ── Configuração (Vercel → Environment Variables; nunca NEXT_PUBLIC_) ──────────────
const clean = (v: string | undefined) => (v ?? '').trim().replace(/^["']+|["']+$/g, '').trim()
const CLIENT_ID = clean(process.env.GOOGLE_CLIENT_ID)
const CLIENT_SECRET = clean(process.env.GOOGLE_CLIENT_SECRET)
const TOKEN_KEY = clean(process.env.CALENDAR_TOKEN_KEY)
export const isGoogleConfigured = isAdminConfigured
  && CLIENT_ID.endsWith('.apps.googleusercontent.com') && CLIENT_SECRET.length >= 10 && TOKEN_KEY.length >= 32
// Endereço público para os avisos de alterações do Google (só em produção, em https)
const SITE = (process.env.SITE_URL || 'https://www.oliveiralegal.com').replace(/\/$/, '')
const SCOPE = 'openid email https://www.googleapis.com/auth/calendar.events'
const API = 'https://www.googleapis.com/calendar/v3'
const SOURCE = 'oliveira-legal'

export const callbackPath = '/backoffice/calendario/google/callback'

// ── Cifra do token e assinatura do pedido de ligação ───────────────────────────────
const key = (purpose: string) => createHash('sha256').update(`${purpose}|${TOKEN_KEY}`).digest()
const b64u = (b: Buffer) => b.toString('base64url')

export function encrypt(text: string): string {
  const iv = randomBytes(12)
  const c = createCipheriv('aes-256-gcm', key('token'), iv)
  const ct = Buffer.concat([c.update(text, 'utf8'), c.final()])
  return `v1.${b64u(Buffer.concat([iv, c.getAuthTag(), ct]))}`
}
function decrypt(blob: string): string {
  if (!blob.startsWith('v1.')) throw new Error('token inválido')
  const raw = Buffer.from(blob.slice(3), 'base64url')
  const d = createDecipheriv('aes-256-gcm', key('token'), raw.subarray(0, 12))
  d.setAuthTag(raw.subarray(12, 28))
  return Buffer.concat([d.update(raw.subarray(28)), d.final()]).toString('utf8')
}

export function signState(payload: { u: string; n: string }): string {
  const body = b64u(Buffer.from(JSON.stringify({ ...payload, t: Date.now() })))
  return `${body}.${b64u(createHmac('sha256', key('state')).update(body).digest())}`
}
export function readState(state: string): { u: string; n: string } | null {
  const [body, sig] = state.split('.')
  if (!body || !sig) return null
  const want = createHmac('sha256', key('state')).update(body).digest()
  const got = Buffer.from(sig, 'base64url')
  if (got.length !== want.length || !timingSafeEqual(got, want)) return null
  try {
    const p = JSON.parse(Buffer.from(body, 'base64url').toString('utf8'))
    if (typeof p.u !== 'string' || typeof p.n !== 'string' || Date.now() - p.t > 10 * 60_000) return null
    return { u: p.u, n: p.n }
  } catch { return null }
}

export function authUrl(origin: string, state: string): string {
  const q = new URLSearchParams({
    client_id: CLIENT_ID, redirect_uri: origin + callbackPath, response_type: 'code', scope: SCOPE,
    access_type: 'offline', prompt: 'consent', include_granted_scopes: 'true', state,
  })
  return `https://accounts.google.com/o/oauth2/v2/auth?${q}`
}

// ── Base de dados (servidor) ───────────────────────────────────────────────────────
const db = () => createAdminClient()

type Account = {
  user_id: string; google_email: string | null; refresh_token_enc: string; calendar_id: string
  channel_id: string | null; channel_resource_id: string | null; channel_token: string | null; channel_expires_at: string | null
  last_synced_at: string | null; sync_started_at: string | null
}
async function account(userId: string): Promise<Account | null> {
  const { data, error } = await db().from('google_accounts').select('*').eq('user_id', userId).maybeSingle()
  if (error) throw new Error(`google_accounts: ${error.message}`)
  return data as Account | null
}

// ── Pedidos ao Google ──────────────────────────────────────────────────────────────
class GoogleError extends Error {
  constructor(message: string, public status: number) { super(message) }
}
const tokens = new Map<string, { token: string; exp: number }>()

async function accessToken(acc: Account): Promise<string> {
  const c = tokens.get(acc.user_id)
  if (c && c.exp > Date.now() + 60_000) return c.token
  const r = await fetch('https://oauth2.googleapis.com/token', {
    method: 'POST', headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
    body: new URLSearchParams({ client_id: CLIENT_ID, client_secret: CLIENT_SECRET, grant_type: 'refresh_token', refresh_token: decrypt(acc.refresh_token_enc) }),
  })
  const j = await r.json().catch(() => ({}))
  if (!r.ok || !j.access_token) {
    const expired = j.error === 'invalid_grant'
    await db().from('google_accounts').update({ last_error: expired ? 'A autorização do Google expirou ou foi retirada. Volte a ligar o calendário.' : 'Não foi possível contactar o Google.' }).eq('user_id', acc.user_id)
    throw new GoogleError(`token: ${j.error ?? r.status}`, expired ? 401 : r.status)
  }
  tokens.set(acc.user_id, { token: j.access_token, exp: Date.now() + (j.expires_in ?? 3600) * 1000 })
  return j.access_token
}

async function gapi<T = any>(acc: Account, method: string, path: string, opts: { query?: Record<string, string>; body?: unknown } = {}): Promise<T> {
  const url = `${API}${path}${opts.query ? `?${new URLSearchParams(opts.query)}` : ''}`
  const r = await fetch(url, {
    method,
    headers: { Authorization: `Bearer ${await accessToken(acc)}`, ...(opts.body ? { 'Content-Type': 'application/json' } : {}) },
    body: opts.body ? JSON.stringify(opts.body) : undefined,
  })
  if (r.status === 204) return undefined as T
  const j = await r.json().catch(() => ({}))
  if (!r.ok) throw new GoogleError(`${method} ${path}: ${r.status} ${j?.error?.message ?? ''}`, r.status)
  return j as T
}
const gone = (e: unknown) => e instanceof GoogleError && (e.status === 404 || e.status === 410)
const cal = (acc: Account) => `/calendars/${encodeURIComponent(acc.calendar_id)}`

// ── Ligar e desligar ───────────────────────────────────────────────────────────────
// Troca o código do Google pelo token e guarda a ligação (token cifrado). Devolve o e-mail Google.
export async function connect(userId: string, code: string, origin: string): Promise<string> {
  const r = await fetch('https://oauth2.googleapis.com/token', {
    method: 'POST', headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
    body: new URLSearchParams({ code, client_id: CLIENT_ID, client_secret: CLIENT_SECRET, redirect_uri: origin + callbackPath, grant_type: 'authorization_code' }),
  })
  const j = await r.json().catch(() => ({}))
  if (!r.ok || !j.refresh_token) throw new Error(j.error_description || j.error || 'O Google não devolveu a autorização.')
  if (!String(j.scope ?? '').includes('calendar.events')) throw new Error('É preciso autorizar o acesso ao calendário.')
  let email: string | null = null
  try { email = JSON.parse(Buffer.from(String(j.id_token).split('.')[1], 'base64url').toString('utf8')).email ?? null } catch {}

  const old = await account(userId)
  if (old) await stopWatch(old).catch(() => {})
  const { error } = await db().from('google_accounts').upsert({
    user_id: userId, google_email: email, refresh_token_enc: encrypt(j.refresh_token), calendar_id: 'primary',
    channel_id: null, channel_resource_id: null, channel_token: null, channel_expires_at: null,
    last_synced_at: null, sync_started_at: null, last_error: null, connected_at: new Date().toISOString(),
  })
  if (error) throw new Error(`google_accounts: ${error.message}`)
  tokens.set(userId, { token: j.access_token, exp: Date.now() + (j.expires_in ?? 3600) * 1000 })
  await sync(userId, { force: true })
  await watch(userId).catch(e => console.error('[google watch]', e))
  return email ?? ''
}

// Desliga: retira do Google as cópias dos bloqueios e marcações da app (as consultas pagas ficam lá),
// apaga os eventos importados e esquece o token
export async function disconnect(userId: string): Promise<void> {
  const acc = await account(userId)
  if (!acc) return
  const admin = db()
  try {
    const { data: evs } = await admin.from('calendar_events').select('id, google_event_id').eq('google_owner_id', userId).not('google_event_id', 'is', null).limit(300)
    for (const e of evs ?? []) await gapi(acc, 'DELETE', `${cal(acc)}/events/${encodeURIComponent(e.google_event_id)}`).catch(() => {})
    await stopWatch(acc).catch(() => {})
    await fetch(`https://oauth2.googleapis.com/revoke?token=${encodeURIComponent(decrypt(acc.refresh_token_enc))}`, { method: 'POST' }).catch(() => {})
  } catch (e) { console.error('[google desligar]', e) }
  await admin.from('calendar_events').update({ google_event_id: null, google_owner_id: null, google_dirty: true, google_synced_at: new Date().toISOString() }).eq('google_owner_id', userId)
  await admin.from('google_events').delete().eq('user_id', userId)
  await admin.from('google_accounts').delete().eq('user_id', userId)
  tokens.delete(userId)
}

// Apaga do Google a cópia de um evento da app (antes de o apagar na app). Nunca lança erro.
export async function deleteGoogleCopy(googleOwnerId: string | null, googleEventId: string | null): Promise<void> {
  if (!isGoogleConfigured || !googleOwnerId || !googleEventId) return
  try {
    const acc = await account(googleOwnerId)
    if (acc) await gapi(acc, 'DELETE', `${cal(acc)}/events/${encodeURIComponent(googleEventId)}`).catch(err => { if (!gone(err)) throw err })
  } catch (e) { console.error('[google apagar]', e) }
}

// ── Avisos de alterações (push) ────────────────────────────────────────────────────
export const canWatch = () => SITE.startsWith('https://') && !/localhost|127\.0\.0\.1/.test(SITE)

export async function watch(userId: string): Promise<void> {
  const acc = await account(userId)
  if (!acc || !canWatch()) return
  if (acc.channel_id) await stopWatch(acc).catch(() => {})
  const id = randomUUID(), token = b64u(randomBytes(24))
  const ch = await gapi<{ resourceId: string; expiration?: string }>(acc, 'POST', `${cal(acc)}/events/watch`, {
    body: { id, type: 'web_hook', address: `${SITE}/api/google/calendario`, token, params: { ttl: String(7 * 24 * 3600) } },
  })
  await db().from('google_accounts').update({
    channel_id: id, channel_resource_id: ch.resourceId, channel_token: token,
    channel_expires_at: ch.expiration ? new Date(Number(ch.expiration)).toISOString() : null,
  }).eq('user_id', userId)
}

async function stopWatch(acc: Account) {
  if (!acc.channel_id || !acc.channel_resource_id) return
  await gapi(acc, 'POST', '/channels/stop', { body: { id: acc.channel_id, resourceId: acc.channel_resource_id } }).catch(() => {})
  await db().from('google_accounts').update({ channel_id: null, channel_resource_id: null, channel_token: null, channel_expires_at: null }).eq('user_id', acc.user_id)
}

// Aviso do Google: confirma o canal e o segredo antes de sincronizar
export async function userForChannel(channelId: string, token: string): Promise<string | null> {
  const { data } = await db().from('google_accounts').select('user_id, channel_token').eq('channel_id', channelId).maybeSingle()
  if (!data?.channel_token) return null
  const a = Buffer.from(data.channel_token), b = Buffer.from(token)
  return a.length === b.length && timingSafeEqual(a, b) ? data.user_id : null
}

// ── Conversão de eventos ───────────────────────────────────────────────────────────
type AppEvent = {
  id: string; owner_id: string; kind: 'bloqueio' | 'marcacao'; title: string; location: string | null
  starts_at: string; ends_at: string; all_day: boolean
  google_event_id: string | null; google_owner_id: string | null; google_synced_at: string | null; google_dirty: boolean
}
type GEvent = {
  id: string; status?: string; summary?: string; location?: string; htmlLink?: string; updated?: string; transparency?: string
  start?: { date?: string; dateTime?: string }; end?: { date?: string; dateTime?: string }
  attendees?: { self?: boolean; responseStatus?: string }[]
  extendedProperties?: { private?: Record<string, string> }
}

const times = (startsAt: string, endsAt: string, allDay: boolean) => allDay
  ? { start: { date: lisbonDay(startsAt) }, end: { date: lisbonDay(endsAt) } }
  : { start: { dateTime: new Date(startsAt).toISOString(), timeZone: TZ }, end: { dateTime: new Date(endsAt).toISOString(), timeZone: TZ } }

const appEventBody = (e: AppEvent) => ({
  summary: e.title,
  location: e.location ?? undefined,
  description: `${e.kind === 'bloqueio' ? 'Bloqueio' : 'Marcação'} criado no calendário do backoffice Oliveira Legal.`,
  transparency: 'opaque',
  status: 'confirmed',
  ...times(e.starts_at, e.ends_at, e.all_day),
  extendedProperties: { private: { olSource: SOURCE, olId: e.id } },
})

type BookingRow = {
  id: string; reference: string; name: string; mode: 'presencial' | 'online' | null; status: string
  starts_at: string; ends_at: string; address: string | null; google_event_id: string | null; google_owner_id: string | null; remove: boolean
}
// Só o essencial: tipo de consulta e nome do cliente (sem assunto nem notas)
const bookingBody = (b: BookingRow) => ({
  summary: `Consulta ${b.mode === 'online' ? 'online' : 'presencial'} · ${b.name}${b.status === 'conflito' ? ' (reagendar)' : ''}`,
  location: b.mode === 'presencial' ? b.address ?? undefined : undefined,
  description: `Marcação ${b.reference}, feita no site. Detalhes no backoffice: ${SITE}/backoffice/agendamentos`,
  transparency: 'opaque',
  status: 'confirmed',
  ...times(b.starts_at, b.ends_at, false),
  extendedProperties: { private: { olSource: SOURCE, olBooking: b.id } },
})

function fromGoogle(g: GEvent) {
  const allDay = !!g.start?.date
  const starts = allDay ? lisbonToDate(g.start!.date!) : new Date(g.start?.dateTime ?? '')
  const ends = allDay ? lisbonToDate(g.end?.date ?? g.start!.date!) : new Date(g.end?.dateTime ?? g.start?.dateTime ?? '')
  if (Number.isNaN(starts.getTime()) || Number.isNaN(ends.getTime())) return null
  return { starts_at: starts.toISOString(), ends_at: (ends > starts ? ends : new Date(starts.getTime() + 60_000)).toISOString(), all_day: allDay }
}

// ── Sincronização ──────────────────────────────────────────────────────────────────
// Envia ao Google o que mudou na app (bloqueios, marcações manuais e consultas pagas do dono da agenda)
async function push(acc: Account): Promise<void> {
  const admin = db(), userId = acc.user_id, now = () => new Date().toISOString()
  const since = new Date(Date.now() - 30 * 864e5).toISOString()

  // Eventos que passaram para outra pessoa: sai do meu Google
  const { data: moved } = await admin.from('calendar_events').select('id, google_event_id')
    .eq('google_owner_id', userId).neq('owner_id', userId).limit(200)
  for (const e of moved ?? []) {
    await gapi(acc, 'DELETE', `${cal(acc)}/events/${encodeURIComponent(e.google_event_id)}`).catch(err => { if (!gone(err)) throw err })
    await admin.from('calendar_events').update({ google_event_id: null, google_owner_id: null, google_dirty: true, google_synced_at: now() }).eq('id', e.id)
  }

  const { data: evs, error } = await admin.from('calendar_events')
    .select('id, owner_id, kind, title, location, starts_at, ends_at, all_day, google_event_id, google_owner_id, google_synced_at, google_dirty')
    .eq('owner_id', userId).gte('ends_at', since)
    .or(`google_dirty.eq.true,google_event_id.is.null,google_owner_id.is.null,google_owner_id.neq.${userId}`)
    .order('starts_at').limit(200)
  if (error) throw new Error(`calendar_events: ${error.message}`)
  for (const e of (evs ?? []) as AppEvent[]) {
    let gid: string | null = e.google_owner_id === userId ? e.google_event_id : null
    if (gid) {
      try { await gapi(acc, 'PATCH', `${cal(acc)}/events/${encodeURIComponent(gid)}`, { body: appEventBody(e) }) }
      catch (err) { if (!gone(err)) throw err; gid = null }
    }
    if (!gid) gid = (await gapi<GEvent>(acc, 'POST', `${cal(acc)}/events`, { body: appEventBody(e) })).id
    await admin.from('calendar_events').update({ google_event_id: gid, google_owner_id: userId, google_dirty: false, google_synced_at: now() }).eq('id', e.id)
  }

  const { data: bks, error: bErr } = await admin.rpc('calendar_bookings_to_sync', { p_owner: userId })
  if (bErr) throw new Error(`calendar_bookings_to_sync: ${bErr.message}`)
  for (const b of (bks ?? []) as BookingRow[]) {
    if (b.remove) {
      if (b.google_event_id) await gapi(acc, 'DELETE', `${cal(acc)}/events/${encodeURIComponent(b.google_event_id)}`).catch(err => { if (!gone(err)) throw err })
      await admin.rpc('calendar_booking_set_google', { p_id: b.id, p_event: null, p_owner: null })
      continue
    }
    let gid: string | null = b.google_owner_id === userId ? b.google_event_id : null
    if (gid) {
      try { await gapi(acc, 'PATCH', `${cal(acc)}/events/${encodeURIComponent(gid)}`, { body: bookingBody(b) }) }
      catch (err) { if (!gone(err)) throw err; gid = null }
    }
    if (!gid) gid = (await gapi<GEvent>(acc, 'POST', `${cal(acc)}/events`, { body: bookingBody(b) })).id
    await admin.rpc('calendar_booking_set_google', { p_id: b.id, p_event: gid, p_owner: userId })
  }
}

// Traz do Google: eventos próprios (para o calendário e para as vagas) e alterações a eventos da app
async function pull(acc: Account): Promise<void> {
  const admin = db(), userId = acc.user_id, runStart = new Date().toISOString()
  const timeMin = new Date(Date.now() - 35 * 864e5).toISOString()
  const timeMax = new Date(Date.now() + 200 * 864e5).toISOString()
  const items: GEvent[] = []
  let pageToken: string | undefined
  for (let page = 0; page < 12; page++) {
    const r = await gapi<{ items?: GEvent[]; nextPageToken?: string }>(acc, 'GET', `${cal(acc)}/events`, {
      query: { singleEvents: 'true', showDeleted: 'false', maxResults: '250', timeMin, timeMax, ...(pageToken ? { pageToken } : {}) },
    })
    items.push(...(r.items ?? []))
    pageToken = r.nextPageToken
    if (!pageToken) break
  }
  if (pageToken) throw new Error('Demasiados eventos no Google para sincronizar de uma vez.')

  // Eventos da app que estão (ou estavam) neste Google, dentro da janela
  const { data: mine } = await admin.from('calendar_events')
    .select('id, owner_id, kind, title, location, starts_at, ends_at, all_day, google_event_id, google_owner_id, google_synced_at, google_dirty')
    .eq('google_owner_id', userId).not('google_event_id', 'is', null).lt('starts_at', timeMax).gt('ends_at', timeMin).limit(1000)
  const byGid = new Map(((mine ?? []) as AppEvent[]).map(e => [e.google_event_id!, e]))
  const seen = new Set<string>()
  const imported: Record<string, unknown>[] = []

  for (const g of items) {
    if (g.status === 'cancelled') continue
    const priv = g.extendedProperties?.private ?? {}
    if (priv.olSource === SOURCE && priv.olBooking) continue // consulta: já aparece pelas marcações
    if (priv.olSource === SOURCE && priv.olId) {
      seen.add(g.id)
      let e = byGid.get(g.id)
      if (!e) {
        // Cópia de um evento da app sem ligação (p. ex. depois de voltar a ligar): religa, ou apaga se já não existe
        const { data: orig } = await admin.from('calendar_events')
          .select('id, owner_id, kind, title, location, starts_at, ends_at, all_day, google_event_id, google_owner_id, google_synced_at, google_dirty')
          .eq('id', priv.olId).maybeSingle()
        if (!orig || orig.owner_id !== userId || (orig.google_event_id && orig.google_event_id !== g.id)) {
          await gapi(acc, 'DELETE', `${cal(acc)}/events/${encodeURIComponent(g.id)}`).catch(err => { if (!gone(err)) throw err })
          continue
        }
        await admin.from('calendar_events').update({ google_event_id: g.id, google_owner_id: userId, google_dirty: true, google_synced_at: new Date().toISOString() }).eq('id', orig.id)
        continue
      }
      // Alterado no Google depois do último envio (e sem alterações por enviar na app): a app acompanha
      const updated = g.updated ? Date.parse(g.updated) : 0
      if (!e.google_dirty && e.google_synced_at && updated > Date.parse(e.google_synced_at) + 2000) {
        const t = fromGoogle(g)
        if (t) await admin.from('calendar_events').update({
          title: (g.summary ?? '').trim().slice(0, 160) || e.title, location: g.location?.slice(0, 300) ?? null, ...t,
          google_dirty: false, google_synced_at: new Date().toISOString(),
        }).eq('id', e.id)
      }
      continue
    }
    const t = fromGoogle(g)
    if (!t) continue
    const declined = g.attendees?.some(a => a.self && a.responseStatus === 'declined')
    imported.push({
      user_id: userId, google_id: g.id, title: (g.summary ?? '').slice(0, 300) || '(Sem título)', location: g.location?.slice(0, 300) ?? null,
      ...t, busy: g.transparency !== 'transparent' && !declined, html_link: g.htmlLink ?? null, synced_at: runStart,
    })
  }

  // Apagados no Google: saem também da app
  for (const [gid, e] of byGid) {
    if (!seen.has(gid)) await admin.from('calendar_events').delete().eq('id', e.id).eq('google_event_id', gid)
  }

  for (let i = 0; i < imported.length; i += 200) {
    const { error } = await admin.from('google_events').upsert(imported.slice(i, i + 200), { onConflict: 'user_id,google_id' })
    if (error) throw new Error(`google_events: ${error.message}`)
  }
  await admin.from('google_events').delete().eq('user_id', userId).lt('synced_at', runStart)
}

// Sincroniza nos dois sentidos. Uma de cada vez por pessoa; nunca lança erro (fica registado na ligação).
export async function sync(userId: string, opts: { force?: boolean } = {}): Promise<boolean> {
  if (!isGoogleConfigured) return false
  const admin = db()
  const stale = new Date(Date.now() - 90_000).toISOString()
  const { data: lease } = await admin.from('google_accounts').update({ sync_started_at: new Date().toISOString() })
    .eq('user_id', userId).or(`sync_started_at.is.null,sync_started_at.lt."${stale}"`).select('*').maybeSingle()
  if (!lease) return false
  const acc = lease as Account
  try {
    if (opts.force) { await pull(acc); await push(acc) } // ao ligar: primeiro religa cópias já existentes
    else { await push(acc); await pull(acc) }
    await admin.from('google_accounts').update({ last_synced_at: new Date().toISOString(), last_error: null, sync_started_at: null }).eq('user_id', userId)
    return true
  } catch (e) {
    console.error('[google sync]', userId, e)
    const msg = e instanceof GoogleError && e.status === 401 ? 'A autorização do Google expirou. Volte a ligar o calendário.' : 'A última sincronização com o Google falhou. Tenta de novo automaticamente.'
    await admin.from('google_accounts').update({ sync_started_at: null, last_error: msg }).eq('user_id', userId)
    return false
  }
}

// Sincroniza se a última vez foi há mais de `maxAgeMs` (usado ao abrir o calendário e ao mostrar vagas)
export async function syncIfStale(userId: string | null | undefined, maxAgeMs: number): Promise<void> {
  if (!isGoogleConfigured || !userId) return
  try {
    const { data } = await db().from('google_accounts').select('last_synced_at').eq('user_id', userId).maybeSingle()
    if (!data) return
    if (data.last_synced_at && Date.now() - Date.parse(data.last_synced_at) < maxAgeMs) return
    await sync(userId)
  } catch (e) { console.error('[google sync]', e) }
}

// Depois de uma alteração na app: envia já (sem esperar pela próxima sincronização)
export async function pushSoon(userIds: (string | null | undefined)[]): Promise<void> {
  if (!isGoogleConfigured) return
  const ids = [...new Set(userIds.filter((x): x is string => !!x))]
  if (!ids.length) return
  const { data } = await db().from('google_accounts').select('user_id').in('user_id', ids)
  await Promise.all((data ?? []).map(a => sync(a.user_id)))
}

// Consultas: o dono da agenda recebe-as no Google
export async function pushAgendaOwner(): Promise<void> {
  if (!isGoogleConfigured) return
  try {
    const { data } = await db().rpc('calendar_agenda_owner')
    if (data) await pushSoon([data as string])
  } catch (e) { console.error('[google consultas]', e) }
}

// Tarefa diária: renova os avisos do Google e sincroniza todas as ligações
export async function dailyMaintenance(): Promise<{ accounts: number; ok: number }> {
  if (!isGoogleConfigured) return { accounts: 0, ok: 0 }
  const { data } = await db().from('google_accounts').select('user_id, channel_expires_at')
  let ok = 0
  for (const a of data ?? []) {
    if (await sync(a.user_id)) ok++
    if (!a.channel_expires_at || Date.parse(a.channel_expires_at) < Date.now() + 2 * 864e5) await watch(a.user_id).catch(e => console.error('[google watch]', e))
  }
  return { accounts: data?.length ?? 0, ok }
}
