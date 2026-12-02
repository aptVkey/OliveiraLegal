// Ícones das ações por linha nas tabelas (editar / apagar)
const PENCIL = 'M4 20h4L19 9a2.8 2.8 0 0 0-4-4L4 16v4zM13.5 6.5l4 4'
const TRASH = 'M4 7h16M9 7V4h6v3M6 7l1 13h10l1-13M10 11v6M14 11v6'

const Icon = ({ d }: { d: string }) => (
  <svg viewBox="0 0 24 24" aria-hidden="true" width="14" height="14"><path d={d} fill="none" stroke="currentColor" strokeWidth="1.5" strokeLinecap="round" strokeLinejoin="round" /></svg>
)

export const EditIcon = () => <Icon d={PENCIL} />
export const TrashIcon = () => <Icon d={TRASH} />
export const NoteIcon = () => <Icon d="M5 5h14a1 1 0 0 1 1 1v9a1 1 0 0 1-1 1h-8l-4 3.5V16H5a1 1 0 0 1-1-1V6a1 1 0 0 1 1-1zM8 9.5h8M8 12.5h5" />
export const CheckIcon = () => <Icon d="M5 12.5l4.5 4.5L19 7.5" />
