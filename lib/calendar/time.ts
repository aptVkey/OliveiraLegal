// Datas e horas em Lisboa ↔ instantes UTC (sem bibliotecas; trata a mudança de hora)
export const TZ = 'Europe/Lisbon'

const parts = (d: Date) => {
  const p = Object.fromEntries(new Intl.DateTimeFormat('en-GB', {
    timeZone: TZ, year: 'numeric', month: '2-digit', day: '2-digit', hour: '2-digit', minute: '2-digit', second: '2-digit', hourCycle: 'h23',
  }).formatToParts(d).map(x => [x.type, x.value]))
  return { y: +p.year, mo: +p.month, d: +p.day, h: +p.hour, mi: +p.minute, s: +p.second }
}

// Diferença (ms) entre a hora de Lisboa e UTC nesse instante
function offset(ms: number) {
  const p = parts(new Date(ms))
  return Date.UTC(p.y, p.mo - 1, p.d, p.h, p.mi, p.s) - Math.floor(ms / 1000) * 1000
}

// "2026-12-29" + "14:30" (hora de Lisboa) → Date
export function lisbonToDate(day: string, time = '00:00'): Date {
  const [y, mo, d] = day.split('-').map(Number)
  const [h, mi] = time.split(':').map(Number)
  const guess = Date.UTC(y, mo - 1, d, h, mi)
  let ms = guess - offset(guess)
  ms = guess - offset(ms) // segunda passagem acerta perto da mudança de hora
  return new Date(ms)
}

// Date → "AAAA-MM-DD" em Lisboa
export const lisbonDay = (d: Date | string) =>
  new Intl.DateTimeFormat('en-CA', { timeZone: TZ, year: 'numeric', month: '2-digit', day: '2-digit' }).format(new Date(d))

// Date → "HH:MM" em Lisboa
export const lisbonTime = (d: Date | string) =>
  new Intl.DateTimeFormat('en-GB', { timeZone: TZ, hour: '2-digit', minute: '2-digit', hourCycle: 'h23' }).format(new Date(d))

export function addDays(day: string, n: number): string {
  const d = new Date(`${day}T12:00:00Z`)
  d.setUTCDate(d.getUTCDate() + n)
  return d.toISOString().slice(0, 10)
}
