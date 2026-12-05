-- Conteúdo inicial das 6 páginas de serviço (rascunho): revisto e publicado pela sócia no backoffice
-- (Backoffice → Páginas do site). Não altera páginas que já existam com o mesmo endereço.
insert into public.site_pages (slug, kind, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, status, sort) values
  ($c$direito-imobiliario$c$, 'servico', 'Albufeira', $c$Direito Imobiliário$c$, $c$Advogada de Direito Imobiliário em Albufeira | Margarida A. Oliveira$c$, $c$Compra e venda, arrendamento, licenciamento e alojamento local em Albufeira e no Algarve. Acompanhamento jurídico do contrato-promessa à escritura.$c$, $c$Áreas de prática · Albufeira, Algarve$c$, $c$Direito Imobiliário em Albufeira$c$, $c$Comprar, vender ou arrendar um imóvel é uma das decisões com maior impacto no seu património. Acompanhamos particulares, investidores e empresas em todas as fases, para que cada passo seja dado com segurança jurídica.$c$, $c$## Como podemos ajudar
- **Compra e venda de imóveis**: verificação prévia da situação do imóvel, preparação ou revisão do contrato-promessa e acompanhamento até à escritura ou ao documento particular autenticado.
- **Arrendamento** habitacional e não habitacional: redação e revisão de contratos, atualização de rendas, incumprimento e cessação do contrato.
- **Licenciamento e regularização**: licença de utilização, obras e questões urbanísticas junto da Câmara Municipal.
- **Alojamento local**: enquadramento jurídico da atividade, contratos e questões de condomínio.
- **Condomínio**: assembleias, regulamentos e conflitos entre condóminos.
- **Clientes estrangeiros**: apoio a quem compra casa em Portugal, incluindo a obtenção do NIF e a articulação com bancos e notários.

## O que verificamos antes de uma compra
- Certidão permanente do registo predial: quem é o proprietário e se existem hipotecas, penhoras ou outros ónus.
- Caderneta predial e situação fiscal do imóvel.
- Licença de utilização e conformidade com o projeto aprovado.
- Ficha técnica da habitação e certificado energético, quando aplicáveis.
- Dívidas ao condomínio e regulamento do condomínio.

## Como trabalhamos
Começamos por uma consulta para perceber o negócio, os prazos e as suas prioridades. Depois apresentamos uma proposta de honorários clara e acompanhamos o processo até ao fim, com contacto direto com a advogada responsável.

Se surgir um litígio, por exemplo com o vendedor, o construtor ou o senhorio, damos seguimento na área de [Contencioso e Arbitragem](/servicos/contencioso-e-arbitragem).$c$, $c$[{"q": "Em que fase devo contactar a advogada?", "a": "Idealmente antes de assinar o contrato-promessa ou de entregar qualquer sinal. É nessa fase que se verificam o registo, as licenças e as condições do negócio, e que se definem as cláusulas que protegem o comprador ou o vendedor."}, {"q": "Acompanham a escritura?", "a": "Sim. Preparamos a documentação, articulamos com o notário ou tratamos do documento particular autenticado, e acompanhamos o cliente no ato."}, {"q": "Fazem contratos de arrendamento?", "a": "Sim. Redigimos e revemos contratos de arrendamento habitacional e não habitacional e acompanhamos situações de incumprimento, atualização de rendas e cessação do contrato."}]$c$::jsonb, 'rascunho', 1),
  ($c$comercial-e-societario$c$, 'servico', 'Albufeira', $c$Comercial e Societário$c$, $c$Direito Comercial e Societário em Albufeira | Margarida A. Oliveira$c$, $c$Constituição de sociedades, pactos sociais, cessão de quotas e contratos comerciais para empresas em Albufeira e no Algarve. Apoio jurídico próximo e claro.$c$, $c$Áreas de prática · Albufeira, Algarve$c$, $c$Direito Comercial e Societário em Albufeira$c$, $c$Apoiamos empresários e empresas desde a constituição da sociedade até às decisões do dia a dia: contratos, sócios, gerência e reorganizações. O objetivo é prevenir conflitos e dar segurança a cada decisão.$c$, $c$## Como podemos ajudar
- **Constituição de sociedades** e escolha do tipo de sociedade mais adequado: sociedade por quotas, sociedade unipessoal por quotas ou sociedade anónima.
- **Pactos sociais e acordos parassociais**, entrada e saída de sócios.
- **Cessão de quotas**, aumentos de capital e alterações ao contrato de sociedade.
- **Assembleias gerais**, atas e deveres da gerência.
- **Contratos comerciais**: prestação de serviços, fornecimento, distribuição, arrendamento comercial e trespasse.
- **Cobrança de créditos** e negociação com clientes e fornecedores.

## Empresas do turismo e da restauração
Grande parte das empresas do Algarve trabalha no turismo e na restauração. Acompanhamos contratos de exploração, trespasses e arrendamentos de estabelecimentos, bem como as relações com fornecedores e parceiros.

## Acompanhamento continuado
Para empresas que precisam de apoio regular, podemos acordar um acompanhamento com condições definidas à partida: a empresa sabe com quem fala, o que está incluído e quanto paga.

As questões laborais da empresa são tratadas na área de [Direito do Trabalho](/servicos/direito-do-trabalho).$c$, $c$[{"q": "Que tipo de sociedade devo constituir?", "a": "Depende do número de sócios, do capital, do risco do negócio e dos planos de crescimento. Na sociedade por quotas e na sociedade unipessoal por quotas, a responsabilidade dos sócios fica, em regra, limitada ao capital. Analisamos o seu caso antes de decidir."}, {"q": "É possível alterar o pacto social depois de constituída a sociedade?", "a": "Sim. As alterações são deliberadas pelos sócios, nos termos da lei e do próprio pacto, e depois registadas na Conservatória do Registo Comercial. Preparamos as deliberações e tratamos do registo."}, {"q": "Fazem acompanhamento regular de empresas?", "a": "Sim. Podemos acordar um acompanhamento continuado, com as condições e os honorários definidos à partida."}]$c$::jsonb, 'rascunho', 2),
  ($c$familia-e-sucessoes$c$, 'servico', 'Albufeira', $c$Família e Sucessões$c$, $c$Advogada de Família e Sucessões em Albufeira | Margarida A. Oliveira$c$, $c$Divórcio, responsabilidades parentais, pensão de alimentos, heranças e partilhas em Albufeira e no Algarve. Acompanhamento jurídico com discrição.$c$, $c$Áreas de prática · Albufeira, Algarve$c$, $c$Direito da Família e Sucessões em Albufeira$c$, $c$Divórcios, responsabilidades parentais, heranças e partilhas são assuntos que exigem rigor jurídico e sensibilidade. Acompanhamos cada situação com discrição e procuramos, sempre que possível, soluções por acordo.$c$, $c$## Família
- **Divórcio** por mútuo consentimento e divórcio sem consentimento de um dos cônjuges.
- **Responsabilidades parentais**: regulação, alteração e incumprimento.
- **Pensão de alimentos** a filhos e entre ex-cônjuges.
- **União de facto**: direitos, prova e dissolução.
- **Convenções antenupciais** e regime de bens.

## Sucessões
- **Habilitação de herdeiros** e relação de bens.
- **Partilhas** por acordo ou através de processo de inventário.
- **Testamentos** e planeamento sucessório.
- **Heranças com bens em Portugal** e herdeiros a viver no estrangeiro.

## Como trabalhamos
Sempre que é possível, privilegiamos a negociação e o acordo, que costumam ser mais rápidos e menos desgastantes para todos. Quando não há acordo, representamos o cliente em tribunal.

Tudo o que nos conta está protegido pelo sigilo profissional.$c$, $c$[{"q": "O divórcio tem de ser feito em tribunal?", "a": "Não necessariamente. Quando os cônjuges estão de acordo, o divórcio por mútuo consentimento pode ser tratado na Conservatória do Registo Civil. Sem acordo, o divórcio é pedido em tribunal."}, {"q": "O que é a habilitação de herdeiros?", "a": "É o ato que identifica quem são os herdeiros de uma pessoa falecida. É normalmente o primeiro passo para tratar de contas bancárias, registos e partilhas, e pode ser feita num cartório notarial ou numa conservatória."}, {"q": "É possível fazer a partilha de uma herança por acordo?", "a": "Sim. Quando todos os herdeiros estão de acordo, a partilha pode ser feita por escritura ou por documento particular autenticado. Sem acordo, recorre-se ao processo de inventário."}]$c$::jsonb, 'rascunho', 3),
  ($c$direito-do-trabalho$c$, 'servico', 'Albufeira', $c$Direito do Trabalho$c$, $c$Advogada de Direito do Trabalho em Albufeira | Margarida A. Oliveira$c$, $c$Contratos de trabalho, despedimentos, processos disciplinares e conflitos laborais, para trabalhadores e empresas em Albufeira e no Algarve.$c$, $c$Áreas de prática · Albufeira, Algarve$c$, $c$Direito do Trabalho em Albufeira$c$, $c$Aconselhamos trabalhadores e empresas em todas as fases da relação laboral: da contratação ao fim do contrato, incluindo processos disciplinares e litígios em tribunal.$c$, $c$## Para trabalhadores
- Análise de **contratos de trabalho**, horários, férias e retribuição.
- **Despedimentos** e cessação do contrato: verificação da legalidade e dos créditos devidos.
- **Processos disciplinares**: resposta à nota de culpa.
- **Assédio** no trabalho e **acidentes de trabalho**.

## Para empresas
- **Contratos de trabalho** a termo e sem termo, e contratos de prestação de serviços.
- **Regulamentos internos**, horários e organização do tempo de trabalho.
- **Processos disciplinares** e procedimentos de despedimento.
- **Contratação sazonal**, muito comum no turismo e na restauração do Algarve.

## Resolução de conflitos
Procuramos primeiro uma solução negociada. Quando não é possível, representamos o cliente em tribunal. Nos assuntos laborais os prazos são, muitas vezes, curtos: contacte-nos logo que receba uma comunicação da outra parte.$c$, $c$[{"q": "Recebi uma nota de culpa. O que devo fazer?", "a": "Leia-a com atenção e procure aconselhamento jurídico de imediato: o prazo para responder é curto (em regra, 10 dias úteis). Na resposta pode apresentar a sua versão dos factos, juntar documentos e indicar testemunhas."}, {"q": "Fui despedido. Tenho direito a quê?", "a": "Depende da forma e do motivo do despedimento. Em qualquer caso, tem direito a receber os créditos vencidos, como a retribuição, as férias e os subsídios proporcionais. Se o despedimento for ilícito, pode haver direito a indemnização ou à reintegração. Analisamos o seu caso."}, {"q": "Também apoiam empresas?", "a": "Sim. Apoiamos empresas na contratação, na organização do trabalho, nos processos disciplinares e na resolução de conflitos com trabalhadores."}]$c$::jsonb, 'rascunho', 4),
  ($c$contencioso-e-arbitragem$c$, 'servico', 'Albufeira', $c$Contencioso e Arbitragem$c$, $c$Advogada de Contencioso e Arbitragem em Albufeira | M. A. Oliveira$c$, $c$Representação em tribunal, cobrança de dívidas, injunções, arbitragem e mediação para particulares e empresas em Albufeira e no Algarve.$c$, $c$Áreas de prática · Albufeira, Algarve$c$, $c$Contencioso e Arbitragem em Albufeira$c$, $c$Quando um conflito não se resolve por acordo, é preciso uma defesa bem preparada. Representamos particulares e empresas em tribunal e em meios alternativos de resolução de litígios.$c$, $c$## Como podemos ajudar
- **Ações cíveis**: incumprimento de contratos, responsabilidade civil e indemnizações.
- **Cobrança de dívidas**: injunções, ações executivas e penhoras.
- **Litígios imobiliários**, de condomínio e de arrendamento.
- **Litígios comerciais** e entre sócios.
- **Arbitragem e mediação**.
- **Recursos**.

## Antes de ir a tribunal
Começamos por analisar a prova e os riscos do processo, incluindo os custos e os prazos prováveis. Muitas vezes, uma carta bem fundamentada ou uma negociação resolve o assunto sem processo judicial.

## Arbitragem e mediação
A arbitragem e a mediação podem ser mais rápidas e mais discretas do que os tribunais. Ajudamos a avaliar se fazem sentido no seu caso e acompanhamos o cliente em todo o processo.$c$, $c$[{"q": "O que é uma injunção?", "a": "É um procedimento simplificado para cobrar dívidas resultantes de contratos. Se o devedor não se opuser, o credor obtém um título que permite avançar para a cobrança coerciva, sem necessidade de uma ação judicial completa."}, {"q": "Quanto custa um processo em tribunal?", "a": "Depende do valor e da complexidade da causa. Há custas judiciais, como a taxa de justiça, e os honorários do advogado. Antes de avançar, apresentamos uma estimativa."}, {"q": "Posso resolver o conflito sem ir a tribunal?", "a": "Em muitos casos, sim. A negociação, a mediação ou a arbitragem permitem muitas vezes chegar a uma solução mais rápida. Avaliamos consigo o melhor caminho."}]$c$::jsonb, 'rascunho', 5),
  ($c$penal-e-penitenciario$c$, 'servico', 'Albufeira', $c$Penal e Penitenciário$c$, $c$Advogada de Direito Penal em Albufeira | Margarida A. Oliveira$c$, $c$Defesa de arguidos, representação de vítimas e assistentes, execução de penas e liberdade condicional em Albufeira e no Algarve.$c$, $c$Áreas de prática · Albufeira, Algarve$c$, $c$Direito Penal e Penitenciário em Albufeira$c$, $c$Assessoria e representação jurídica em todas as fases do processo penal, assegurando a defesa dos direitos e garantias dos arguidos, vítimas e assistentes, bem como acompanhamento em matéria de execução de penas, liberdade condicional e direitos das pessoas privadas de liberdade.$c$, $c$## Processo penal
- Acompanhamento em **interrogatórios** e diligências junto dos órgãos de polícia criminal e do Ministério Público.
- **Defesa de arguidos** no inquérito, na instrução e no julgamento.
- **Representação de vítimas** e constituição como assistente.
- **Pedidos de indemnização civil** no processo penal.
- **Recursos**.

## Execução de penas
- **Liberdade condicional** e licenças de saída.
- Cumprimento de penas e **medidas alternativas à prisão**, como a suspensão da execução da pena ou o trabalho a favor da comunidade.
- **Direitos das pessoas privadas de liberdade** e contacto com os estabelecimentos prisionais.
- Acompanhamento junto do **Tribunal de Execução das Penas**.

## Quando contactar
As situações penais exigem resposta rápida. Se foi constituído arguido ou notificado para ser ouvido, contacte-nos o quanto antes.$c$, $c$[{"q": "Fui constituído arguido. O que significa?", "a": "Significa que passa a ser formalmente visado num processo penal, com direitos e deveres próprios, como o direito a ser assistido por advogado e o direito de não responder a perguntas sobre os factos. Não significa que seja culpado."}, {"q": "Qual a diferença entre vítima e assistente?", "a": "A vítima é quem sofreu diretamente o dano do crime. O assistente é a vítima, ou outra pessoa com legitimidade, que se constitui no processo para colaborar com o Ministério Público e intervir ativamente, por exemplo apresentando provas ou recorrendo de decisões. O assistente tem de ser representado por advogado."}, {"q": "Quando é possível pedir a liberdade condicional?", "a": "A lei prevê momentos próprios para a apreciação da liberdade condicional, em regra a partir de metade da pena cumprida, e o Tribunal de Execução das Penas avalia cada caso. Ajudamos a preparar o processo e acompanhamos a decisão."}]$c$::jsonb, 'rascunho', 6)
on conflict (slug) do nothing;
