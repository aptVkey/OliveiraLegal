-- Tarefas: mais estados. "por_fazer" passa a aparecer como "Por começar".
-- Ordem final: por_fazer, em_curso, em_pausa, a_aguardar, concluida, cancelada
alter type public.task_status add value if not exists 'em_pausa'   after 'em_curso';
alter type public.task_status add value if not exists 'a_aguardar' after 'em_pausa';
alter type public.task_status add value if not exists 'cancelada'  after 'concluida';
