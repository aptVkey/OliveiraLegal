-- Guias de trânsito e carta de condução (rascunho), subtema penal/transito-e-carta da área Penal e Penitenciário:
-- o percurso de quem recebe uma multa (pagar ou contestar, radar, condutor, inibição, pontos, tribunal, prescrição, estrangeiros).
-- Revistos e publicados pela sócia em Backoffice → Páginas do site. Não altera páginas que já existam com o mesmo endereço.
insert into public.site_pages (slug, lang, kind, topic, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, status, sort) values
  ($c$multa-de-transito-o-que-fazer$c$, 'pt', 'guia', 'penal/transito-e-carta', 'Albufeira', $c$Multa de trânsito: o que fazer$c$, $c$Recebi uma multa de trânsito: o que fazer e em que prazo$c$, $c$O que fazer quando recebe uma multa de trânsito em Portugal: ler a notificação, prazo de 15 dias úteis, pagar, depositar, contestar, identificar o condutor e pontos.$c$, $c$Guia · Trânsito e carta de condução$c$, $c$Recebi uma multa de trânsito: o que fazer$c$, $c$Uma multa de trânsito é uma contraordenação: um processo administrativo, em regra decidido pela Autoridade Nacional de Segurança Rodoviária (ANSR). Depois de notificado, tem, em regra, 15 dias úteis para escolher: pagar pelo mínimo, fazer um depósito e contestar, ou apresentar defesa. Se não era quem conduzia, deve identificar o condutor no mesmo prazo. Nas infrações graves e muito graves, o que está em jogo não é só a coima: são também a inibição de conduzir e os pontos da carta.$c$, $c$## 1. Leia a notificação com atenção
- A infração, a data, o local e o artigo da lei.
- Se é leve, grave ou muito grave: decide se há inibição de conduzir e perda de pontos.
- O valor da coima e o prazo para responder.

## 2. As opções, no prazo
- **Pagar a coima pelo mínimo:** encerra o assunto quanto à coima, mas, em regra, equivale a aceitar a infração (veja [pagar ou contestar](/guias/multa-pagar-ou-contestar)).
- **Fazer um depósito e apresentar defesa:** mantém a possibilidade de contestar.
- **Apresentar defesa escrita:** com argumentos e provas (veja [como contestar uma multa](/guias/contestar-multa-de-transito)).
- **Identificar o condutor**, se não era você (veja [identificar o condutor](/guias/identificar-o-condutor)).

## 3. O que pode vir depois
- A decisão da ANSR, que pode aplicar coima e [inibição de conduzir](/guias/inibicao-de-conduzir).
- A perda de pontos na carta (veja [carta por pontos](/guias/carta-por-pontos)).
- O recurso para tribunal, se discordar da decisão (veja [recorrer para tribunal](/guias/recurso-multa-tribunal)).

## Casos frequentes
- [Multa de velocidade por radar](/guias/multa-de-velocidade-radar).
- [Multas a estrangeiros, carros alugados e cartas estrangeiras](/guias/multas-estrangeiros-e-carta-estrangeira).
- Álcool acima de 1,2 g/l é crime, não multa (veja [condução sob o efeito de álcool](/guias/conducao-sob-efeito-de-alcool)).

## Quando falar com uma advogada
Nas infrações graves e muito graves, ou quando já tem poucos pontos na carta. Veja [preciso de advogado para uma multa?](/guias/advogado-multas-de-transito) e a área de [Penal e Penitenciário](/servicos/penal-e-penitenciario).$c$, $c$[{"q": "Quanto tempo tenho para responder a uma multa de trânsito?", "a": "Em regra, 15 dias úteis a contar da notificação, para pagar, fazer o depósito, apresentar defesa ou identificar o condutor. O prazo está indicado na própria notificação."}, {"q": "Se não fizer nada, o que acontece?", "a": "O processo segue sem a sua defesa e a ANSR decide, podendo aplicar a coima, custas e, nas infrações graves e muito graves, a inibição de conduzir e a perda de pontos."}]$c$::jsonb, 'rascunho', 10),
  ($c$multa-pagar-ou-contestar$c$, 'pt', 'guia', 'penal/transito-e-carta', 'Albufeira', $c$Pagar ou contestar a multa$c$, $c$Pagar ou contestar uma multa de trânsito: depósito e consequências$c$, $c$Pagar pelo mínimo, fazer um depósito ou contestar uma multa de trânsito em Portugal: o que significa cada opção, prazos, custas e efeitos na inibição de conduzir.$c$, $c$Guia · Trânsito e carta de condução$c$, $c$Pagar ou contestar a multa de trânsito?$c$, $c$Pagar a coima pelo mínimo no prazo é a forma mais rápida e barata de encerrar uma infração leve. Mas, em regra, o pagamento voluntário equivale a aceitar a infração. Quem quer contestar deve fazer um depósito do valor, que mantém a defesa possível, e apresentar a defesa no prazo. Nas infrações graves e muito graves, a decisão pesa mais pela inibição de conduzir e pelos pontos do que pela coima.$c$, $c$## Pagamento voluntário
- Paga-se a coima pelo valor mínimo, sem custas, se for dentro do prazo.
- Em regra, aceita a infração e não pode depois pedir o dinheiro de volta.
- Nas infrações graves e muito graves, pode ainda, em certos termos, discutir a gravidade e a sanção acessória (a inibição de conduzir). Confirme antes de pagar.

## Depósito
- Deposita-se o valor da coima, sem o aceitar como pagamento.
- Mantém a possibilidade de apresentar defesa no prazo.
- Se não apresentar defesa, o depósito converte-se em pagamento.

## Defesa sem pagar
Pode apresentar defesa sem pagar nem depositar. Se a defesa não for aceite, a coima pode ser fixada acima do mínimo e acrescida de custas.

## Como decidir
- **Infração leve, sem dúvidas sobre os factos:** pagar costuma ser o mais sensato.
- **Infração grave ou muito grave:** avalie primeiro o risco de inibição e de perda de pontos (veja [inibição de conduzir](/guias/inibicao-de-conduzir) e [carta por pontos](/guias/carta-por-pontos)).
- **Erros na notificação, dúvidas sobre a prova ou sobre quem conduzia:** contestar pode compensar (veja [como contestar](/guias/contestar-multa-de-transito)).

## Prazos
Em regra, 15 dias úteis a contar da notificação. Fora do prazo, o pagamento implica custas.$c$, $c$[{"q": "Se pagar a multa, perco o direito de a contestar?", "a": "Em regra, sim, quanto à infração. Quem quer contestar deve fazer o depósito em vez do pagamento. Nas infrações graves e muito graves, a lei permite, em certos termos, discutir ainda a sanção acessória."}, {"q": "Contestar uma multa pode sair mais caro?", "a": "Pode: se a defesa não for aceite, a coima pode ser fixada acima do mínimo e acrescem custas. Por isso, vale a pena contestar quando há argumentos concretos."}]$c$::jsonb, 'rascunho', 11),
  ($c$contestar-multa-de-transito$c$, 'pt', 'guia', 'penal/transito-e-carta', 'Albufeira', $c$Contestar uma multa$c$, $c$Como contestar uma multa de trânsito: defesa escrita e argumentos$c$, $c$Como apresentar defesa a uma multa de trânsito em Portugal: prazo, o que escrever, provas, argumentos que costumam resultar e o que acontece depois da defesa.$c$, $c$Guia · Trânsito e carta de condução$c$, $c$Como contestar uma multa de trânsito$c$, $c$A defesa é apresentada por escrito, em regra no prazo de 15 dias úteis, à entidade indicada na notificação. Deve contar a sua versão dos factos, juntar provas e, se for o caso, apontar erros do auto. Argumentos genéricos raramente resultam. Os que mais pesam são concretos: quem conduzia, erros na identificação do veículo ou do local, falta de sinalização, problemas no radar ou uma situação de necessidade.$c$, $c$## O que incluir
- Identificação do processo (número do auto) e do arguido.
- A sua versão dos factos, clara e cronológica.
- As provas: fotografias, documentos, testemunhas, registos do GPS, faturas, comprovativos de que estava noutro local.
- O que pede: arquivamento, redução da gravidade ou a dispensa ou suspensão da inibição de conduzir.

## Argumentos que costumam pesar
- **Não era quem conduzia:** identifique o condutor no prazo (veja [identificar o condutor](/guias/identificar-o-condutor)).
- **Erros no auto:** matrícula, local, data ou descrição que não correspondem.
- **Sinalização:** sinal inexistente, tapado ou contraditório.
- **Radar:** aparelho sem verificação válida ou margem de erro mal aplicada (veja [multa de velocidade](/guias/multa-de-velocidade-radar)).
- **Circunstâncias:** uma emergência médica ou outra situação que explique a conduta.
- **Prescrição:** se passou demasiado tempo (veja [prescrição das multas](/guias/prescricao-de-multas-de-transito)).

## Depois da defesa
- A entidade decide: arquiva, mantém a coima ou aplica coima e inibição.
- Se discordar da decisão, pode recorrer para tribunal (veja [recorrer para tribunal](/guias/recurso-multa-tribunal)).

## Cuidados
- Faça o depósito se quiser manter a defesa sem correr o risco de custas maiores (veja [pagar ou contestar](/guias/multa-pagar-ou-contestar)).
- Guarde o comprovativo de entrega da defesa.

## Quando falar com uma advogada
Nas infrações graves e muito graves, em que a defesa pode evitar ou reduzir a inibição de conduzir. Veja a área de [Penal e Penitenciário](/servicos/penal-e-penitenciario).$c$, $c$[{"q": "Posso contestar uma multa sem advogado?", "a": "Pode. A defesa escrita não exige advogado. Mas nas infrações graves e muito graves, uma defesa bem fundamentada pode fazer a diferença entre perder ou não a carta durante meses."}, {"q": "Quanto tempo demora a resposta à defesa?", "a": "Varia muito. A decisão pode demorar meses. Entretanto, guarde a documentação e esteja atento às notificações."}]$c$::jsonb, 'rascunho', 12),
  ($c$multa-de-velocidade-radar$c$, 'pt', 'guia', 'penal/transito-e-carta', 'Albufeira', $c$Multa de velocidade$c$, $c$Multa de velocidade por radar: escalões, inibição e como contestar$c$, $c$Multa por excesso de velocidade em Portugal: radar fixo e móvel, escalões leve, grave e muito grave, margem de erro, inibição de conduzir, pontos e defesa.$c$, $c$Guia · Trânsito e carta de condução$c$, $c$Multa de velocidade por radar$c$, $c$O excesso de velocidade é a infração de trânsito mais comum. A gravidade depende de quanto o limite foi ultrapassado e do tipo de via: pode ser leve, grave ou muito grave, e só as duas últimas implicam inibição de conduzir e perda de pontos. Os radares têm de estar aprovados e verificados, e o valor medido sofre uma dedução pela margem de erro. Quando há dúvidas sobre o aparelho ou sobre quem conduzia, a multa pode ser contestada.$c$, $c$## Gravidade
- O escalão depende do excesso em km/h e de a via ser dentro ou fora das localidades, ou autoestrada.
- **Leve:** apenas coima.
- **Grave ou muito grave:** coima, inibição de conduzir e perda de 2 ou 4 pontos (veja [carta por pontos](/guias/carta-por-pontos)).

## O radar
- Os aparelhos têm de estar aprovados e com a verificação metrológica em dia.
- À velocidade medida é deduzida uma margem de erro, e só depois se apura o excesso.
- Pode pedir no processo a fotografia e os dados da verificação do radar.

## Radar fixo e de troço
Nos radares sem paragem do condutor, a notificação chega por carta ao proprietário do veículo, que deve identificar quem conduzia (veja [identificar o condutor](/guias/identificar-o-condutor)).

## Como responder
- Infração leve, sem dúvidas: pagar pelo mínimo é muitas vezes o mais sensato.
- Infração grave ou muito grave: avalie a defesa antes de pagar (veja [pagar ou contestar](/guias/multa-pagar-ou-contestar)).
- Argumentos: verificação do radar, margem de erro, identificação do veículo ou do condutor, sinalização do limite (veja [como contestar](/guias/contestar-multa-de-transito)).

## Inibição de conduzir
Nas infrações graves, a inibição pode, em certos casos, ser suspensa. Veja [inibição de conduzir](/guias/inibicao-de-conduzir).$c$, $c$[{"q": "Posso ver a fotografia do radar?", "a": "Sim. No processo, pode pedir a fotografia, os dados da medição e a informação sobre a verificação do aparelho."}, {"q": "A multa de radar chegou em nome da empresa. Quem paga?", "a": "A empresa, como proprietária, deve identificar quem conduzia no prazo indicado. Se não o fizer, pode ser ela a responder pela infração."}]$c$::jsonb, 'rascunho', 13),
  ($c$identificar-o-condutor$c$, 'pt', 'guia', 'penal/transito-e-carta', 'Albufeira', $c$Identificar o condutor$c$, $c$Multa em nome de outro: como identificar o condutor e em que prazo$c$, $c$O que fazer quando a multa chega ao proprietário mas era outra pessoa a conduzir: carro de família, empresa, carro alugado, prazo de 15 dias úteis e consequências.$c$, $c$Guia · Trânsito e carta de condução$c$, $c$Identificar o condutor: quando a multa chega em nome de outra pessoa$c$, $c$Quando a infração é registada sem o condutor ser parado, por exemplo num radar, a notificação vai para o proprietário do veículo ou para quem o tem em locação. Se não era quem conduzia, deve identificar o condutor, em regra no prazo de 15 dias úteis. Se não o fizer, pode ser o próprio proprietário a responder pela infração, incluindo a inibição de conduzir e os pontos.$c$, $c$## Quem deve identificar
- O proprietário do veículo.
- A empresa, nos carros da empresa.
- A empresa de aluguer ou de leasing, que normalmente identifica o cliente (veja [multas e carros alugados](/guias/multas-estrangeiros-e-carta-estrangeira)).

## Como identificar
- Pelo formulário ou meio indicado na notificação.
- Com o nome, a morada e o número da carta de condução do condutor.
- Dentro do prazo indicado, em regra 15 dias úteis.

## Se não identificar
- O proprietário pode ser tratado como o responsável pela infração.
- Nas infrações graves e muito graves, isso pode significar inibição de conduzir e perda de pontos para quem nem estava ao volante.
- As empresas que não identificam o condutor podem ainda ter coimas próprias.

## Cuidados
- Identificar falsamente outra pessoa como condutor pode ser crime.
- Se não sabe quem conduzia, diga-o na resposta e explique porquê.

## Depois
O condutor identificado é notificado e passa a ter os seus próprios prazos para pagar ou contestar. Veja [multa de trânsito: o que fazer](/guias/multa-de-transito-o-que-fazer).$c$, $c$[{"q": "A multa veio para mim, mas quem conduzia era o meu filho. O que faço?", "a": "Identifique o seu filho como condutor no prazo indicado na notificação, com o nome, a morada e o número da carta. Ele será notificado e terá os seus próprios prazos."}, {"q": "A empresa tem de dizer quem conduzia o carro?", "a": "Sim. Se não identificar o condutor, pode ser a empresa a responder pela infração e ainda ficar sujeita a coimas próprias."}]$c$::jsonb, 'rascunho', 14),
  ($c$inibicao-de-conduzir$c$, 'pt', 'guia', 'penal/transito-e-carta', 'Albufeira', $c$Inibição de conduzir$c$, $c$Inibição de conduzir: duração, suspensão e como cumprir$c$, $c$O que é a inibição de conduzir em Portugal: infrações graves e muito graves, duração, quando pode ser suspensa, entrega da carta e o que acontece se conduzir inibido.$c$, $c$Guia · Trânsito e carta de condução$c$, $c$Inibição de conduzir: quanto dura e se pode ser evitada$c$, $c$A inibição de conduzir é a sanção acessória das contraordenações graves e muito graves: durante um período, o condutor fica proibido de conduzir. Nas graves, vai de 1 mês a 1 ano; nas muito graves, de 2 meses a 2 anos. Em certos casos, sobretudo nas infrações graves e para condutores sem infrações recentes, a inibição pode ser suspensa. Conduzir durante a inibição é crime.$c$, $c$## Duração
- **Contraordenação grave:** de 1 mês a 1 ano.
- **Contraordenação muito grave:** de 2 meses a 2 anos.
- A duração concreta depende da gravidade, da culpa e do registo do condutor.

## Suspensão
- A inibição pode ser suspensa, em certos casos, mediante condições como uma caução de boa conduta ou a frequência de formação.
- É mais fácil nas infrações graves e para quem não tem infrações recentes.
- Algumas infrações, como certas de álcool, têm regras mais restritivas.
- O pedido de suspensão deve ser feito na defesa (veja [como contestar](/guias/contestar-multa-de-transito)).

## Cumprir a inibição
- A carta é entregue no prazo indicado na decisão.
- A inibição começa a contar a partir da entrega.
- Não entregar a carta pode ter consequências próprias.

## Conduzir inibido
É crime de desobediência e pode levar a nova inibição e a perda de pontos.

## Pontos
A inibição soma-se à perda de pontos. Veja [carta por pontos](/guias/carta-por-pontos).

## Quando falar com uma advogada
Quando precisa da carta para trabalhar ou já tem poucos pontos. A defesa e o pedido de suspensão podem fazer a diferença. Veja [preciso de advogado para uma multa?](/guias/advogado-multas-de-transito).$c$, $c$[{"q": "Preciso do carro para trabalhar. Posso evitar a inibição?", "a": "Pode pedir a suspensão da inibição na defesa, sobretudo nas infrações graves e se não tiver infrações recentes. A necessidade profissional deve ser provada."}, {"q": "Quando começa a contar a inibição?", "a": "A partir do dia em que entrega a carta, no prazo indicado na decisão."}]$c$::jsonb, 'rascunho', 15),
  ($c$carta-por-pontos$c$, 'pt', 'guia', 'penal/transito-e-carta', 'Albufeira', $c$Carta por pontos$c$, $c$Carta por pontos: como se perdem e ganham pontos e a cassação$c$, $c$Como funciona a carta por pontos em Portugal: 12 pontos iniciais, pontos perdidos por infração, formação, exame, cassação e como recuperar pontos.$c$, $c$Guia · Trânsito e carta de condução$c$, $c$Carta por pontos: como funciona e como evitar a cassação$c$, $c$Cada carta de condução começa com 12 pontos. As contraordenações graves retiram 2 pontos, as muito graves 4 e os crimes rodoviários 6, com regras próprias para o álcool. Com poucos pontos, o condutor tem de fazer formação e, depois, novo exame teórico. Se chegar a zero, a carta é cassada e só pode tirar nova carta passados dois anos. Três anos sem infrações graves dão 3 pontos extra.$c$, $c$## Perder pontos
- **Contraordenação grave:** 2 pontos.
- **Contraordenação muito grave:** 4 pontos.
- **Crime rodoviário:** 6 pontos.
- **Álcool:** 3 pontos na grave e 5 na muito grave (veja [condução sob o efeito de álcool](/guias/conducao-sob-efeito-de-alcool)).
- Os pontos só são retirados quando a decisão se torna definitiva.

## Poucos pontos
- **5 ou 4 pontos:** formação de segurança rodoviária obrigatória.
- **3 ou menos:** novo exame teórico.
- Não comparecer ou reprovar pode levar à cassação.

## Cassação
- Com zero pontos, a carta é cassada.
- Só pode obter nova carta passados dois anos, repetindo o processo de habilitação.

## Ganhar pontos
- Três anos sem contraordenações graves ou muito graves nem crimes rodoviários: mais 3 pontos, até 15.
- Formação voluntária na revalidação pode dar mais 1 ponto.

## Consultar os pontos
Os pontos podem ser consultados online, no portal das carteiras de condução.

## Defender os pontos
Cada infração grave contestada com sucesso evita a perda de pontos. Veja [como contestar](/guias/contestar-multa-de-transito) e [recorrer para tribunal](/guias/recurso-multa-tribunal).$c$, $c$[{"q": "Quantos pontos tem uma carta de condução?", "a": "12 pontos no início. Pode chegar a 15 com a bonificação de três anos sem infrações graves, e a 16 com formação voluntária."}, {"q": "Perdi a carta por falta de pontos. Quando posso voltar a conduzir?", "a": "Com a cassação, só pode obter nova carta passados dois anos, repetindo o processo para tirar a carta."}]$c$::jsonb, 'rascunho', 16),
  ($c$recurso-multa-tribunal$c$, 'pt', 'guia', 'penal/transito-e-carta', 'Albufeira', $c$Recorrer da multa para tribunal$c$, $c$Recorrer de uma multa de trânsito para tribunal: impugnação judicial$c$, $c$Como impugnar em tribunal a decisão de uma multa de trânsito em Portugal: prazo, onde se entrega, o que pode mudar, julgamento e efeito na inibição de conduzir.$c$, $c$Guia · Trânsito e carta de condução$c$, $c$Recorrer da multa para tribunal$c$, $c$Se a entidade administrativa mantiver a multa ou aplicar inibição de conduzir, pode impugnar a decisão em tribunal. O recurso é entregue, em regra, à entidade que decidiu, que o envia para o tribunal, num prazo curto indicado na decisão. O juiz pode absolver, reduzir a coima ou a inibição, ou manter a decisão. Enquanto o recurso corre, a decisão em regra não é executada.$c$, $c$## Quando faz sentido
- Quando há argumentos fortes que a entidade não aceitou.
- Quando a inibição de conduzir tem consequências graves, por exemplo no trabalho.
- Quando há erros de procedimento ou prescrição (veja [prescrição das multas](/guias/prescricao-de-multas-de-transito)).

## Como se faz
- Por escrito, com os fundamentos e as provas.
- Entregue à entidade que tomou a decisão, no prazo indicado na própria decisão.
- A entidade envia o processo para o tribunal.

## No tribunal
- O juiz pode decidir com base no processo ou marcar audiência, com testemunhas.
- Pode absolver, alterar a coima ou a inibição, ou manter a decisão.
- Da sentença pode haver recurso em casos limitados.

## Custos
Há custas judiciais se perder. Ponderar o valor da coima, o risco de inibição e os pontos ajuda a decidir.

## Veja também
[Como contestar uma multa](/guias/contestar-multa-de-transito), [inibição de conduzir](/guias/inibicao-de-conduzir) e [como funciona um processo-crime](/guias/processo-crime-como-funciona), para os casos que são crime.$c$, $c$[{"q": "Quanto tempo tenho para recorrer da decisão da multa?", "a": "O prazo é curto e vem indicado na própria decisão. Conte-o a partir da notificação e não deixe para o fim."}, {"q": "Enquanto o recurso decorre, posso continuar a conduzir?", "a": "Em regra, sim: a impugnação judicial suspende a execução da decisão até o tribunal decidir."}]$c$::jsonb, 'rascunho', 17),
  ($c$prescricao-de-multas-de-transito$c$, 'pt', 'guia', 'penal/transito-e-carta', 'Albufeira', $c$Prescrição das multas$c$, $c$Prescrição das multas de trânsito: quando deixam de poder ser cobradas$c$, $c$Quando prescrevem as multas de trânsito em Portugal: prazo do processo e da coima, o que interrompe e suspende a prescrição e como invocá-la.$c$, $c$Guia · Trânsito e carta de condução$c$, $c$Prescrição das multas de trânsito$c$, $c$Um processo por contraordenação rodoviária não pode arrastar-se indefinidamente: em regra, extingue-se por prescrição quando passam dois anos sobre a infração, com interrupções e suspensões previstas na lei, como a notificação do arguido ou a decisão. A coima já aplicada também prescreve, se não for cobrada a tempo. A prescrição tem de ser verificada caso a caso e invocada na defesa ou no recurso.$c$, $c$## Prazos
- **Processo:** em regra, dois anos sobre a prática da infração, com interrupções e suspensões.
- **Coima e sanção acessória já decididas:** prescrevem se não forem executadas no prazo legal.

## O que interrompe ou suspende
- A notificação do arguido e outros atos do processo.
- A decisão da entidade administrativa.
- O recurso para tribunal.
- Mesmo com interrupções, há um limite máximo de duração.

## Como invocar
- Na defesa escrita ou no recurso, com as datas do processo (veja [como contestar](/guias/contestar-multa-de-transito)).
- A entidade ou o tribunal deve declarar a prescrição quando ela se verifica.

## Cuidado
Um pagamento feito encerra o assunto: não pode pedir a devolução invocando prescrição depois.

## Veja também
[Recorrer para tribunal](/guias/recurso-multa-tribunal) e, para outras dívidas, [prazos de prescrição](/guias/prazos-de-prescricao).$c$, $c$[{"q": "Uma multa de há três anos ainda pode ser cobrada?", "a": "Depende das datas do processo. Em regra, o processo prescreve dois anos após a infração, mas há interrupções e suspensões. Convém analisar a notificação e as datas antes de pagar."}, {"q": "A prescrição é aplicada automaticamente?", "a": "Deve ser declarada pela entidade ou pelo tribunal, mas é prudente invocá-la expressamente na defesa ou no recurso."}]$c$::jsonb, 'rascunho', 18),
  ($c$multas-estrangeiros-e-carta-estrangeira$c$, 'pt', 'guia', 'penal/transito-e-carta', 'Albufeira', $c$Multas a estrangeiros$c$, $c$Multas a estrangeiros, carros alugados e cartas estrangeiras$c$, $c$Multas de trânsito em Portugal para turistas e residentes estrangeiros: pagamento no local, carros alugados, cobrança noutro país da UE e troca de carta estrangeira.$c$, $c$Guia · Trânsito e carta de condução$c$, $c$Multas a estrangeiros, carros alugados e cartas estrangeiras$c$, $c$Turistas e residentes estrangeiros estão sujeitos às mesmas regras de trânsito. Quem não reside em Portugal e é fiscalizado na estrada pode ter de pagar a coima ou um depósito no momento. Nos carros alugados, a empresa de aluguer identifica o cliente e a multa segue para ele, mesmo depois de regressar a casa. Quem passa a residir em Portugal com carta estrangeira tem de cumprir prazos para continuar a conduzir ou para a trocar.$c$, $c$## Fiscalização na estrada
- Condutores não residentes podem ter de pagar a coima ou fazer um depósito no momento.
- Se não o fizerem, podem ser retidos documentos ou o veículo, até ao pagamento.
- O depósito não impede a defesa.

## Carros alugados
- A empresa de aluguer identifica o cliente como condutor.
- A empresa pode cobrar uma taxa administrativa por essa identificação, prevista no contrato.
- A notificação segue para a morada do cliente, também no estrangeiro (veja [identificar o condutor](/guias/identificar-o-condutor)).

## Multas enviadas para outros países
Entre países da União Europeia, as autoridades trocam dados dos veículos para notificar e cobrar certas infrações, como o excesso de velocidade ou o álcool.

## Residentes com carta estrangeira
- **Cartas da União Europeia:** são reconhecidas em Portugal; a morada deve ser comunicada ao IMT.
- **Outros países:** as regras dependem do país e de acordos com Portugal. Há prazos para continuar a conduzir e para pedir a troca. Confirme com o IMT logo que fixe residência.
- Conduzir com uma carta que já não é válida em Portugal equivale a conduzir sem carta.

## Veja também
[Acidente com carro alugado ou estrangeiro](/guias/acidente-com-carro-alugado-ou-estrangeiro) e [condução sob o efeito de álcool](/guias/conducao-sob-efeito-de-alcool). Atendemos em português, inglês e francês.$c$, $c$[{"q": "Recebi uma multa em casa, meses depois de umas férias no Algarve. É legítima?", "a": "Pode ser. A empresa de aluguer identifica o cliente e a notificação pode chegar meses depois. Confirme os dados da infração e o prazo, e responda dentro dele."}, {"q": "Vivo no Algarve com carta de fora da União Europeia. Posso continuar a conduzir?", "a": "Durante um período e em certas condições, sim, mas há prazos para pedir a troca. As regras mudam conforme o país. Confirme com o IMT logo que fixe residência."}]$c$::jsonb, 'rascunho', 19),
  ($c$advogado-multas-de-transito$c$, 'pt', 'guia', 'penal/transito-e-carta', 'Albufeira', $c$Preciso de advogado para uma multa?$c$, $c$Preciso de advogado para contestar uma multa de trânsito?$c$, $c$Quando compensa ter advogado numa multa de trânsito: infrações graves e muito graves, inibição de conduzir, poucos pontos, tribunal e motoristas profissionais.$c$, $c$Guia · Trânsito e carta de condução$c$, $c$Preciso de advogado para contestar uma multa de trânsito?$c$, $c$Para a maioria das multas leves, não: pagar pelo mínimo ou apresentar uma defesa simples costuma bastar. O advogado compensa quando está em causa a carta: infrações graves e muito graves, com inibição de conduzir e perda de pontos, condutores com poucos pontos, motoristas profissionais e recursos para tribunal. Nesses casos, a defesa pode evitar ou reduzir meses sem conduzir.$c$, $c$## Quando compensa
- Infrações graves e muito graves, com risco de [inibição de conduzir](/guias/inibicao-de-conduzir).
- Condutores com poucos pontos, perto da formação, do exame ou da cassação (veja [carta por pontos](/guias/carta-por-pontos)).
- Motoristas profissionais e quem precisa do carro para trabalhar.
- [Recurso para tribunal](/guias/recurso-multa-tribunal).
- Casos que são crime, como o álcool acima de 1,2 g/l (veja [condução sob o efeito de álcool](/guias/conducao-sob-efeito-de-alcool)).

## O que faz um advogado
- Analisa a notificação, os prazos e a prova, incluindo o radar.
- Decide entre pagar, depositar ou contestar (veja [pagar ou contestar](/guias/multa-pagar-ou-contestar)).
- Prepara a defesa e o pedido de suspensão da inibição.
- Verifica a prescrição e os erros de procedimento.
- Representa-o no tribunal.

## Honorários
Dependem da gravidade e de haver recurso para tribunal. Após a primeira consulta, enviamos uma proposta de honorários clara, antes de começar.

## Quando falar connosco
Logo que receba a notificação: o prazo de 15 dias úteis é curto. Atendemos em português, inglês e francês, presencialmente em Albufeira ou por videochamada. Veja [multa de trânsito: o que fazer](/guias/multa-de-transito-o-que-fazer) e a área de [Penal e Penitenciário](/servicos/penal-e-penitenciario).$c$, $c$[{"q": "Compensa pagar a um advogado por causa de uma multa?", "a": "Numa multa leve, normalmente não. Quando estão em causa meses de inibição de conduzir ou a perda da carta, a defesa costuma compensar."}, {"q": "Atendem estrangeiros com multas em Portugal?", "a": "Sim. Acompanhamos turistas e residentes estrangeiros, em português, inglês e francês, incluindo à distância através de procuração."}]$c$::jsonb, 'rascunho', 20)
on conflict (lang, slug) do nothing;
