import { BILLING, CASE_STATUS, RATE_TIER } from '@/lib/labels'
import { Options } from '@/components/ui'
import { SearchSelect } from '@/components/search-select'

export function CaseFields({ value, clientLabel, members, areas, canEditSeq = false, canEditRate = false }: {
  value: Record<string, any> | null
  canEditSeq?: boolean
  /** Só o sócio escolhe a taxa horária (normal / prioritária / com desconto) */
  canEditRate?: boolean
  /** Nome do cliente atual (a lista de clientes é pedida só quando o campo é aberto) */
  clientLabel?: string
  members: { id: string; full_name: string }[]
  areas: { id: string; name: string; active: boolean }[]
}) {
  const v = (k: string) => value?.[k] ?? ''
  return (
    <>
      <div className="field full"><label htmlFor="title">Assunto *</label><input id="title" name="title" required defaultValue={v('title')} /></div>
      <div className="field"><label htmlFor="client_id">Cliente *</label>
        <SearchSelect id="client_id" name="client_id" source="clientes" defaultValue={v('client_id') ?? ''} defaultLabel={clientLabel}
          placeholder="Pesquisar cliente (nome ou nº)…" /></div>
      {value?.id && (
        <div className="field"><label htmlFor="client_seq">Nº do caso</label>
          <div className="input-prefix">
            <span aria-hidden="true">{value.client?.number ?? '?'}-</span>
            <input id="client_seq" name="client_seq" inputMode="numeric" pattern="[0-9]{1,4}" maxLength={4} required
              defaultValue={String(value.client_seq ?? '').padStart(4, '0')} disabled={!canEditSeq}
              aria-describedby="client_seq_hint" title={canEditSeq ? undefined : 'Só um sócio pode alterar o nº do caso'} />
          </div>
          <span id="client_seq_hint" className="small muted">Ref. = nº do cliente - 4 dígitos. O nº do cliente muda na ficha do cliente.</span></div>
      )}
      <div className="field"><label htmlFor="area_id">Área de prática</label>
        <select id="area_id" name="area_id" defaultValue={v('area_id')}>
          <option value="">—</option>
          {areas.filter(a => a.active || a.id === v('area_id')).map(a => <option key={a.id} value={a.id}>{a.name}</option>)}
        </select></div>
      <div className="field"><label htmlFor="opposing_party">Parte contrária</label><input id="opposing_party" name="opposing_party" defaultValue={v('opposing_party')} /></div>
      <div className="field"><label htmlFor="responsible_id">Responsável</label>
        <select id="responsible_id" name="responsible_id" defaultValue={v('responsible_id')}>
          {members.map(m => <option key={m.id} value={m.id}>{m.full_name || '—'}</option>)}
        </select></div>
      <div className="field"><label htmlFor="status">Estado</label>
        <select id="status" name="status" defaultValue={v('status') || 'aberto'}><Options map={CASE_STATUS} /></select></div>
      <div className="field"><label htmlFor="billing_type">Honorários</label>
        <select id="billing_type" name="billing_type" defaultValue={v('billing_type') || 'hora'}><Options map={BILLING} /></select></div>
      <div className="field"><label htmlFor="fixed_fee">Valor fixo ou avença (€)</label><input id="fixed_fee" name="fixed_fee" inputMode="decimal" defaultValue={v('fixed_fee')} /></div>
      <div className="field"><label htmlFor="rate_tier">Taxa horária</label>
        <select id="rate_tier" name="rate_tier" defaultValue={v('rate_tier') || 'normal'} disabled={!canEditRate}
          title={canEditRate ? undefined : 'Só um sócio pode alterar a taxa horária do caso'}><Options map={RATE_TIER} /></select>
        <span className="small muted">Taxa de cada membro aplicada ao tempo registado neste caso.</span></div>
      <div className="field"><label htmlFor="opened_at">Data de abertura</label><input id="opened_at" name="opened_at" type="date" defaultValue={v('opened_at')} /></div>
      <div className="field full"><label htmlFor="description">Descrição</label><textarea id="description" name="description" defaultValue={v('description')} /></div>
    </>
  )
}
