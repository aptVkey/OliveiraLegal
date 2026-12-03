// Ordem das colunas de uma tabela: a guardada pelo utilizador; colunas que não estejam lá ficam na posição de origem
export function orderColumns(defaults: string[], saved: string[]): string[] {
  const known = saved.filter(k => defaults.includes(k))
  const seen = new Set(known)
  const out = [...known]
  defaults.forEach((k, i) => {
    if (seen.has(k)) return
    // coluna nova: entra logo a seguir à coluna que a precede por omissão
    const prev = defaults.slice(0, i).reverse().find(p => out.includes(p))
    out.splice(prev ? out.indexOf(prev) + 1 : 0, 0, k)
    seen.add(k)
  })
  return out
}
