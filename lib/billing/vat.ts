// Taxas de IVA em Portugal (para escolher ao criar a nota de honorários)
export const VAT_RATES = [
  { key: '23', rate: 23, label: '23% · Taxa normal · Continente' },
  { key: '13', rate: 13, label: '13% · Taxa intermédia · Continente' },
  { key: '6', rate: 6, label: '6% · Taxa reduzida · Continente' },
  { key: '16', rate: 16, label: '16% · Taxa normal · R. A. Açores' },
  { key: '9', rate: 9, label: '9% · Taxa intermédia · R. A. Açores' },
  { key: '4-acores', rate: 4, label: '4% · Taxa reduzida · R. A. Açores' },
  { key: '22', rate: 22, label: '22% · Taxa normal · R. A. Madeira' },
  { key: '12', rate: 12, label: '12% · Taxa intermédia · R. A. Madeira' },
  { key: '4-madeira', rate: 4, label: '4% · Taxa reduzida · R. A. Madeira' },
  { key: '0', rate: 0, label: '0% · Isento' },
] as const

export const vatLabel = (rate: number) => `${String(rate).replace('.', ',')}%`
