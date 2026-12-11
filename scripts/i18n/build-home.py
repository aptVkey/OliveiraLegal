#!/usr/bin/env python3
"""Gera as páginas iniciais em inglês e francês a partir da portuguesa.

    python3 scripts/i18n/build-home.py

Lê public/index.html (PT, a fonte) e escreve public/en/index.html e public/fr/index.html.
Sempre que mudar um texto na página portuguesa, acrescente a tradução nos dicionários abaixo
e corra o script outra vez. Textos sem tradução ficam em português e são listados no fim.
A secção de marcação online (Agendar) só existe em PT: nas outras línguas o botão leva ao formulário.
"""
import html as H
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / 'public' / 'index.html'
SITE = 'https://www.oliveiralegal.com'

# ── Textos visíveis (texto exato entre etiquetas) ────────────────────────
TEXT = {
 'en': {
  'Saltar para o conteúdo': 'Skip to content',
  '(chamada para a rede móvel nacional)': '(call to a Portuguese mobile)',
  '(chamada para a rede fixa nacional)': '(call to a Portuguese landline)',
  'Segunda a sexta · 9h00 – 18h00': 'Monday to Friday · 9am – 6pm',
  'Serviços': 'Services', 'Sobre': 'About', 'Conhecer o percurso': 'Her background', 'Contactos': 'Contact', 'Marcar consulta': 'Book a consultation',
  'Advogada · Albufeira': 'Lawyer · Albufeira', 'Advogada em Albufeira': 'Lawyer in Albufeira',
  'Aconselhamento': 'Legal advice', 'jurídico com rigor,': 'with rigour, clarity', 'clareza e': 'and a', 'proximidade.': 'personal touch.',
  'Acompanhamos pessoas e empresas em cada decisão que importa, com a atenção de quem conhece cada caso pelo nome.': 'We support individuals and businesses in every decision that matters, with the attention of someone who knows each case by name.',
  'Falar connosco': 'Talk to us', 'Sigilo profissional': 'Professional confidentiality', 'Online ou presencial': 'Online or in person',
  'Albufeira, Algarve': 'Albufeira, Algarve', '+15 anos de experiência': '15+ years of experience', 'Advocacia em Albufeira': 'Law practice in Albufeira',
  'anos de experiência.': 'years of experience.', 'Deslize': 'Scroll',
  'Áreas de': 'Practice', 'prática': 'areas',
  'Um escritório de advogados em Albufeira com uma prática generalista, organizada por áreas, para responder com profundidade a cada assunto — do primeiro esclarecimento à decisão final.': 'A law office in Albufeira with a general practice organised by area, so that every matter is handled in depth — from the first question to the final decision.',
  'Direito Imobiliário': 'Real Estate Law', 'Compra, venda e arrendamento de imóveis, da primeira visita à entrega das chaves.': 'Buying, selling and renting property, from the first viewing to the handover of the keys.',
  'Comercial e Societário': 'Corporate and Commercial', 'Constituição de sociedades, contratos e acompanhamento da vida das empresas.': 'Company formation, contracts and ongoing support for businesses.',
  'Família e Sucessões': 'Family and Inheritance', 'Divórcios, responsabilidades parentais, heranças e partilhas.': 'Divorce, parental responsibilities, inheritance and estate division.',
  'Direito do Trabalho': 'Employment Law', 'Contratos, processos disciplinares e resolução de conflitos laborais.': 'Employment contracts, disciplinary proceedings and workplace disputes.',
  'Contencioso e Arbitragem': 'Litigation and Arbitration', 'Representação em tribunal e em meios alternativos de resolução de litígios.': 'Representation in court and in alternative dispute resolution.',
  'Penal e Penitenciário': 'Criminal and Prison Law', 'Defesa de arguidos, vítimas e assistentes no processo penal e na execução de penas.': 'Defence of suspects and representation of victims in criminal proceedings and sentence enforcement.',
  'Com Margarida A. Oliveira, cada assunto é acompanhado de perto por quem o conhece em detalhe. Aconselhamos com rigor técnico, linguagem clara e total discrição — para que cada decisão seja tomada com confiança.': 'With Margarida A. Oliveira, every matter is followed closely by someone who knows it in detail. We advise with technical rigour, plain language and complete discretion — so that every decision is made with confidence.',
  'Um escritório': 'A law office', 'à medida de': 'tailored to', 'cada cliente.': 'each client.',
  'Com sede em Albufeira, somos um escritório de advocacia de dimensão humana, ao serviço de clientes em todo o Algarve. Acreditamos que o bom aconselhamento começa por ouvir: compreender o contexto, antecipar riscos e explicar, sem rodeios, os caminhos possíveis.': 'Based in Albufeira, we are a law office on a human scale, serving clients across the Algarve. We believe good advice starts with listening: understanding the context, anticipating risks and explaining the possible paths plainly.',
  'Rigor': 'Rigour', 'Cada caso é estudado ao pormenor, com fundamentação sólida e atenção ao detalhe.': 'Every case is studied in depth, with sound reasoning and attention to detail.',
  'Proximidade': 'Closeness', 'Falamos claro, respondemos a tempo e estamos presentes em todas as fases.': 'We speak plainly, reply on time and are present at every stage.',
  'Discrição': 'Discretion', 'O sigilo profissional é a base da confiança que depositam em nós.': 'Professional confidentiality is the basis of the trust you place in us.',
  'Perguntas frequentes': 'Frequently asked questions', 'Antes de': 'Before', 'marcar.': 'you book.',
  'Reunimos as dúvidas mais comuns. Se a sua não estiver aqui,': 'We have gathered the most common questions. If yours is not here,', 'escreva-nos': 'write to us',
  'Como funciona a primeira consulta?': 'How does the first consultation work?',
  'Na primeira consulta ouvimos a sua situação, analisamos os documentos que tiver e explicamos as opções disponíveis, com os passos seguintes e uma estimativa de custos. Sai da reunião a saber exatamente onde está e o que pode fazer.': 'In the first consultation we listen to your situation, review any documents you have and explain the options available, with the next steps and a cost estimate. You leave the meeting knowing exactly where you stand and what you can do.',
  'Posso fazer a consulta online?': 'Can I have the consultation online?',
  'Sim. Pode escolher entre consulta presencial, no escritório em Albufeira, ou online, por videochamada. Na marcação online recebe por e-mail a confirmação, o link da reunião e o convite para o seu calendário.': 'Yes. You can choose between an in-person consultation at the office in Albufeira or an online consultation by video call. Contact us and we will arrange the format that suits you best.',
  'Quanto custa uma consulta?': 'How much does a consultation cost?',
  'O valor da consulta é indicado no momento da marcação, consoante o formato escolhido. Para acompanhamento continuado, apresentamos uma proposta de honorários clara antes de iniciar qualquer trabalho.': 'The consultation fee is given when you book, depending on the format chosen. For ongoing matters, we present a clear fee proposal before any work starts.',
  'Que documentos devo levar?': 'What documents should I bring?',
  'Traga um documento de identificação e todos os documentos relacionados com o assunto: contratos, notificações, escrituras, correspondência ou decisões anteriores. Se a consulta for online, tenha-os à mão para os partilhar.': 'Bring an identity document and all documents related to the matter: contracts, notices, deeds, correspondence or previous decisions. If the consultation is online, have them at hand to share.',
  'Posso alterar ou cancelar a marcação?': 'Can I change or cancel my appointment?',
  'Sim. Basta responder ao e-mail de confirmação ou contactar-nos por telefone ou e-mail com a maior antecedência possível. Encontramos consigo uma nova data.': 'Yes. Just reply to the confirmation email or contact us by phone or email as early as possible. We will find a new date with you.',
  'A informação que partilho é confidencial?': 'Is the information I share confidential?',
  'Sempre. Tudo o que nos transmite está protegido pelo sigilo profissional a que os advogados estão obrigados, e os seus dados são tratados apenas para a prestação do serviço.': 'Always. Everything you tell us is protected by the professional confidentiality that binds lawyers, and your data is used only to provide the service.',
  'Acompanham clientes estrangeiros?': 'Do you work with foreign clients?',
  'Sim. Acompanhamos clientes estrangeiros que vivem, investem ou pretendem fixar-se em Portugal, nomeadamente na aquisição de imóveis.': 'Yes. We work with foreign clients who live, invest or plan to settle in Portugal, in particular when buying property.',
  'Vamos': 'Let’s', 'conversar.': 'talk.',
  'Procura um advogado em Albufeira? Conte-nos, em poucas linhas, o que precisa. Respondemos com a brevidade possível para agendar uma primeira conversa.': 'Looking for a lawyer in Albufeira? Tell us in a few lines what you need. We will reply as soon as possible to arrange a first conversation.',
  'Morada': 'Address', 'Telefone': 'Phone', 'E-mail': 'Email', 'Horário': 'Office hours',
  'Nome': 'Name', 'Assunto': 'Subject', 'Selecionar área': 'Select an area', 'Outro assunto': 'Other matter', 'Mensagem': 'Message',
  'Autorizo o tratamento dos meus dados para efeitos de resposta a este pedido.': 'I consent to my data being processed in order to reply to this request.',
  'Enviar mensagem': 'Send message', 'Rigor, clareza': 'Rigour, clarity',
  'Navegação': 'Navigation', 'Escritório': 'Office', 'Legal': 'Legal', 'Política de privacidade': 'Privacy policy', 'Aviso legal': 'Legal notice',
  '© 2026 Margarida A. Oliveira · Advogada': '© 2026 Margarida A. Oliveira · Lawyer', 'Voltar ao topo': 'Back to top',
 },
 'fr': {
  'Saltar para o conteúdo': 'Aller au contenu',
  '(chamada para a rede móvel nacional)': '(appel vers un mobile portugais)',
  '(chamada para a rede fixa nacional)': '(appel vers un fixe portugais)',
  'Segunda a sexta · 9h00 – 18h00': 'Du lundi au vendredi · 9h00 – 18h00',
  'Serviços': 'Domaines', 'Sobre': 'À propos', 'Conhecer o percurso': 'Découvrir son parcours', 'Contactos': 'Contact', 'Marcar consulta': 'Prendre rendez-vous',
  'Advogada · Albufeira': 'Avocate · Albufeira', 'Advogada em Albufeira': 'Avocate à Albufeira',
  'Aconselhamento': 'Un conseil', 'jurídico com rigor,': 'juridique rigoureux,', 'clareza e': 'clair et', 'proximidade.': 'proche de vous.',
  'Acompanhamos pessoas e empresas em cada decisão que importa, com a atenção de quem conhece cada caso pelo nome.': 'Nous accompagnons particuliers et entreprises dans chaque décision importante, avec l’attention de qui connaît chaque dossier par son nom.',
  'Falar connosco': 'Nous contacter', 'Sigilo profissional': 'Secret professionnel', 'Online ou presencial': 'En ligne ou au cabinet',
  'Albufeira, Algarve': 'Albufeira, Algarve', '+15 anos de experiência': '+15 ans d’expérience', 'Advocacia em Albufeira': 'Cabinet d’avocat à Albufeira',
  'anos de experiência.': 'ans d’expérience.', 'Deslize': 'Faire défiler',
  'Áreas de': 'Domaines', 'prática': 'd’intervention',
  'Um escritório de advogados em Albufeira com uma prática generalista, organizada por áreas, para responder com profundidade a cada assunto — do primeiro esclarecimento à decisão final.': 'Un cabinet d’avocat à Albufeira à la pratique généraliste, organisée par domaines, pour traiter chaque dossier en profondeur — de la première question à la décision finale.',
  'Direito Imobiliário': 'Droit immobilier', 'Compra, venda e arrendamento de imóveis, da primeira visita à entrega das chaves.': 'Achat, vente et location de biens immobiliers, de la première visite à la remise des clés.',
  'Comercial e Societário': 'Droit des affaires et des sociétés', 'Constituição de sociedades, contratos e acompanhamento da vida das empresas.': 'Création de sociétés, contrats et accompagnement de la vie des entreprises.',
  'Família e Sucessões': 'Famille et successions', 'Divórcios, responsabilidades parentais, heranças e partilhas.': 'Divorce, autorité parentale, successions et partages.',
  'Direito do Trabalho': 'Droit du travail', 'Contratos, processos disciplinares e resolução de conflitos laborais.': 'Contrats de travail, procédures disciplinaires et litiges du travail.',
  'Contencioso e Arbitragem': 'Contentieux et arbitrage', 'Representação em tribunal e em meios alternativos de resolução de litígios.': 'Représentation devant les tribunaux et dans les modes alternatifs de règlement des litiges.',
  'Penal e Penitenciário': 'Droit pénal et pénitentiaire', 'Defesa de arguidos, vítimas e assistentes no processo penal e na execução de penas.': 'Défense des personnes mises en cause et des victimes dans la procédure pénale et l’exécution des peines.',
  'Com Margarida A. Oliveira, cada assunto é acompanhado de perto por quem o conhece em detalhe. Aconselhamos com rigor técnico, linguagem clara e total discrição — para que cada decisão seja tomada com confiança.': 'Avec Margarida A. Oliveira, chaque dossier est suivi de près par quelqu’un qui le connaît en détail. Nous conseillons avec rigueur technique, langage clair et discrétion totale — pour que chaque décision soit prise en confiance.',
  'Um escritório': 'Un cabinet', 'à medida de': 'à la mesure de', 'cada cliente.': 'chaque client.',
  'Com sede em Albufeira, somos um escritório de advocacia de dimensão humana, ao serviço de clientes em todo o Algarve. Acreditamos que o bom aconselhamento começa por ouvir: compreender o contexto, antecipar riscos e explicar, sem rodeios, os caminhos possíveis.': 'Installés à Albufeira, nous sommes un cabinet à taille humaine, au service de clients dans tout l’Algarve. Nous pensons qu’un bon conseil commence par l’écoute : comprendre le contexte, anticiper les risques et expliquer sans détour les options possibles.',
  'Rigor': 'Rigueur', 'Cada caso é estudado ao pormenor, com fundamentação sólida e atenção ao detalhe.': 'Chaque dossier est étudié en détail, avec une argumentation solide et une grande attention.',
  'Proximidade': 'Proximité', 'Falamos claro, respondemos a tempo e estamos presentes em todas as fases.': 'Nous parlons clairement, répondons à temps et sommes présents à chaque étape.',
  'Discrição': 'Discrétion', 'O sigilo profissional é a base da confiança que depositam em nós.': 'Le secret professionnel est le fondement de la confiance que vous nous accordez.',
  'Perguntas frequentes': 'Questions fréquentes', 'Antes de': 'Avant de', 'marcar.': 'prendre rendez-vous.',
  'Reunimos as dúvidas mais comuns. Se a sua não estiver aqui,': 'Nous avons réuni les questions les plus fréquentes. Si la vôtre n’y figure pas,', 'escreva-nos': 'écrivez-nous',
  'Como funciona a primeira consulta?': 'Comment se déroule la première consultation ?',
  'Na primeira consulta ouvimos a sua situação, analisamos os documentos que tiver e explicamos as opções disponíveis, com os passos seguintes e uma estimativa de custos. Sai da reunião a saber exatamente onde está e o que pode fazer.': 'Lors de la première consultation, nous écoutons votre situation, analysons les documents dont vous disposez et vous expliquons les options possibles, avec les prochaines étapes et une estimation des coûts. Vous repartez en sachant exactement où vous en êtes et ce que vous pouvez faire.',
  'Posso fazer a consulta online?': 'La consultation peut-elle se faire en ligne ?',
  'Sim. Pode escolher entre consulta presencial, no escritório em Albufeira, ou online, por videochamada. Na marcação online recebe por e-mail a confirmação, o link da reunião e o convite para o seu calendário.': 'Oui. Vous pouvez choisir une consultation au cabinet à Albufeira ou en ligne, par visioconférence. Contactez-nous et nous organiserons le format qui vous convient.',
  'Quanto custa uma consulta?': 'Combien coûte une consultation ?',
  'O valor da consulta é indicado no momento da marcação, consoante o formato escolhido. Para acompanhamento continuado, apresentamos uma proposta de honorários clara antes de iniciar qualquer trabalho.': 'Le prix de la consultation vous est indiqué lors de la prise de rendez-vous, selon le format choisi. Pour un suivi dans la durée, nous vous présentons une proposition d’honoraires claire avant tout travail.',
  'Que documentos devo levar?': 'Quels documents dois-je apporter ?',
  'Traga um documento de identificação e todos os documentos relacionados com o assunto: contratos, notificações, escrituras, correspondência ou decisões anteriores. Se a consulta for online, tenha-os à mão para os partilhar.': 'Apportez une pièce d’identité et tous les documents liés à votre dossier : contrats, notifications, actes, correspondance ou décisions antérieures. Si la consultation a lieu en ligne, gardez-les à portée de main pour les partager.',
  'Posso alterar ou cancelar a marcação?': 'Puis-je modifier ou annuler mon rendez-vous ?',
  'Sim. Basta responder ao e-mail de confirmação ou contactar-nos por telefone ou e-mail com a maior antecedência possível. Encontramos consigo uma nova data.': 'Oui. Il suffit de répondre à l’e-mail de confirmation ou de nous contacter par téléphone ou par e-mail le plus tôt possible. Nous trouverons ensemble une nouvelle date.',
  'A informação que partilho é confidencial?': 'Les informations que je partage sont-elles confidentielles ?',
  'Sempre. Tudo o que nos transmite está protegido pelo sigilo profissional a que os advogados estão obrigados, e os seus dados são tratados apenas para a prestação do serviço.': 'Toujours. Tout ce que vous nous confiez est protégé par le secret professionnel auquel les avocats sont tenus, et vos données ne sont utilisées que pour la prestation du service.',
  'Acompanham clientes estrangeiros?': 'Accompagnez-vous des clients étrangers ?',
  'Sim. Acompanhamos clientes estrangeiros que vivem, investem ou pretendem fixar-se em Portugal, nomeadamente na aquisição de imóveis.': 'Oui. Nous accompagnons des clients étrangers qui vivent, investissent ou souhaitent s’installer au Portugal, notamment pour l’achat d’un bien immobilier.',
  'Vamos': 'Parlons', 'conversar.': 'ensemble.',
  'Procura um advogado em Albufeira? Conte-nos, em poucas linhas, o que precisa. Respondemos com a brevidade possível para agendar uma primeira conversa.': 'Vous cherchez un avocat à Albufeira ? Décrivez-nous en quelques lignes votre besoin. Nous vous répondrons dans les meilleurs délais pour organiser un premier échange.',
  'Morada': 'Adresse', 'Telefone': 'Téléphone', 'E-mail': 'E-mail', 'Horário': 'Horaires',
  'Nome': 'Nom', 'Assunto': 'Objet', 'Selecionar área': 'Choisir un domaine', 'Outro assunto': 'Autre sujet', 'Mensagem': 'Message',
  'Autorizo o tratamento dos meus dados para efeitos de resposta a este pedido.': 'J’accepte le traitement de mes données afin de recevoir une réponse à cette demande.',
  'Enviar mensagem': 'Envoyer le message', 'Rigor, clareza': 'Rigueur, clarté',
  'Navegação': 'Navigation', 'Escritório': 'Cabinet', 'Legal': 'Mentions', 'Política de privacidade': 'Politique de confidentialité', 'Aviso legal': 'Mentions légales',
  '© 2026 Margarida A. Oliveira · Advogada': '© 2026 Margarida A. Oliveira · Avocate', 'Voltar ao topo': 'Retour en haut',
 },
}

# ── Atributos (aria-label, alt, title) ───────────────────────────────────
ATTR = {
 'en': {
  'Margarida A. Oliveira — início': 'Margarida A. Oliveira — home', 'Navegação principal': 'Main navigation', 'Abrir menu': 'Open menu', 'Menu': 'Menu',
  'Garantias': 'Guarantees', 'Margarida A. Oliveira, advogada em Albufeira': 'Margarida A. Oliveira, lawyer in Albufeira',
  'Margarida A. Oliveira na sua biblioteca, com a Constituição Portuguesa Anotada': 'Margarida A. Oliveira in her library, with the Annotated Portuguese Constitution',
  'Gabinete da Margarida A. Oliveira, com biblioteca e secretária': 'Margarida A. Oliveira’s office, with library and desk',
  'E-mail: geral@oliveiralegal.com': 'Email: geral@oliveiralegal.com', 'Língua': 'Language',
 },
 'fr': {
  'Margarida A. Oliveira — início': 'Margarida A. Oliveira — accueil', 'Navegação principal': 'Navigation principale', 'Abrir menu': 'Ouvrir le menu', 'Menu': 'Menu',
  'Garantias': 'Garanties', 'Margarida A. Oliveira, advogada em Albufeira': 'Margarida A. Oliveira, avocate à Albufeira',
  'Margarida A. Oliveira na sua biblioteca, com a Constituição Portuguesa Anotada': 'Margarida A. Oliveira dans sa bibliothèque, avec la Constitution portugaise annotée',
  'Gabinete da Margarida A. Oliveira, com biblioteca e secretária': 'Le bureau de Margarida A. Oliveira, avec bibliothèque et secrétaire',
  'E-mail: geral@oliveiralegal.com': 'E-mail : geral@oliveiralegal.com', 'Língua': 'Langue',
 },
}

# ── Cabeçalho (título, descrição, partilhas) ─────────────────────────────
HEAD = {
 'en': {
  'title': 'Lawyer in Albufeira, Algarve | Margarida A. Oliveira',
  'description': 'Law office in Albufeira, Algarve. A lawyer with 15+ years of experience in real estate, family, employment, corporate and criminal law. In person or online.',
  'og_description': 'Law office in Albufeira, Algarve. Legal advice with rigour, clarity and a personal touch, in person or online.',
  'og_alt': 'Margarida A. Oliveira, lawyer in Albufeira', 'site_name': 'Margarida A. Oliveira · Lawyer', 'locale': 'en_GB', 'html': 'en',
  'ld_description': 'Law office in Albufeira, Algarve. Legal advice and representation in real estate, corporate and commercial, family and inheritance, employment, litigation and arbitration, and criminal law.',
 },
 'fr': {
  'title': 'Avocate à Albufeira, Algarve | Margarida A. Oliveira',
  'description': 'Cabinet d’avocat à Albufeira, Algarve. Plus de 15 ans d’expérience en droit immobilier, de la famille, du travail, des affaires et pénal. Sur place ou en ligne.',
  'og_description': 'Cabinet d’avocat à Albufeira, Algarve. Un conseil juridique rigoureux, clair et proche de vous, au cabinet ou en ligne.',
  'og_alt': 'Margarida A. Oliveira, avocate à Albufeira', 'site_name': 'Margarida A. Oliveira · Avocate', 'locale': 'fr_FR', 'html': 'fr',
  'ld_description': 'Cabinet d’avocat à Albufeira, Algarve. Conseil et représentation en droit immobilier, droit des affaires et des sociétés, famille et successions, droit du travail, contentieux et arbitrage, et droit pénal.',
 },
}

# Endereços das áreas em cada língua (iguais a HOME_AREAS em lib/site-pages/i18n.ts)
AREAS = {
 'direito-imobiliario': {'en': 'real-estate-law', 'fr': 'droit-immobilier'},
 'comercial-e-societario': {'en': 'corporate-and-commercial-law', 'fr': 'droit-des-affaires-et-des-societes'},
 'familia-e-sucessoes': {'en': 'family-and-inheritance-law', 'fr': 'droit-de-la-famille-et-des-successions'},
 'direito-do-trabalho': {'en': 'employment-law', 'fr': 'droit-du-travail'},
 'contencioso-e-arbitragem': {'en': 'litigation-and-arbitration', 'fr': 'contentieux-et-arbitrage'},
 'penal-e-penitenciario': {'en': 'criminal-law', 'fr': 'droit-penal'},
}


def build(lang: str) -> list[str]:
    s = SRC.read_text(encoding='utf-8')
    head_end = s.index('</head>')
    head, body = s[:head_end], s[head_end:]
    hd = HEAD[lang]

    # Marcação online só em PT: retira a secção e o script
    body = re.sub(r'\s*<!-- ─+ Agendar.*?(?=\s*<!-- ─+ Contactos)', '\n', body, count=1, flags=re.S)
    body = body.replace('<script src="assets/js/booking.js', '<!--booking--><script data-x src="assets/js/booking.js')
    body = re.sub(r'<!--booking--><script data-x src="assets/js/booking\.js[^"]*" defer></script>\n?', '', body)

    # Opções do formulário: o valor enviado continua em português (as leads ficam com a área certa)
    for pt in ['Direito Imobiliário', 'Comercial e Societário', 'Família e Sucessões', 'Direito do Trabalho', 'Contencioso e Arbitragem', 'Penal e Penitenciário', 'Outro assunto']:
        body = body.replace(f'<option>{pt}</option>', f'<option value="{pt}">{pt}</option>')

    # Página «Sobre» na língua
    body = body.replace('href="/sobre"', {'en': 'href="/en/about"', 'fr': 'href="/fr/a-propos"'}[lang])

    # Áreas de prática: ligações para as páginas na língua
    for pt, tr in AREAS.items():
        body = body.replace(f'href="/servicos/{pt}"', f'href="/{lang}/services/{tr[lang]}"')

    # Rodapé: "Rigor, clareza<br>e <em>proximidade.</em>"
    # Localidades: ligações para as páginas /en/lawyers/… e /fr/avocats/… (as que ainda não estão publicadas levam aos contactos)
    body = re.sub(r'<p class="details__note">.*?</p>', lambda m: {
        'en': '<p class="details__note">Law office in <a class="link" href="/en/lawyers/albufeira">Albufeira</a>, serving the whole municipality: <a class="link" href="/en/lawyers/guia">Guia</a>, <a class="link" href="/en/lawyers/paderne">Paderne</a>, <a class="link" href="/en/lawyers/ferreiras">Ferreiras</a> and <a class="link" href="/en/lawyers/olhos-de-agua">Olhos de Água</a>. We also act for clients in <a class="link" href="/en/lawyers/loule">Loulé</a>, <a class="link" href="/en/lawyers/silves">Silves</a>, <a class="link" href="/en/lawyers/lagoa">Lagoa</a>, <a class="link" href="/en/lawyers/portimao">Portimão</a>, <a class="link" href="/en/lawyers/lagos">Lagos</a>, <a class="link" href="/en/lawyers/faro">Faro</a>, <a class="link" href="/en/lawyers/olhao">Olhão</a>, <a class="link" href="/en/lawyers/sao-bras-de-alportel">São Brás de Alportel</a>, <a class="link" href="/en/lawyers/tavira">Tavira</a> and <a class="link" href="/en/lawyers/vila-real-de-santo-antonio">Vila Real de Santo António</a>.</p>',
        'fr': '<p class="details__note">Cabinet d’avocat à <a class="link" href="/fr/avocats/albufeira">Albufeira</a>, pour toute la commune : <a class="link" href="/fr/avocats/guia">Guia</a>, <a class="link" href="/fr/avocats/paderne">Paderne</a>, <a class="link" href="/fr/avocats/ferreiras">Ferreiras</a> et <a class="link" href="/fr/avocats/olhos-de-agua">Olhos de Água</a>, ainsi qu’à <a class="link" href="/fr/avocats/loule">Loulé</a>, <a class="link" href="/fr/avocats/silves">Silves</a>, <a class="link" href="/fr/avocats/lagoa">Lagoa</a>, <a class="link" href="/fr/avocats/portimao">Portimão</a>, <a class="link" href="/fr/avocats/lagos">Lagos</a>, <a class="link" href="/fr/avocats/faro">Faro</a>, <a class="link" href="/fr/avocats/olhao">Olhão</a>, <a class="link" href="/fr/avocats/sao-bras-de-alportel">São Brás de Alportel</a>, <a class="link" href="/fr/avocats/tavira">Tavira</a> et <a class="link" href="/fr/avocats/vila-real-de-santo-antonio">Vila Real de Santo António</a>.</p>'}[lang], body, count=1, flags=re.S)
    body = body.replace('<br>e <em>proximidade.</em>', {'en': '<br>and a <em>personal touch.</em>', 'fr': '<br>et <em>proximité.</em>'}[lang])

    # Textos visíveis
    missing = []
    for pt, tr in sorted(TEXT[lang].items(), key=lambda kv: -len(kv[0])):
        pat = re.compile(r'(>\s*)' + re.escape(pt) + r'(\s*<)')
        body, n = pat.subn(lambda m: m.group(1) + tr + m.group(2), body)
    for pt, tr in ATTR[lang].items():
        body = re.sub(r'((?:aria-label|alt|title)=")' + re.escape(pt) + '"', lambda m: m.group(1) + tr + '"', body)

    # Seletor de língua
    body = re.sub(r'<nav class="lang-switch"[^>]*>.*?</nav>', lambda m: switcher(lang), body, count=1, flags=re.S)

    # Caminhos relativos → absolutos (a página fica em /en e /fr)
    body = re.sub(r'(src|href)="assets/', r'\1="/assets/', body)
    body = re.sub(r'(\s)assets/img/', r'\1/assets/img/', body)

    # ── Cabeçalho ──
    head = head.replace('<html lang="pt-PT">', f'<html lang="{hd["html"]}">')
    head = re.sub(r'<title>.*?</title>', f'<title>{H.escape(hd["title"], quote=False)}</title>', head)
    head = re.sub(r'<meta name="description" content="[^"]*">', f'<meta name="description" content="{H.escape(hd["description"])}">', head)
    head = head.replace('<link rel="canonical" href="https://www.oliveiralegal.com/">', f'<link rel="canonical" href="{SITE}/{lang}">')
    head = re.sub(r'<meta property="og:site_name" content="[^"]*">', f'<meta property="og:site_name" content="{H.escape(hd["site_name"])}">', head)
    for prop in ('og:title', 'twitter:title'):
        head = re.sub(rf'<meta (property|name)="{prop}" content="[^"]*">', lambda m: f'<meta {m.group(1)}="{prop}" content="{H.escape(hd["title"])}">', head)
    for prop in ('og:description', 'twitter:description'):
        head = re.sub(rf'<meta (property|name)="{prop}" content="[^"]*">', lambda m: f'<meta {m.group(1)}="{prop}" content="{H.escape(hd["og_description"])}">', head)
    head = head.replace(f'<meta property="og:url" content="{SITE}/">', f'<meta property="og:url" content="{SITE}/{lang}">')
    head = head.replace('<meta property="og:locale" content="pt_PT">', f'<meta property="og:locale" content="{hd["locale"]}">')
    head = re.sub(r'<meta property="og:image:alt" content="[^"]*">', f'<meta property="og:image:alt" content="{H.escape(hd["og_alt"])}">', head)
    head = re.sub(r'(src|href)="assets/', r'\1="/assets/', head)
    # Dados estruturados do escritório: descrição na língua
    def ld_fix(m):
        data = json.loads(m.group(1))
        for node in data.get('@graph', []):
            if 'LegalService' in (node.get('@type') or []):
                node['description'] = hd['ld_description']
            if node.get('@type') == 'WebSite':
                node['inLanguage'] = hd['html']
            if node.get('@type') == 'Person':
                node['jobTitle'] = {'en': 'Lawyer', 'fr': 'Avocate'}[lang]
                node['url'] = SITE + {'en': '/en/about', 'fr': '/fr/a-propos'}[lang]
        return '<script type="application/ld+json">' + json.dumps(data, ensure_ascii=False) + '</script>'
    head = re.sub(r'<script type="application/ld\+json">(\{"@context": "https://schema.org", "@graph".*?)</script>', ld_fix, head, count=1, flags=re.S)

    out = head + body
    # Perguntas frequentes (dados para o Google) a partir do HTML traduzido
    faq = re.findall(r'<span class="faq__q">(.*?)</span>.*?<div class="faq__a"><p>(.*?)</p></div>', out, re.S)
    ld = {'@context': 'https://schema.org', '@type': 'FAQPage', 'inLanguage': hd['html'], 'mainEntity': [
        {'@type': 'Question', 'name': H.unescape(q), 'acceptedAnswer': {'@type': 'Answer', 'text': H.unescape(re.sub(r'<[^>]+>', '', a))}} for q, a in faq]}
    out = re.sub(r'<script type="application/ld\+json">\{"@context": "https://schema.org", "@type": "FAQPage".*?</script>',
                 lambda m: '<script type="application/ld+json">' + json.dumps(ld, ensure_ascii=False) + '</script>', out, count=1, flags=re.S)

    dest = ROOT / 'public' / lang / 'index.html'
    dest.parent.mkdir(exist_ok=True)
    dest.write_text(out, encoding='utf-8')

    # Textos que ficaram em português
    vis = re.sub(r'<script.*?</script>|<svg.*?</svg>|<style.*?</style>', '', out[out.index('<body'):], flags=re.S)
    for t in re.findall(r'>([^<]+)<', vis):
        t = t.strip()
        if t in TEXT[lang] and t not in TEXT[lang].values():
            missing.append(t)
    return missing


def switcher(lang: str) -> str:
    names = {'pt': ('Português', '/', 'pt-PT'), 'en': ('English', '/en', 'en'), 'fr': ('Français', '/fr', 'fr')}
    aria = {'en': 'Language', 'fr': 'Langue'}[lang]
    items = []
    for code, (name, href, hl) in names.items():
        if code == lang:
            items.append(f'<span aria-current="true" title="{name}">{code.upper()}</span>')
        else:
            items.append(f'<a href="{href}" hreflang="{hl}" lang="{hl}" title="{name}">{code.upper()}</a>')
    return f'<nav class="lang-switch" aria-label="{aria}">' + ''.join(items) + '</nav>'


if __name__ == '__main__':
    ok = True
    for lang in ('en', 'fr'):
        miss = build(lang)
        print(f'{lang}: public/{lang}/index.html', '· por traduzir: ' + '; '.join(miss) if miss else '· tudo traduzido')
        ok = ok and not miss
    sys.exit(0 if ok else 1)
