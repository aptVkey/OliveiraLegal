// Aviso depois de editar ou apagar uma tarefa (vem no endereço de regresso)
export function TaskNotice({ editada, apagada }: { editada?: string; apagada?: string }) {
  if (!editada && !apagada) return null
  return (
    <p className="alert alert--info" role="status" style={{ marginBottom: '1.25rem' }}>
      Tarefa <strong>{editada ?? apagada}</strong> {editada ? 'guardada' : 'apagada'}.
    </p>
  )
}
