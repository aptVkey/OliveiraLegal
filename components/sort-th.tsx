import Link from 'next/link'

// Cabeçalho de coluna ordenável: 1.º clique ordena por esta coluna (crescente), 2.º inverte
export function SortTh({ col, children, sort, dir, href, className, title, primary }: {
  col: string; children: React.ReactNode; sort: string; dir: 'asc' | 'desc'
  href: (sort: string, dir: 'asc' | 'desc') => string
  className?: string; title?: string; primary?: boolean
}) {
  const active = sort === col
  const next = active && dir === 'asc' ? 'desc' : 'asc'
  return (
    <th className={className} title={title} data-primary={primary || undefined}
      data-label={typeof children === 'string' ? children : undefined}
      aria-sort={active ? (dir === 'asc' ? 'ascending' : 'descending') : undefined}>
      <Link className={`th-sort${active ? ' is-active' : ''}`} href={href(col, next)} scroll={false}>
        {children}<span className="th-sort__arrow" aria-hidden="true">{active ? (dir === 'asc' ? '↑' : '↓') : '↕'}</span>
      </Link>
    </th>
  )
}
