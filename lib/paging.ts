// Paginação das listas do backoffice: ?pagina=N&por=25|50|100|500
export const PAGE_SIZES = [25, 50, 100, 500] as const
export const DEFAULT_SIZE = 25

export type Paging = { page: number; size: number; from: number; to: number }

export function paging(sp: { pagina?: string; por?: string }): Paging {
  const size = (PAGE_SIZES as readonly number[]).includes(Number(sp.por)) ? Number(sp.por) : DEFAULT_SIZE
  const page = Math.max(1, Math.min(100_000, Math.trunc(Number(sp.pagina)) || 1))
  return { page, size, from: (page - 1) * size, to: page * size - 1 }
}

export type PageInfo = { page: number; size: number; total: number; pages: number }

// Página já ajustada ao total (uma página que deixou de existir mostra a última)
export function pageInfo(p: Paging, total: number): PageInfo {
  const pages = Math.max(1, Math.ceil(total / p.size))
  return { page: Math.min(p.page, pages), size: p.size, total, pages }
}

// Corta uma lista já filtrada e ordenada em memória
export function slicePage<T>(rows: T[], p: Paging): { rows: T[]; info: PageInfo } {
  const info = pageInfo(p, rows.length)
  const start = (info.page - 1) * info.size
  return { rows: rows.slice(start, start + info.size), info }
}

// O Supabase devolve no máximo 1000 linhas por pedido: lê em blocos até ao fim.
// `make` tem de criar um pedido novo a cada chamada, com ordem estável.
export async function fetchAll<T>(make: (from: number, to: number) => PromiseLike<{ data: T[] | null; error: unknown }>, step = 1000): Promise<T[]> {
  const out: T[] = []
  for (let from = 0; from < 200_000; from += step) {
    const { data, error } = await make(from, from + step - 1)
    if (error) { console.error('[fetchAll]', error); break }
    out.push(...(data ?? []))
    if (!data || data.length < step) break
  }
  return out
}
