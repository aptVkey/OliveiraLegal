import type { Metadata } from 'next'
import { notFound, redirect } from 'next/navigation'
import { requireMember } from '@/lib/auth'
import { createClient } from '@/lib/supabase/server'
import { faqText, SITE, type FaqItem } from '@/lib/site-pages/render'
import { SeoFields } from './seo-fields'
import { isLang, LANG_NAME, pathOf } from '@/lib/site-pages/i18n'
import { ActionForm } from '@/components/action-form'
import { SubmitButton } from '@/components/submit-button'
import { BackLink, Badge, PageHead } from '@/components/ui'
import { fmtDate } from '@/lib/format'
import { createTranslation, deletePage, savePage } from '../actions'

export const metadata: Metadata = { title: 'Editar página do site' }

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i

export default async function EditSitePage({ params, searchParams }: { params: Promise<{ id: string }>; searchParams: Promise<{ guardada?: string; traducao?: string }> }) {
  const me = await requireMember()
  if (me.role !== 'socio') redirect('/backoffice')
  const { id } = await params
  const sp = await searchParams
  const isNew = id === 'nova'
  let p: Record<string, unknown> | null = null
  const db = await createClient()
  if (!isNew) {
    if (!UUID.test(id)) notFound()
    const { data } = await db.from('site_pages').select('*').eq('id', id).maybeSingle()
    if (!data) notFound()
    p = data
  }
  // Páginas portuguesas (origem das traduções) e versões desta página noutras línguas
  const { data: ptPages } = await db.from('site_pages').select('id, nav_label, kind').eq('lang', 'pt').order('kind').order('sort').order('nav_label')
  const pageLang = isLang(p?.lang) ? p.lang : 'pt'
  const sourceId = (p?.translation_of as string | null) ?? (pageLang === 'pt' && !isNew ? id : null)
  const { data: versions } = sourceId
    ? await db.from('site_pages').select('id, lang, slug, kind, status').or(`id.eq.${sourceId},translation_of.eq.${sourceId}`)
    : { data: [] as { id: string; lang: string; slug: string; kind: string; status: string }[] }
  const v = (k: string, d = '') => (p?.[k] ?? d) as string
  const slug = v('slug')
  const href = pathOf(v('kind', 'servico'), slug, pageLang)

  return (
    <>
      <BackLink href="/backoffice/site">Páginas do site</BackLink>
      <PageHead eyebrow="Páginas do site" title={isNew ? 'Nova página' : v('nav_label')}
        desc={isNew ? 'Comece como rascunho; publique só depois de rever o texto.' : undefined}
        actions={!isNew ? <a className="btn btn--sm btn--ghost" href={href} target="_blank" rel="noopener">{v('status') === 'publicada' ? 'Ver no site' : 'Pré-visualizar'}</a> : undefined} />
      {sp.guardada && <p className="alert alert--info" role="status">Página criada como rascunho.</p>}
      {sp.traducao && <p className="alert alert--info" role="status">Versão em {sp.traducao} criada como rascunho, com o texto português para traduzir. Ajuste também o endereço para a língua (ex.: real-estate-law).</p>}
      <div className="cols">
        <ActionForm action={savePage} className="sp-form">
          {!isNew && <input type="hidden" name="id" value={id} />}

          <section className="card">
            <h2>Conteúdo da página</h2>
            <div className="sp-fields">
              <div className="sp-row sp-row--head">
                <div className="field"><label htmlFor="eyebrow">Linha por cima do título</label>
                  <input id="eyebrow" name="eyebrow" maxLength={80} defaultValue={v('eyebrow')} placeholder="Guia · Direito Imobiliário" /></div>
                <div className="field"><label htmlFor="h1">Título principal (H1)</label>
                  <input id="h1" name="h1" maxLength={120} required defaultValue={v('h1')} /></div>
              </div>
              <div className="field"><label htmlFor="intro">Introdução</label>
                <textarea id="intro" name="intro" rows={4} maxLength={1200} required defaultValue={v('intro')} />
                <p className="small muted">A resposta direta, em 2 a 4 frases. É o que o Google e os assistentes de IA citam com mais frequência.</p></div>
              <div className="field"><label htmlFor="body">Texto</label>
                <textarea id="body" name="body" rows={24} maxLength={20000} defaultValue={v('body')} className="sp-body" />
                <details className="sp-help">
                  <summary>Como formatar o texto</summary>
                  <dl>
                    <dt><code>## Título</code></dt><dd>nova secção</dd>
                    <dt><code>### Título</code></dt><dd>subsecção</dd>
                    <dt><code>- item</code></dt><dd>lista</dd>
                    <dt><code>1. passo</code></dt><dd>lista numerada</dd>
                    <dt><code>**texto**</code></dt><dd>negrito</dd>
                    <dt><code>[texto](/guias/…)</code></dt><dd>ligação</dd>
                    <dt>linha em branco</dt><dd>novo parágrafo</dd>
                  </dl>
                </details></div>
            </div>
          </section>

          <section className="card" id="revisao">
            <div className="sp-review__head">
              <h2>Revisão jurídica</h2>
              {v('reviewed_at') ? <Badge tone="ok">Revista em {fmtDate(v('reviewed_at'))}</Badge>
                : v('legal_basis') ? <Badge tone="warn">Base legal por aprovar</Badge> : <Badge tone="off">Por rever</Badge>}
            </div>
            <div className="sp-fields">
              <div className="field"><label htmlFor="legal_basis">Base legal</label>
                <textarea id="legal_basis" name="legal_basis" rows={8} maxLength={6000} defaultValue={v('legal_basis')} />
                <p className="small muted">Uma linha por diploma: <code>- [Diploma, artigo](endereço): o que regula.</code> Aparece no fim da página, só depois de a revisão ser aprovada.</p></div>
              <div className="field"><label htmlFor="review_notes">Pontos a confirmar</label>
                <textarea id="review_notes" name="review_notes" rows={6} maxLength={6000} defaultValue={v('review_notes')} />
                <p className="small muted">Notas internas: nunca aparecem no site. Corrija o texto da página ou a base legal e apague os pontos resolvidos.</p></div>
              <div className="sp-row">
                <div className="field"><label htmlFor="reviewed_at">Revisto em</label>
                  <input id="reviewed_at" name="reviewed_at" type="date" defaultValue={v('reviewed_at')} />
                  <p className="small muted">Nos guias, mostra «Revisto por Margarida A. Oliveira» com esta data.</p></div>
                <div className="field sp-review__approve">
                  <SubmitButton name="intent" value="aprovar" className="btn btn--sm" confirmLabel="Aprovar"
                    confirm="Aprovar a revisão com a data de hoje? Se a página estiver publicada, a base legal e a linha «Revisto por» passam a aparecer no site.">Aprovar revisão</SubmitButton>
                  <p className="small muted">Grava as alterações e marca a página como revista hoje.</p></div>
              </div>
            </div>
          </section>

          <section className="card">
            <h2>Perguntas frequentes</h2>
            <div className="field"><label htmlFor="faq" className="sr-only">Perguntas frequentes</label>
              <textarea id="faq" name="faq" rows={10} defaultValue={faqText((p?.faq ?? []) as FaqItem[])} />
              <p className="small muted">1.ª linha = pergunta; linhas seguintes = resposta. Separe as perguntas com uma linha em branco. Aparecem no fim da página e no Google.</p></div>
          </section>

          <section className="card">
            <h2>Google</h2>
            <div className="sp-fields">
              <SeoFields title={v('title')} description={v('meta_description')} url={`${SITE}${href}`} />
            </div>
          </section>

          <section className="card">
            <h2>Endereço e organização</h2>
            <div className="sp-fields">
              <div className="sp-row">
                <div className="field"><label htmlFor="kind">Tipo</label>
                  <select id="kind" name="kind" defaultValue={v('kind', 'servico')}>
                    <option value="servico">Serviço</option><option value="guia">Guia</option><option value="servico_cidade">Serviço + cidade</option><option value="cidade">Localidade (/advogados/…)</option>
                  </select></div>
                <div className="field"><label htmlFor="lang">Língua</label>
                  <select id="lang" name="lang" defaultValue={pageLang}>
                    <option value="pt">Português</option><option value="en">English</option><option value="fr">Français</option>
                  </select></div>
              </div>
              <div className="field"><label htmlFor="slug">Endereço</label>
                <div className="input-prefix"><span>{href.slice(0, href.length - slug.length) || '/servicos/'}</span>
                  <input id="slug" name="slug" required maxLength={120} defaultValue={slug} placeholder="direito-imobiliario" /></div>
                <p className="small muted">Letras minúsculas sem acentos e hífenes. O início muda com o tipo e a língua (guias em /guias/, inglês em /en/…). Evite mudar depois de publicada.</p></div>
              <div className="sp-row">
                <div className="field"><label htmlFor="nav_label">Nome curto</label>
                  <input id="nav_label" name="nav_label" required maxLength={60} defaultValue={v('nav_label')} placeholder="Direito Imobiliário" />
                  <p className="small muted">Usado nas ligações entre páginas.</p></div>
                <div className="field"><label htmlFor="topic">Tema</label>
                  <input id="topic" name="topic" maxLength={80} defaultValue={v('topic')} placeholder="imobiliario" />
                  <p className="small muted">Liga os guias à página de serviço. Um subtema depois de / (ex.: familia-e-sucessoes/divorcio-e-filhos) separa as listas de guias.</p></div>
              </div>
              {(pageLang !== 'pt' || isNew) && (
                <div className="field"><label htmlFor="translation_of">Tradução de (só EN e FR)</label>
                  <select id="translation_of" name="translation_of" defaultValue={v('translation_of')}>
                    <option value="">— Nenhuma —</option>
                    {(ptPages ?? []).filter(x => x.id !== id).map(x => <option key={x.id} value={x.id}>{x.nav_label}{x.kind === 'guia' ? ' (guia)' : ''}</option>)}
                  </select></div>
              )}
              <div className="sp-row">
                <div className="field"><label htmlFor="city">Cidade</label>
                  <input id="city" name="city" maxLength={60} defaultValue={v('city', 'Albufeira')} /></div>
                <div className="field"><label htmlFor="sort">Ordem</label>
                  <input id="sort" name="sort" inputMode="numeric" defaultValue={String(p?.sort ?? 0)} /></div>
              </div>
            </div>
          </section>

          <div className="sp-bar">
            <div className="field sp-bar__status"><label htmlFor="status">Estado</label>
              <select id="status" name="status" defaultValue={v('status', 'rascunho')}>
                <option value="rascunho">Rascunho · só a equipa vê</option><option value="publicada">Publicada · no site e no Google</option>
              </select></div>
            <SubmitButton>{isNew ? 'Criar rascunho' : 'Guardar alterações'}</SubmitButton>
          </div>
        </ActionForm>
        <div className="stack">
          {!isNew && (
            <div className="card">
              <h2>Estado</h2>
              <p>{v('status') === 'publicada' ? <Badge tone="ok">Publicada</Badge> : <Badge tone="warn">Rascunho</Badge>}</p>
              <p className="small muted" style={{ marginTop: '.75rem' }}>Endereço: <a href={href} target="_blank" rel="noopener">{href}</a></p>
              <form action={deletePage} style={{ marginTop: '1rem' }}>
                <input type="hidden" name="id" value={id} />
                <SubmitButton className="btn btn--sm btn--ghost" confirm="Apagar esta página? Se estiver publicada, deixa de existir no site." confirmLabel="Apagar">Apagar página</SubmitButton>
              </form>
            </div>
          )}
          {!isNew && (
            <div className="card">
              <h2>Línguas</h2>
              <div className="list">
                {(['pt', 'en', 'fr'] as const).map(l => {
                  const ver = (versions ?? []).find(x => x.lang === l)
                  return (
                    <div className="list__item" key={l}>
                      <span>{LANG_NAME[l]} {ver && (ver.status === 'publicada' ? <Badge tone="ok">Publicada</Badge> : <Badge tone="warn">Rascunho</Badge>)}</span>
                      {ver ? (ver.id === id ? <span className="small muted">Esta página</span> : <a className="small" href={`/backoffice/site/${ver.id}`}>Abrir</a>)
                        : pageLang === 'pt' && l !== 'pt' ? (
                          <form action={createTranslation}>
                            <input type="hidden" name="id" value={id} /><input type="hidden" name="lang" value={l} />
                            <SubmitButton className="btn btn--sm btn--ghost">Criar versão</SubmitButton>
                          </form>
                        ) : <span className="small muted">—</span>}
                    </div>
                  )
                })}
              </div>
              <p className="small muted" style={{ marginTop: '.75rem' }}>As versões ficam ligadas entre si: o Google mostra a de cada língua e o site tem o seletor PT · EN · FR.</p>
            </div>
          )}
          <div className="card">
            <h2>Boas práticas</h2>
            <ul className="small" style={{ paddingLeft: '1.1rem', lineHeight: 1.7 }}>
              <li>Cada página deve ter conteúdo próprio e útil: o Google penaliza páginas iguais em que só muda a cidade.</li>
              <li>Informação objetiva, sem «os melhores» nem promessas de resultados (regras da Ordem dos Advogados sobre publicidade).</li>
              <li>Título com o serviço e a cidade no início; descrição com o que o visitante ganha em contactar.</li>
              <li>Publique só depois de rever o texto juridicamente.</li>
            </ul>
          </div>
        </div>
      </div>
    </>
  )
}
