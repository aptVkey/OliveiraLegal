-- Custos internos fictícios: o custo de cada registo de tempo (minutos × custo/hora do membro no momento)
-- passa a 0 € em todos os casos, tarefas e clientes. As horas e o valor faturável não mudam.
-- O custo/hora de cada membro (Equipa → "Custo interno") limpa-se no backoffice, para os novos registos.
update public.time_entries set cost_rate = 0 where cost_rate <> 0;
