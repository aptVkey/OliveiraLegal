-- Guias de Penal e Penitenciário (rascunho): o percurso de quem é arguido, detido ou vítima
-- (processo-crime, queixa, álcool ao volante, violência doméstica, suspensão do processo). Uma página por pergunta.
-- Revistos e publicados pela sócia em Backoffice → Páginas do site.
-- • A página de serviço Penal e Penitenciário e as suas traduções passam a ter o tema 'penal', que as liga aos guias.
-- • Não altera páginas que já existam com o mesmo endereço.
update public.site_pages set topic = 'penal'
where topic is null and kind = 'servico'
  and coalesce(translation_of, id) = (select id from public.site_pages where slug = 'penal-e-penitenciario' and lang = 'pt' and translation_of is null);

insert into public.site_pages (slug, lang, kind, topic, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, status, sort) values
  ($c$processo-crime-como-funciona$c$, 'pt', 'guia', 'penal', 'Albufeira', $c$Como funciona um processo-crime$c$, $c$Como funciona um processo-crime: inquérito, acusação e julgamento$c$, $c$As fases de um processo-crime em Portugal: queixa, inquérito, acusação ou arquivamento, instrução, julgamento e recurso, com os prazos para reagir.$c$, $c$Guia · Penal e Penitenciário$c$, $c$Como funciona um processo-crime em Portugal$c$, $c$Um processo-crime começa com uma queixa, uma participação ou o conhecimento direto pelas autoridades. Segue-se o inquérito, dirigido pelo Ministério Público, que termina com acusação ou arquivamento. Quem não concorde pode pedir a instrução, uma fase em que um juiz decide se o caso vai a julgamento. Muitos prazos para reagir são curtos, de 20 ou 30 dias, por isso é importante perceber cedo em que fase está o processo.$c$, $c$## 1. Início
- Por [queixa](/guias/queixa-crime) da vítima, por participação das autoridades ou porque a polícia presencia o crime.
- Alguns crimes só avançam com queixa da vítima; outros, os crimes públicos, avançam sempre.

## 2. Inquérito
- Dirigido pelo Ministério Público, com a ajuda da PSP, GNR ou Polícia Judiciária.
- Recolhem-se provas: testemunhas, documentos, perícias.
- Quem é suspeito pode ser [constituído arguido](/guias/fui-constituido-arguido).
- Termina com acusação, arquivamento ou, nos crimes menos graves, com a [suspensão provisória do processo](/guias/suspensao-provisoria-do-processo).

## 3. Instrução (facultativa)
- O arguido pode pedir a instrução para evitar o julgamento; a vítima constituída assistente pode pedi-la para contestar um arquivamento.
- O prazo para a pedir é, em regra, de 20 dias a contar da notificação.
- Um juiz de instrução decide se há indícios suficientes para levar o caso a julgamento.

## 4. Julgamento
- O arguido pode apresentar contestação e indicar testemunhas, em regra no prazo de 20 dias.
- Na audiência, produz-se a prova e o tribunal decide: absolvição ou condenação.
- Nos casos de flagrante delito, como a [condução sob o efeito de álcool](/guias/conducao-sob-efeito-de-alcool), pode haver julgamento em processo sumário, muito mais rápido.

## 5. Recurso
Da sentença pode recorrer-se para o Tribunal da Relação, em regra no prazo de 30 dias.

## Vítimas
A vítima pode intervir no processo como assistente e pedir indemnização. Veja [direitos da vítima de crime](/guias/vitima-de-crime-direitos).

## Quando falar com uma advogada
Logo que receba uma notificação, seja chamado a depor ou seja constituído arguido. Veja [preciso de advogado num processo-crime?](/guias/advogado-penal) e a área de [Penal e Penitenciário](/servicos/penal-e-penitenciario).$c$, $c$[{"q": "Quanto tempo demora um processo-crime?", "a": "Depende muito do caso. A lei fixa prazos indicativos para o inquérito, de seis a oito meses nos casos comuns, mas processos complexos demoram mais. Os casos de flagrante delito podem ser julgados em poucos dias."}, {"q": "Fui notificado pelo tribunal. Tenho de responder?", "a": "Depende da notificação. Algumas obrigam a comparecer, outras abrem um prazo para reagir. Leia com atenção a data e o prazo e procure aconselhamento logo que a receba."}]$c$::jsonb, 'rascunho', 1),
  ($c$fui-constituido-arguido$c$, 'pt', 'guia', 'penal', 'Albufeira', $c$Fui constituído arguido$c$, $c$Fui constituído arguido: o que significa, direitos e deveres$c$, $c$O que significa ser constituído arguido em Portugal: direitos (silêncio, advogado, informação), deveres, termo de identidade e residência e próximos passos.$c$, $c$Guia · Penal e Penitenciário$c$, $c$Fui constituído arguido: o que significa e o que fazer$c$, $c$Ser constituído arguido significa que a pessoa é formalmente suspeita num processo-crime. Não é uma acusação nem uma condenação: é um estatuto que dá direitos de defesa, como o de não responder a perguntas sobre os factos e o de ser assistido por advogado. Em regra, o arguido presta termo de identidade e residência, comprometendo-se a comparecer quando for chamado e a comunicar mudanças de morada.$c$, $c$## Direitos do arguido
- Ser informado dos factos de que é suspeito e dos seus direitos.
- Não responder a perguntas sobre os factos, sem que o silêncio o possa prejudicar.
- Escolher um advogado ou pedir a nomeação de um defensor, e falar com ele em privado.
- Apresentar provas e requerer diligências.
- Ter intérprete gratuito, se não falar português.

## Deveres do arguido
- Comparecer quando for convocado pelo Ministério Público, pelo juiz ou pela polícia.
- Responder com verdade sobre a sua identidade.
- Cumprir as medidas de coação que lhe forem aplicadas.

## Termo de identidade e residência
É a medida de coação mais leve. O arguido indica uma morada para notificações e compromete-se a comparecer e a não mudar de casa, ou a ausentar-se mais de cinco dias, sem comunicar. As notificações enviadas para essa morada consideram-se feitas.

## Interrogatório
- Pode ser ouvido pela polícia, pelo Ministério Público ou por um juiz.
- Antes de falar, convém falar com um advogado: o que disser pode ser usado no processo.

## O que acontece depois
O inquérito continua e termina com acusação, arquivamento ou [suspensão provisória do processo](/guias/suspensao-provisoria-do-processo). Veja [como funciona um processo-crime](/guias/processo-crime-como-funciona).

## Se foi detido
As regras da detenção são diferentes e os prazos muito curtos. Veja [fui detido: o que acontece](/guias/fui-detido-o-que-acontece).

## Quando falar com uma advogada
Antes do primeiro interrogatório, se possível. Veja a área de [Penal e Penitenciário](/servicos/penal-e-penitenciario).$c$, $c$[{"q": "Ser arguido fica no registo criminal?", "a": "Não. Ser constituído arguido não é uma condenação e não consta do certificado de registo criminal. Só as condenações ficam registadas."}, {"q": "Posso recusar-me a responder?", "a": "Sim. O arguido tem direito ao silêncio sobre os factos, e esse silêncio não pode ser usado contra ele. Tem, no entanto, de responder com verdade sobre a sua identidade."}]$c$::jsonb, 'rascunho', 2),
  ($c$fui-detido-o-que-acontece$c$, 'pt', 'guia', 'penal', 'Albufeira', $c$Detenção: as primeiras 48 horas$c$, $c$Detenção em Portugal: o que acontece nas primeiras 48 horas$c$, $c$Os direitos de quem é detido em Portugal: advogado, aviso à família e ao consulado, intérprete, apresentação a um juiz em 48 horas e medidas de coação.$c$, $c$Guia · Penal e Penitenciário$c$, $c$Fui detido: o que acontece nas primeiras 48 horas$c$, $c$Quem é detido em Portugal tem de ser apresentado a um juiz no prazo máximo de 48 horas, que decide se mantém a detenção e que medidas de coação aplica. Desde o primeiro momento, o detido tem direito a ser informado do motivo, a falar com um advogado, a avisar um familiar e, se for estrangeiro, a contactar o consulado e a ter intérprete. Também tem direito a não prestar declarações sobre os factos.$c$, $c$## Direitos de quem é detido
- Ser informado do motivo da detenção.
- Ser assistido por advogado, escolhido ou nomeado, e falar com ele em privado.
- Avisar um familiar ou pessoa de confiança.
- Estrangeiros: comunicar com o consulado e ter intérprete gratuito.
- Não responder a perguntas sobre os factos.

## Quando há detenção
- Em flagrante delito, por exemplo na [condução com álcool](/guias/conducao-sob-efeito-de-alcool) acima de 1,2 g/l.
- Por mandado de um juiz ou do Ministério Público.

## Nas 48 horas
- O detido é apresentado a um juiz para primeiro interrogatório judicial, com advogado presente.
- Nos casos de flagrante delito por crimes menos graves, pode ser apresentado para julgamento em processo sumário ou libertado com notificação para comparecer.

## Medidas de coação
O juiz pode aplicar, consoante a gravidade e os riscos de fuga, de continuação da atividade criminosa ou de perturbação da prova:
- Termo de identidade e residência.
- Caução.
- Apresentações periódicas na polícia.
- Proibição de contactos, de sair do país ou de frequentar certos locais.
- Obrigação de permanência na habitação, com vigilância eletrónica.
- Prisão preventiva, só nos crimes mais graves e quando as outras medidas não bastam.

## Turistas e estrangeiros
Um turista detido no Algarve tem os mesmos direitos. Se lhe for aplicada a proibição de sair do país, não pode regressar a casa até à decisão do processo ou à alteração da medida. Por isso, a defesa nos primeiros dias é decisiva.

## Família de quem foi detido
Contacte uma advogada de imediato: pode acompanhar o detido no interrogatório e informar a família sobre os passos seguintes. Veja a área de [Penal e Penitenciário](/servicos/penal-e-penitenciario).$c$, $c$[{"q": "Quanto tempo pode alguém ficar detido sem ver um juiz?", "a": "No máximo 48 horas. Dentro desse prazo, o detido tem de ser libertado ou apresentado a um juiz, que decide sobre a detenção e as medidas de coação."}, {"q": "Um estrangeiro detido em Portugal tem direito a intérprete?", "a": "Sim, gratuitamente, e tem também direito a que o consulado do seu país seja informado da detenção."}]$c$::jsonb, 'rascunho', 3),
  ($c$queixa-crime$c$, 'pt', 'guia', 'penal', 'Albufeira', $c$Apresentar queixa-crime$c$, $c$Queixa-crime: como apresentar, onde, prazo de 6 meses e custos$c$, $c$Como apresentar uma queixa-crime em Portugal: na PSP, GNR, Ministério Público ou online, prazo de seis meses, crimes públicos, semipúblicos e particulares.$c$, $c$Guia · Penal e Penitenciário$c$, $c$Como apresentar uma queixa-crime$c$, $c$Uma queixa-crime pode ser apresentada na PSP, na GNR, na Polícia Judiciária, no Ministério Público ou, para alguns crimes, online. Em muitos crimes, como ofensas à integridade física simples, ameaças ou furtos simples, a queixa tem de ser feita no prazo de seis meses a contar do dia em que a vítima soube do crime e de quem o cometeu. Nos crimes públicos, como a violência doméstica ou o roubo, o processo avança mesmo sem queixa.$c$, $c$## Onde apresentar
- Em qualquer esquadra da PSP ou posto da GNR.
- Nos serviços do Ministério Público.
- Online, através do sistema de queixa eletrónica, para alguns crimes.
- Por escrito, através de advogado, com a descrição dos factos e a indicação das provas.

## O que incluir
- Data, local e descrição dos factos.
- Identificação de quem os cometeu, se for conhecida.
- Testemunhas, fotografias, mensagens, relatórios médicos e outros documentos.

## Tipos de crime
- **Públicos:** o processo avança sem queixa, por exemplo na violência doméstica ou no roubo.
- **Semipúblicos:** exigem queixa no prazo de seis meses, por exemplo ofensas à integridade física simples, ameaças ou furto simples. A queixa pode ser retirada até à sentença.
- **Particulares:** exigem queixa, constituição de assistente e acusação pela própria vítima, por exemplo nas injúrias e na difamação.

## Depois da queixa
O Ministério Público abre um inquérito e investiga. A vítima pode constituir-se assistente para intervir no processo e pedir indemnização. Veja [direitos da vítima de crime](/guias/vitima-de-crime-direitos).

## Custos
Apresentar queixa é gratuito. A constituição de assistente implica o pagamento de uma taxa de justiça, salvo se a vítima tiver apoio judiciário.

## Veja também
[Como funciona um processo-crime](/guias/processo-crime-como-funciona) e, em situações de violência na família, [violência doméstica](/guias/violencia-domestica).$c$, $c$[{"q": "Quanto tempo tenho para apresentar queixa?", "a": "Nos crimes semipúblicos e particulares, seis meses a contar do dia em que soube do crime e de quem o cometeu. Nos crimes públicos, não há esse prazo, mas o crime pode prescrever."}, {"q": "Posso retirar a queixa depois de a apresentar?", "a": "Nos crimes semipúblicos e particulares, sim, até à sentença em primeira instância, desde que o arguido não se oponha. Nos crimes públicos, a desistência não põe fim ao processo."}]$c$::jsonb, 'rascunho', 4),
  ($c$conducao-sob-efeito-de-alcool$c$, 'pt', 'guia', 'penal', 'Albufeira', $c$Condução sob efeito de álcool$c$, $c$Condução sob o efeito de álcool: coimas, crime e carta de condução$c$, $c$Taxas de álcool ao volante em Portugal: contraordenação entre 0,5 e 1,2 g/l, crime a partir de 1,2 g/l, coimas, inibição de conduzir, pontos e processo sumário.$c$, $c$Guia · Penal e Penitenciário$c$, $c$Condução sob o efeito de álcool: o que arrisca$c$, $c$Em Portugal, conduzir com uma taxa de álcool no sangue de 0,5 g/l ou mais é uma contraordenação, com coima, inibição de conduzir e perda de pontos. A partir de 1,2 g/l é crime, punido com prisão até um ano ou multa e com proibição de conduzir de três meses a três anos. Para condutores com carta há menos de três anos e para motoristas profissionais, o limite é de 0,2 g/l. Quem for apanhado em flagrante pode ser julgado em poucos dias.$c$, $c$## Escalões
- **0,5 a menos de 0,8 g/l:** contraordenação grave. Coima de 250 € a 1 250 €, inibição de conduzir de 1 mês a 1 ano e perda de 3 pontos.
- **0,8 a menos de 1,2 g/l:** contraordenação muito grave. Coima de 500 € a 2 500 €, inibição de conduzir de 2 meses a 2 anos e perda de 5 pontos.
- **1,2 g/l ou mais:** crime. Prisão até 1 ano ou multa até 120 dias, proibição de conduzir de 3 meses a 3 anos e perda de 6 pontos.
- **Carta há menos de 3 anos e motoristas profissionais:** limite de 0,2 g/l.

## Recusar o teste
Recusar o teste de álcool é crime de desobediência, com penas semelhantes às da condução com 1,2 g/l ou mais. O condutor tem direito a contraprova, por um novo teste ou por análise ao sangue.

## O que acontece no crime
- Em flagrante, o condutor pode ser detido e apresentado a julgamento em processo sumário, muitas vezes no próprio dia ou em poucos dias (veja [detenção](/guias/fui-detido-o-que-acontece)).
- Nos primeiros casos, é muitas vezes possível a [suspensão provisória do processo](/guias/suspensao-provisoria-do-processo): o processo é arquivado se o condutor cumprir certas condições, que incluem, em regra, um período sem conduzir.
- Com condenação, a proibição de conduzir é obrigatória e a carta tem de ser entregue no prazo fixado.

## Condutores estrangeiros
As mesmas regras aplicam-se a turistas e residentes com carta estrangeira. A proibição de conduzir aplica-se em Portugal, e o processo pode ser comunicado ao país que emitiu a carta.

## Quando falar com uma advogada
Logo após a fiscalização e antes do julgamento: a defesa nos primeiros dias pode evitar a condenação. Veja a área de [Penal e Penitenciário](/servicos/penal-e-penitenciario).$c$, $c$[{"q": "A partir de que taxa de álcool é crime?", "a": "A partir de 1,2 g/l. Abaixo disso, entre 0,5 e 1,2 g/l, é contraordenação, com coima, inibição de conduzir e perda de pontos."}, {"q": "Posso evitar a condenação se for a primeira vez?", "a": "Muitas vezes, sim, através da suspensão provisória do processo. O processo é arquivado se cumprir as condições fixadas, que normalmente incluem não conduzir durante um período e entregar um valor a uma instituição."}]$c$::jsonb, 'rascunho', 5),
  ($c$violencia-domestica$c$, 'pt', 'guia', 'penal', 'Albufeira', $c$Violência doméstica$c$, $c$Violência doméstica: como pedir ajuda, queixa e proteção$c$, $c$O que fazer numa situação de violência doméstica em Portugal: números de emergência e apoio, queixa, estatuto de vítima, medidas de proteção, casa e filhos.$c$, $c$Guia · Penal e Penitenciário$c$, $c$Violência doméstica: como pedir ajuda e proteção$c$, $c$Em perigo imediato, ligue 112. A violência doméstica é um crime público em Portugal: o processo avança mesmo sem queixa da vítima, e qualquer pessoa pode denunciá-la. Abrange maus-tratos físicos e psicológicos, ameaças, controlo, restrições à liberdade e ofensas sexuais, entre cônjuges, ex-cônjuges, namorados, pais e filhos ou outras pessoas que vivam juntas. A vítima tem direito a proteção, apoio e informação.$c$, $c$## Pedir ajuda
- **112:** emergência.
- **Serviço de Informação a Vítimas de Violência Doméstica:** linha gratuita 800 202 148, disponível 24 horas, e SMS 3060.
- **APAV:** linha de apoio à vítima 116 006, gratuita.
- PSP e GNR têm equipas especializadas para estes casos.

## O que conta como violência doméstica
- Agressões físicas, mesmo que não deixem marcas.
- Insultos, humilhações, ameaças e intimidação repetidos.
- Controlo do dinheiro, do telemóvel, das saídas ou dos contactos.
- Ofensas sexuais.
- É crime punido com prisão de 1 a 5 anos, agravada quando é praticado na presença de menores ou no domicílio da vítima.

## Estatuto de vítima
Depois da denúncia, é atribuído o estatuto de vítima, que dá direito a informação sobre o processo, apoio psicológico e social, proteção e, em certos casos, acolhimento numa casa de abrigo.

## Medidas de proteção
O tribunal pode, de forma urgente:
- Afastar o agressor da casa de morada de família.
- Proibir contactos com a vítima, com vigilância eletrónica.
- Aplicar outras medidas de coação e, nos casos mais graves, prisão preventiva.

## Filhos e casa
- A violência doméstica pesa nas decisões sobre os filhos: pode afastar o exercício conjunto das responsabilidades parentais (veja [regulação das responsabilidades parentais](/guias/regulacao-responsabilidades-parentais)).
- É também fundamento para o divórcio, mesmo sem acordo (veja [divórcio sem consentimento](/guias/divorcio-sem-consentimento)).

## Quando falar com uma advogada
A advogada pode acompanhar a vítima como assistente no processo-crime, pedir indemnização e tratar em paralelo do divórcio, da casa e dos filhos. Veja [direitos da vítima de crime](/guias/vitima-de-crime-direitos) e a área de [Penal e Penitenciário](/servicos/penal-e-penitenciario).$c$, $c$[{"q": "A vítima pode desistir da queixa de violência doméstica?", "a": "Não. A violência doméstica é um crime público, e o processo continua mesmo que a vítima não queira prosseguir. A vítima pode, em certos casos, pedir a suspensão provisória do processo."}, {"q": "A violência psicológica também é violência doméstica?", "a": "Sim. Insultos, humilhações, ameaças e controlo repetidos podem constituir crime de violência doméstica, mesmo sem agressões físicas."}]$c$::jsonb, 'rascunho', 6),
  ($c$suspensao-provisoria-do-processo$c$, 'pt', 'guia', 'penal', 'Albufeira', $c$Suspensão provisória do processo$c$, $c$Suspensão provisória do processo: evitar julgamento e condenação$c$, $c$Como funciona a suspensão provisória do processo em Portugal: crimes até 5 anos, requisitos, injunções, duração até 2 anos e arquivamento sem condenação.$c$, $c$Guia · Penal e Penitenciário$c$, $c$Suspensão provisória do processo: evitar o julgamento$c$, $c$A suspensão provisória do processo permite evitar o julgamento em crimes menos graves, puníveis com prisão até cinco anos. O Ministério Público, com a concordância do juiz de instrução, do arguido e do assistente, suspende o processo durante um período, em regra até dois anos, e fixa condições a cumprir, como pagar uma indemnização ou entregar um valor a uma instituição. Se o arguido cumprir, o processo é arquivado e não há condenação.$c$, $c$## Requisitos
- Crime punível com prisão até cinco anos ou com pena diferente da prisão.
- Concordância do arguido e do assistente, se houver.
- Concordância do juiz de instrução.
- Não ter condenação anterior nem suspensão provisória anterior por crime da mesma natureza.
- Culpa diminuta e condições que bastem para responder às exigências de prevenção.

## Condições habituais
- Indemnizar a vítima.
- Entregar um valor ao Estado ou a uma instituição de solidariedade.
- Prestar serviço de interesse público.
- Não frequentar certos locais ou não contactar certas pessoas.
- Nos crimes rodoviários, um período de proibição de conduzir (veja [condução sob o efeito de álcool](/guias/conducao-sob-efeito-de-alcool)).

## Como pedir
Pode ser proposta pelo Ministério Público ou pedida pelo arguido ou pelo assistente durante o inquérito ou, mais tarde, na instrução. Uma proposta bem preparada, com as condições já pensadas, aumenta as hipóteses de ser aceite.

## Efeitos
- Durante a suspensão, o processo fica parado e o prazo de prescrição não corre.
- Se as condições forem cumpridas, o processo é arquivado e não pode ser reaberto.
- Se não forem, o processo prossegue para acusação e julgamento.
- Não é uma condenação, por isso não fica como antecedente no certificado de registo criminal.

## Violência doméstica
Nos casos de violência doméstica, a suspensão pode ser pedida pela vítima, com regras próprias (veja [violência doméstica](/guias/violencia-domestica)).

## Quando falar com uma advogada
Logo que seja constituído arguido: é no inquérito que a suspensão é mais fácil de negociar. Veja [fui constituído arguido](/guias/fui-constituido-arguido) e a área de [Penal e Penitenciário](/servicos/penal-e-penitenciario).$c$, $c$[{"q": "A suspensão provisória fica no registo criminal?", "a": "Não é uma condenação, por isso não consta do certificado de registo criminal como antecedente. Fica, no entanto, registada para efeitos de impedir uma nova suspensão por crime da mesma natureza."}, {"q": "O que acontece se não cumprir as condições?", "a": "O processo é retomado e segue para acusação e julgamento. O que já tiver pago ou cumprido não é devolvido."}]$c$::jsonb, 'rascunho', 7),
  ($c$vitima-de-crime-direitos$c$, 'pt', 'guia', 'penal', 'Albufeira', $c$Direitos da vítima de crime$c$, $c$Vítima de crime: direitos, assistente e pedido de indemnização$c$, $c$Direitos de quem é vítima de um crime em Portugal: informação, proteção, constituição de assistente, pedido de indemnização civil, apoio e vítimas estrangeiras.$c$, $c$Guia · Penal e Penitenciário$c$, $c$Sou vítima de um crime: que direitos tenho$c$, $c$A vítima de um crime tem direito a ser informada sobre o processo, a ser protegida e a ser indemnizada. Pode intervir ativamente constituindo-se assistente, o que lhe permite apresentar provas, acusar e recorrer. O pedido de indemnização pelos danos sofridos faz-se, em regra, dentro do próprio processo-crime, até 20 dias depois de ser notificada da acusação.$c$, $c$## Direitos da vítima
- Ser informada sobre o andamento do processo e sobre a libertação do arguido, quando relevante.
- Proteção contra intimidação e represálias.
- Intérprete e tradução dos atos essenciais, se não falar português.
- Apoio de organizações como a APAV (116 006).

## Assistente
- A vítima pode constituir-se assistente, com advogado, e paga uma taxa de justiça, salvo se tiver apoio judiciário.
- Como assistente, pode apresentar provas, acusar, pedir a instrução se o processo for arquivado e recorrer das decisões.
- Nos crimes particulares, como a injúria e a difamação, ser assistente é obrigatório.

## Pedido de indemnização
- Os danos patrimoniais e não patrimoniais pedem-se, em regra, no processo-crime.
- A vítima deve manifestar a intenção de pedir indemnização e apresentar o pedido no prazo de 20 dias depois de notificada da acusação.
- Em certos crimes violentos e de violência doméstica, se o autor não pagar, o Estado pode adiantar uma indemnização, através da Comissão de Proteção às Vítimas de Crimes.

## Vítimas estrangeiras
Turistas vítimas de crime no Algarve podem apresentar queixa em Portugal e acompanhar o processo à distância, através de advogado com procuração. Também podem apresentar queixa no seu país, que a transmite a Portugal, no caso de países da União Europeia.

## Veja também
[Queixa-crime](/guias/queixa-crime), [como funciona um processo-crime](/guias/processo-crime-como-funciona) e [violência doméstica](/guias/violencia-domestica).

## Quando falar com uma advogada
Antes de apresentar queixa, quando o crime causou danos relevantes, e sempre que queira acompanhar o processo como assistente. Veja a área de [Penal e Penitenciário](/servicos/penal-e-penitenciario).$c$, $c$[{"q": "Preciso de advogado para pedir indemnização?", "a": "Depende do valor. Em pedidos de valor mais elevado, a representação por advogado é obrigatória. Mesmo quando não é, um advogado ajuda a provar e a quantificar os danos."}, {"q": "Fui vítima de um crime durante as férias no Algarve. Tenho de voltar a Portugal?", "a": "Nem sempre. Com um advogado em Portugal e uma procuração, pode acompanhar o processo à distância. Pode ser necessário depor, o que por vezes se faz por videoconferência."}]$c$::jsonb, 'rascunho', 8),
  ($c$advogado-penal$c$, 'pt', 'guia', 'penal', 'Albufeira', $c$Preciso de advogado penal?$c$, $c$Preciso de advogado num processo-crime? Quando é obrigatório$c$, $c$Quando é obrigatório e quando compensa ter advogado num processo-crime em Portugal: arguido, detenção, julgamento, vítima, assistente, defensor oficioso e honorários.$c$, $c$Guia · Penal e Penitenciário$c$, $c$Preciso de advogado num processo-crime?$c$, $c$Em muitos atos do processo-crime, o advogado é obrigatório: no primeiro interrogatório de um arguido detido, na instrução, no julgamento e nos recursos. Se o arguido não escolher advogado, é-lhe nomeado um defensor oficioso. Mas a defesa começa antes: o que se diz no primeiro interrogatório e as decisões tomadas no inquérito muitas vezes decidem o resultado. Para as vítimas, o advogado é necessário para intervir como assistente.$c$, $c$## Para quem é arguido
- Preparar o interrogatório e decidir se presta declarações (veja [fui constituído arguido](/guias/fui-constituido-arguido)).
- Acompanhar a detenção e o primeiro interrogatório judicial (veja [detenção](/guias/fui-detido-o-que-acontece)).
- Negociar a [suspensão provisória do processo](/guias/suspensao-provisoria-do-processo).
- Pedir a instrução, contestar a acusação e defender em julgamento.
- Recorrer da sentença.

## Para quem é vítima
- Preparar a [queixa-crime](/guias/queixa-crime).
- Constituir-se assistente e acompanhar o processo.
- Pedir indemnização (veja [direitos da vítima de crime](/guias/vitima-de-crime-direitos)).

## Defensor oficioso e apoio judiciário
Quem não tem meios pode pedir apoio judiciário à Segurança Social e ter um advogado nomeado. O arguido sem advogado escolhido tem sempre um defensor nomeado nos atos em que a lei o exige.

## Honorários
Dependem da complexidade do processo, da fase em que está e de haver julgamento. Após a primeira consulta, enviamos uma proposta de honorários clara, antes de começar.

## Quando falar connosco
O mais cedo possível: logo após uma notificação, uma fiscalização ou uma detenção. Atendemos em português, inglês e francês, presencialmente em Albufeira ou por videochamada. Veja [como funciona um processo-crime](/guias/processo-crime-como-funciona) e a área de [Penal e Penitenciário](/servicos/penal-e-penitenciario).$c$, $c$[{"q": "Posso ir a julgamento sem advogado?", "a": "Não, na generalidade dos casos. Se o arguido não tiver advogado, o tribunal nomeia-lhe um defensor. Ter um advogado escolhido desde o início permite preparar a defesa com mais tempo."}, {"q": "Atendem turistas ou estrangeiros com processos no Algarve?", "a": "Sim. Acompanhamos arguidos e vítimas estrangeiros, em português, inglês e francês, incluindo à distância através de procuração."}]$c$::jsonb, 'rascunho', 9)
on conflict (lang, slug) do nothing;
