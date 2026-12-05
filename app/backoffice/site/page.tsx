import type { Metadata } from 'next'
import Link from 'next/link'
import { redirect } from 'next/navigation'
import { requireMember } from '@/lib/auth'
import { createClient } from '@/lib/supabase/server'
import { fmtDateTime } from '@/lib/format'
import { Badge, Empty, PageHead } from '@/components/ui'
import { isLang, pathOf } from '@/lib/site-pages/i18n'

export const metadata: Metadata = { title: 'Páginas do site' }

const KIND: Record<string, string> = { servico: 'Serviço', servico_cidade: 'Serviço + cidade', cidade: 'Cidade', guia: 'Guia' }

export default async function SitePages({ searchParams }: { searchParams: Promise<{ apagada?: string }> }) {
  const me = await requireMember()
  if (me.role !== 'socio') redirect('/backoffice')
  const sp = await searchParams
  const db = await createClient()
  const { data: pages } = await db.from('site_pages')
    .select('id, slug, kind, city, nav_label, title, status, updated_at, published_at, topic, lang')
    .order('lang').order('kind').order('sort').order('nav_label')

  return (
    <>
      <PageHead eyebrow="Crescimento" title="Páginas do site"
        desc="Páginas de serviço e guias para o Google. Um rascunho só é visível para a equipa; ao publicar, entra no site e no sitemap."
        actions={<Link className="btn btn--sm" href="/backoffice/site/nova">Nova página</Link>} />
      {sp.apagada && <p className="alert alert--info" role="status">Página apagada.</p>}
      {!pages?.length ? (
        <Empty title="Ainda não há páginas">Crie a primeira página de serviço.</Empty>
      ) : (
        <div className="card table-wrap">
          <table className="table">
            <thead><tr><th>Página</th><th>Língua</th><th>Endereço</th><th>Tipo</th><th>Estado</th><th>Atualizada</th></tr></thead>
            <tbody>
              {pages.map(p => (
                <tr key={p.id}>
                  <td><Link className="row-link" href={`/backoffice/site/${p.id}`}>{p.nav_label}</Link><div className="small muted">{p.title}</div></td>
                  <td className="small">{(p.lang ?? 'pt').toUpperCase()}</td>
                  <td className="small"><a href={pathOf(p.kind, p.slug, isLang(p.lang) ? p.lang : 'pt')} target="_blank" rel="noopener">{pathOf(p.kind, p.slug, isLang(p.lang) ? p.lang : 'pt')}</a></td>
                  <td className="small">{KIND[p.kind] ?? p.kind}{p.topic && <div className="muted">Tema: {p.topic}</div>}</td>
                  <td>{p.status === 'publicada' ? <Badge tone="ok">Publicada</Badge> : <Badge tone="warn">Rascunho</Badge>}</td>
                  <td className="small">{fmtDateTime(p.updated_at)}</td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}
    </>
  )
}
