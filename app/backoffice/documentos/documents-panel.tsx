'use client'

import { useRef, useState, useTransition } from 'react'
import { useRouter } from 'next/navigation'
import { fmtDateTime } from '@/lib/format'
import { TrashIcon } from '@/components/row-icons'
import { confirmDialog } from '@/components/dialogs'
import { supabaseAnonKey, supabaseUrl } from '@/lib/supabase/config'
import { confirmDocumentUpload, deleteDocument, prepareDocumentUpload } from './actions'
import { DOC_BUCKET, DOC_MAX_BYTES, fmtBytes, type DocKind } from './kinds'

export type DocRow = { id: string; name: string; size: number; mime: string | null; created_at: string; by: string | null; canDelete: boolean }

const ext = (name: string) => (name.includes('.') ? name.split('.').pop()!.slice(0, 4).toUpperCase() : 'DOC')

const DownloadIcon = () => (
  <svg viewBox="0 0 24 24" aria-hidden="true" width="14" height="14"><path d="M12 4v11m0 0l-4.5-4.5M12 15l4.5-4.5M5 19h14" fill="none" stroke="currentColor" strokeWidth="1.5" strokeLinecap="round" strokeLinejoin="round" /></svg>
)

// O ficheiro vai do browser diretamente para o Supabase Storage (link de envio de uso único criado no servidor),
// sem passar pelo servidor da Vercel — assim não há limite de 4,5 MB por pedido.
async function uploadFile(kind: DocKind, targetId: string, file: File) {
  const prep = await prepareDocumentUpload(kind, targetId, file.name, file.size)
  if (!prep.ok) throw new Error(prep.error)
  const { createClient } = await import('@supabase/supabase-js')
  const sb = createClient(supabaseUrl, supabaseAnonKey, { auth: { persistSession: false, autoRefreshToken: false } })
  const { error } = await sb.storage.from(DOC_BUCKET).uploadToSignedUrl(prep.path, prep.token, file, { contentType: file.type || undefined })
  if (error) throw new Error(`Falha no envio de "${file.name}".`)
  const done = await confirmDocumentUpload(kind, targetId, prep.path, file.name, file.size, file.type)
  if (!done.ok) throw new Error(done.error)
}

export function DocumentsPanel({ kind, targetId, docs, hint }: { kind: DocKind; targetId: string; docs: DocRow[]; hint: string }) {
  const router = useRouter()
  const input = useRef<HTMLInputElement>(null)
  const [status, setStatus] = useState<string | null>(null)
  const [errors, setErrors] = useState<string[]>([])
  const [busy, setBusy] = useState(false)
  const [over, setOver] = useState(false)
  const [deleting, startDelete] = useTransition()

  async function send(list: FileList | File[]) {
    const files = Array.from(list)
    if (!files.length || busy) return
    setBusy(true); setErrors([])
    const errs: string[] = []
    for (const [i, f] of files.entries()) {
      setStatus(files.length > 1 ? `A enviar ${i + 1} de ${files.length}: ${f.name}…` : `A enviar ${f.name}…`)
      if (f.size > DOC_MAX_BYTES) { errs.push(`"${f.name}" tem mais de 50 MB.`); continue }
      try { await uploadFile(kind, targetId, f) } catch (e) { errs.push(e instanceof Error ? e.message : `Falha no envio de "${f.name}".`) }
    }
    setErrors(errs)
    setStatus(errs.length < files.length ? `${files.length - errs.length} ${files.length - errs.length === 1 ? 'documento anexado' : 'documentos anexados'}.` : null)
    setBusy(false)
    if (input.current) input.current.value = ''
    router.refresh()
  }

  async function remove(d: DocRow) {
    if (!(await confirmDialog({ message: `Apagar "${d.name}"? Esta ação não pode ser anulada.`, confirmLabel: 'Apagar' }))) return
    startDelete(async () => {
      const r = await deleteDocument(d.id)
      setStatus(null)
      setErrors(r.ok ? [] : [r.error])
      router.refresh()
    })
  }

  return (
    <div className="card docs">
      <div className="docs__head">
        <h2>Documentos{docs.length > 0 && <span className="docs__count">{docs.length}</span>}</h2>
      </div>
      <p className="small muted">{hint}</p>

      <div
        className={`docs__drop${over ? ' is-over' : ''}${busy ? ' is-busy' : ''}`}
        onDragOver={e => { e.preventDefault(); setOver(true) }}
        onDragLeave={() => setOver(false)}
        onDrop={e => { e.preventDefault(); setOver(false); send(e.dataTransfer.files) }}
      >
        <input ref={input} id={`docs-${kind}-${targetId}`} type="file" multiple className="sr-only" disabled={busy}
          onChange={e => e.target.files && send(e.target.files)} />
        <p>{busy ? status : <>Arraste ficheiros para aqui ou <label htmlFor={`docs-${kind}-${targetId}`} className="link">escolha do computador</label></>}</p>
        <p className="small muted">Até 50 MB por ficheiro. Ficam guardados de forma privada: só a equipa com acesso os abre.</p>
      </div>

      {!busy && status && <p className="small docs__ok" role="status">{status}</p>}
      {errors.length > 0 && <ul className="docs__errors" role="alert">{errors.map(e => <li key={e}>{e}</li>)}</ul>}

      {docs.length > 0 && (
        <ul className="docs__list">
          {docs.map(d => (
            <li key={d.id} className="doc">
              <span className="doc__type" aria-hidden="true">{ext(d.name)}</span>
              <div className="doc__main">
                <a className="doc__name" href={`/backoffice/documentos/${d.id}`} target="_blank" rel="noopener noreferrer">{d.name}</a>
                <p className="small muted">{fmtBytes(d.size)} · {fmtDateTime(d.created_at)}{d.by ? ` · ${d.by}` : ''}</p>
              </div>
              <div className="row-actions">
                <a className="icon-btn" href={`/backoffice/documentos/${d.id}?d=1`} title="Descarregar" aria-label={`Descarregar ${d.name}`}><DownloadIcon /></a>
                {d.canDelete && (
                  <button type="button" className="icon-btn icon-btn--danger" title="Apagar" aria-label={`Apagar ${d.name}`} disabled={deleting} onClick={() => remove(d)}><TrashIcon /></button>
                )}
              </div>
            </li>
          ))}
        </ul>
      )}
    </div>
  )
}
