import Link from 'next/link'
import { DEFAULT_SIZE, PAGE_SIZES, type PageInfo } from '@/lib/paging'

// Barra de paginação: "1–25 de 340", páginas e registos por página (25, 50, 100, 500)
export function Pagination({ info, path, params, label = 'registos' }: {
  info: PageInfo
  path: string
  /** Parâmetros atuais da lista (filtros, pesquisa, ordem), sem pagina/por */
  params: Record<string, string | undefined | null>
  label?: string
}) {
  const { page, size, total, pages } = info
  if (total <= PAGE_SIZES[0]) return null
  const href = (p: number, s = size) => {
    const q = new URLSearchParams()
    for (const [k, v] of Object.entries(params)) if (v) q.set(k, v)
    if (s !== DEFAULT_SIZE) q.set('por', String(s))
    if (p > 1) q.set('pagina', String(p))
    const qs = q.toString()
    return `${path}${qs ? `?${qs}` : ''}`
  }
  const first = (page - 1) * size + 1, last = Math.min(page * size, total)

  // Páginas à volta da atual, com reticências
  const nums: (number | '…')[] = []
  for (let n = 1; n <= pages; n++) {
    if (n === 1 || n === pages || Math.abs(n - page) <= 1) nums.push(n)
    else if (nums[nums.length - 1] !== '…') nums.push('…')
  }

  return (
    <nav className="pager" aria-label="Paginação">
      <p className="pager__info small muted">{first}–{last} de {total.toLocaleString('pt-PT')} {label}</p>
      {pages > 1 && (
        <div className="pager__pages">
          {page > 1 ? <Link className="pager__btn pager__btn--arrow" href={href(page - 1)} scroll={false} aria-label="Página anterior">‹</Link>
            : <span className="pager__btn pager__btn--arrow is-disabled" aria-hidden="true">‹</span>}
          {nums.map((n, i) => n === '…'
            ? <span key={`e${i}`} className="pager__gap" aria-hidden="true">…</span>
            : <Link key={n} className="pager__btn" href={href(n)} scroll={false} aria-current={n === page ? 'page' : undefined} aria-label={`Página ${n}`}>{n}</Link>)}
          {page < pages ? <Link className="pager__btn pager__btn--arrow" href={href(page + 1)} scroll={false} aria-label="Página seguinte">›</Link>
            : <span className="pager__btn pager__btn--arrow is-disabled" aria-hidden="true">›</span>}
        </div>
      )}
      <div className="pager__sizes">
        <span className="small muted">Por página</span>
        <span className="tabs tabs--sm">
          {PAGE_SIZES.map(s => <Link key={s} href={href(1, s)} scroll={false} aria-current={s === size ? 'page' : undefined}>{s}</Link>)}
        </span>
      </div>
    </nav>
  )
}
