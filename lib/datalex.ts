import 'server-only'

// Cliente da API v2 do dataLEX (https://developers.datalex.pt). Só corre no servidor.
// A API exige o plano Premium e a funcionalidade "API" ativa nas definições da conta dataLEX.
const API = 'https://api.datalex.pt/v2'

export class DatalexError extends Error {
  constructor(message: string, readonly code: string, readonly status: number) { super(message) }
  get expired() { return this.code === 'E2010' || this.code === 'E2011' }
  get rateLimited() { return this.status === 429 }
}

// Mensagens em português para os erros mais prováveis
const MESSAGES: Record<string, string> = {
  E2001: 'O dataLEX está em manutenção. Tente mais tarde.',
  E2002: 'API key ou password da API inválidas.',
  E2003: 'A API do dataLEX só está disponível no plano Premium.',
  E2004: 'A conta dataLEX está inativa.',
  E2005: 'A API está desligada nesta conta dataLEX. Ative-a nas definições da conta.',
  E2006: 'O dataLEX só aceita pedidos de IPs autorizados. Desative a lista de IPs nas definições da API do dataLEX durante a importação.',
  E2007: 'O utilizador dataLEX está inativo.',
  E2008: 'A licença do utilizador dataLEX expirou.',
  E2010: 'A ligação ao dataLEX expirou. Volte a ligar.',
  E2011: 'A ligação ao dataLEX expirou. Volte a ligar.',
}

async function call(method: 'GET' | 'DELETE', path: string, params: Record<string, string | number | undefined>, token?: string) {
  const url = new URL(API + path)
  for (const [k, v] of Object.entries(params)) if (v !== undefined && v !== '') url.searchParams.set(k, String(v))
  let res: Response
  try {
    res = await fetch(url, {
      method,
      headers: { Accept: 'application/json', ...(token ? { Authorization: `Bearer ${token}` } : {}) },
      cache: 'no-store',
      signal: AbortSignal.timeout(25_000),
    })
  } catch {
    throw new DatalexError('Não foi possível contactar o dataLEX. Tente de novo.', 'NET', 0)
  }
  let body: any = null
  try { body = await res.json() } catch { /* corpo vazio ou não-JSON */ }
  const code = typeof body?.error_code === 'string' && body.error_code ? body.error_code.slice(0, 5) : ''
  if (res.status === 429) throw new DatalexError('Limite de pedidos do dataLEX atingido.', 'RATE', 429)
  if (!res.ok || code) {
    throw new DatalexError(MESSAGES[code] ?? `O dataLEX recusou o pedido (${code || res.status}).`, code || String(res.status), res.status)
  }
  return body
}

export type DatalexToken = { token: string; expiresAt: string | null; userName: string | null }

// As credenciais da API seguem só para o dataLEX e não são guardadas em lado nenhum.
export async function getAccessToken(apiKey: string, apiPassword: string): Promise<DatalexToken> {
  const b = await call('GET', '/auth/getAccessToken', { api_key: apiKey, api_password: apiPassword })
  const token = typeof b?.access_token === 'string' ? b.access_token : ''
  if (!token) throw new DatalexError('O dataLEX não devolveu um token de acesso.', 'NOTOKEN', 200)
  return { token, expiresAt: b.expires_at ?? null, userName: b.issued_by_user_name ?? null }
}

export async function revokeAccessToken(token: string) {
  try { await call('DELETE', '/auth/revokeAccessToken', { access_token: token }, token) } catch { /* já expirado: não faz mal */ }
}

export type Page<T = Record<string, unknown>> = { items: T[]; page: number; lastPage: number; total: number | null }

// As listas vêm com o cabeçalho (results, current_page, last_page…) e os registos num array.
// O nome do array não está documentado: usa o primeiro array de objetos que encontrar.
function toPage(b: any, page: number): Page {
  let items: any[] = []
  if (Array.isArray(b)) items = b
  else if (b && typeof b === 'object') {
    for (const k of ['response', 'data', 'items', 'records', 'list']) if (Array.isArray(b[k])) { items = b[k]; break }
    if (!items.length) {
      const arr = Object.values(b).find(v => Array.isArray(v) && (v.length === 0 || typeof v[0] === 'object'))
      if (Array.isArray(arr)) items = arr
    }
  }
  const n = (v: unknown) => (v === null || v === undefined || v === '' || isNaN(Number(v)) ? null : Number(v))
  items = items.filter(i => i && typeof i === 'object')
  return {
    items,
    page: n(b?.current_page) ?? page,
    // Sem last_page: continua enquanto vierem registos
    lastPage: Math.max(1, n(b?.last_page) ?? (items.length ? page + 1 : page)),
    total: n(b?.results),
  }
}

export type Source = 'clients' | 'matters' | 'tasks'
const LIST: Record<Source | 'users', string> = {
  users: '/users/getUsers',
  clients: '/clients/getClients',
  matters: '/matters/getMatters',
  tasks: '/tasks/getTasks',
}

export async function listPage(token: string, source: Source | 'users', page = 1): Promise<Page> {
  const params: Record<string, string | number | undefined> = { page }
  if (source === 'tasks') params.sort_direction = 'asc'
  return toPage(await call('GET', LIST[source], params, token), page)
}
