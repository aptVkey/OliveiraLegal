import type { Metadata } from 'next'
import Link from 'next/link'
import { redirect } from 'next/navigation'
import { requireMember } from '@/lib/auth'
import { createClient } from '@/lib/supabase/server'
import { fmtDateTime } from '@/lib/format'
import { Badge, Empty, PageHead } from '@/components/ui'
import { LiveSearch } from '@/components/live-search'
import { FilterSelect } from '@/components/filter-select'
import { LANG_NAME, LANGS, isLang, pathOf } from '@/lib/site-pages/i18n'
import { Pagination } from '@/components/pagination'
import { fetchAll, paging, slicePage } from '@/lib/paging'
import { categoryOptions, filterPages, isFiltered, REVIEW_OPTIONS, reviewState, topicLabel, type PageFilters } from '@/lib/site-pages/admin-filters'
import { fmtDate } from '@/lib/format'

export const metadata: Metadata = { title: 'Páginas do site' }

const KIND: Record<string, string> = { servico: 'Serviço', servico_cidade: 'Serviço + cidade', cidade: 'Cidade', guia: 'Guia' }

export default async function SitePages({ searchParams }: { searchParams: Promise<PageFilters & { apagada?: string; pagina?: string; por?: string }> }) {
  const me = await requireMember()
  if (me.role !== 'socio') redirect('/backoffice')
  const sp = await searchParams
  const db = await createClient()
  // Todas as páginas (em blocos de 1000), filtradas e paginadas em memória
  const all = await fetchAll((from, to) => db.from('site_pages')
    .select('id, slug, kind, city, nav_label, title, status, updated_at, published_at, topic, lang, reviewed_at, legal_basis')
    .order('lang').order('kind').order('sort').order('nav_label').order('id').range(from, to))
  const categories = categoryOptions(all)
  const matches = filterPages(all, sp)
  const filtered = isFiltered(sp)
  const { rows, info } = slicePage(matches, paging(sp))

  return (
    <>
      <PageHead eyebrow="Crescimento" title="Páginas do site"
        desc="Páginas de serviço e guias para o Google. Um rascunho só é visível para a equipa; ao publicar, entra no site e no sitemap."
        actions={<Link className="btn btn--sm" href="/backoffice/site/nova">Nova página</Link>} />
      {sp.apagada && <p className="alert alert--info" role="status">Página apagada.</p>}
      {all.length > 0 && (
        <div className="toolbar">
          <LiveSearch placeholder="Procurar por nome, título ou endereço" />
          <FilterSelect param="categoria" label="Categoria" allLabel="Todas as categorias" options={categories} />
          <FilterSelect param="lingua" label="Língua" allLabel="Todas as línguas" options={LANGS.map(l => ({ value: l, label: LANG_NAME[l] }))} />
          <FilterSelect param="estado" label="Estado" allLabel="Todos os estados" options={[{ value: 'rascunho', label: 'Rascunho' }, { value: 'publicada', label: 'Publicada' }]} />
          <FilterSelect param="revisao" label="Revisão" allLabel="Toda a revisão" options={REVIEW_OPTIONS} />
          <span className="small muted">{filtered ? `${matches.length} de ${all.length} páginas` : `${all.length} páginas`}</span>
          {filtered && <Link className="small" href="/backoffice/site">Limpar filtros</Link>}
        </div>
      )}
      {!all.length ? (
        <Empty title="Ainda não há páginas">Crie a primeira página de serviço.</Empty>
      ) : !matches.length ? (
        <Empty title="Sem resultados">Nenhuma página corresponde aos filtros. <Link href="/backoffice/site">Limpar filtros</Link></Empty>
      ) : (
        <div className="card table-wrap">
          <table className="table">
            <thead><tr><th>Página</th><th>Língua</th><th>Endereço</th><th>Tipo</th><th>Estado</th><th>Revisão</th><th>Atualizada</th></tr></thead>
            <tbody>
              {rows.map(p => (
                <tr key={p.id}>
                  <td><Link className="row-link" href={`/backoffice/site/${p.id}`}>{p.nav_label}</Link><div className="small muted">{p.title}</div></td>
                  <td className="small">{(p.lang ?? 'pt').toUpperCase()}</td>
                  <td className="small"><a href={pathOf(p.kind, p.slug, isLang(p.lang) ? p.lang : 'pt')} target="_blank" rel="noopener">{pathOf(p.kind, p.slug, isLang(p.lang) ? p.lang : 'pt')}</a></td>
                  <td className="small">{KIND[p.kind] ?? p.kind}{p.topic && <div className="muted">{topicLabel(p.topic)}</div>}</td>
                  <td>{p.status === 'publicada' ? <Badge tone="ok">Publicada</Badge> : <Badge tone="warn">Rascunho</Badge>}</td>
                  <td className="small">{reviewState(p) === 'revistas' ? <span className="muted">{fmtDate(p.reviewed_at)}</span>
                    : reviewState(p) === 'por-aprovar' ? <Link href={`/backoffice/site/${p.id}#revisao`}><Badge tone="warn">Por aprovar</Badge></Link> : <span className="muted">—</span>}</td>
                  <td className="small">{fmtDateTime(p.updated_at)}</td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}
      <Pagination info={info} path="/backoffice/site" label="páginas"
        params={{ q: sp.q?.trim() || undefined, categoria: sp.categoria, lingua: sp.lingua, estado: sp.estado, revisao: sp.revisao }} />
    </>
  )
}
