import 'server-only'
import { SITE } from './render'
import { isLang, pathOf } from './i18n'

// IndexNow: avisa o Bing (e, através dele, o Copilot e a pesquisa do ChatGPT), o Yandex e outros motores
// de que uma página foi publicada, alterada ou retirada. O Google não usa IndexNow.
// A chave não é secreta: tem de estar publicada em /<chave>.txt (ficheiro em public/).
export const INDEXNOW_KEY = 'd4bf1e4087b846a2095f0971756ac1d2'

export const pageUrl = (p: { kind: string; slug: string; lang?: string | null }) =>
  `${SITE}${pathOf(p.kind, p.slug, isLang(p.lang) ? p.lang : 'pt')}`

// Só em produção; nunca bloqueia nem falha a gravação no backoffice.
export async function notifyIndexNow(urls: string[]): Promise<void> {
  if (process.env.VERCEL_ENV !== 'production' || !urls.length) return
  try {
    const res = await fetch('https://api.indexnow.org/indexnow', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json; charset=utf-8' },
      body: JSON.stringify({ host: new URL(SITE).host, key: INDEXNOW_KEY, keyLocation: `${SITE}/${INDEXNOW_KEY}.txt`, urlList: [...new Set(urls)] }),
      signal: AbortSignal.timeout(5000),
    })
    if (!res.ok && res.status !== 202) console.error('[indexnow]', res.status, await res.text().catch(() => ''))
  } catch (e) {
    console.error('[indexnow]', e)
  }
}
