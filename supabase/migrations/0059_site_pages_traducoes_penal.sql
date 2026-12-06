-- Traduções EN e FR (rascunho) dos 9 guias de Penal e Penitenciário (0058).
-- Cada tradução fica ligada à página portuguesa (translation_of) e herda o tipo, o tema, a cidade e a ordem.
-- Revistas e publicadas pela sócia em Backoffice → Páginas do site. Não altera traduções que já existam.
insert into public.site_pages (slug, kind, topic, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, status, sort, lang, translation_of)
select t.slug, pt.kind, pt.topic, pt.city, t.nav_label, t.title, t.meta_description, t.eyebrow, t.h1, t.intro, t.body, t.faq, 'rascunho', pt.sort, t.lang, pt.id
from (values
  ($t$processo-crime-como-funciona$t$, 'en', $t$criminal-proceedings-in-portugal$t$, $t$How criminal proceedings work$t$, $t$Criminal Proceedings in Portugal: Investigation, Charges and Trial$t$, $t$The stages of criminal proceedings in Portugal: complaint, investigation, charge or dismissal, pre-trial review, trial and appeal, with the deadlines to respond.$t$, $t$Guide · Criminal Law$t$, $t$How criminal proceedings work in Portugal$t$, $t$Criminal proceedings in Portugal begin with a complaint, a police report or the authorities learning of a crime directly. Next comes the investigation (inquérito), led by the Public Prosecutor, which ends with a charge or a dismissal. Anyone who disagrees can request a pre-trial review (instrução), in which a judge decides whether the case goes to trial. Many deadlines to respond are short, 20 or 30 days, so it is important to know early which stage the case is at.$t$, $t$## 1. The start
- By the victim’s [complaint](/en/guides/filing-a-criminal-complaint-portugal), a police report or because the police witness the crime.
- Some crimes only proceed with the victim’s complaint; others, public crimes, always proceed.

## 2. Investigation (inquérito)
- Led by the Public Prosecutor, with help from the PSP, GNR or Judicial Police.
- Evidence is gathered: witnesses, documents, expert reports.
- A suspect may be made a [formal suspect (arguido)](/en/guides/formal-suspect-arguido-portugal).
- It ends with a charge, a dismissal or, for less serious crimes, a [provisional suspension of proceedings](/en/guides/provisional-suspension-of-proceedings-portugal).

## 3. Pre-trial review (instrução, optional)
- The accused can request it to avoid trial; a victim who has become an assistant (assistente) can request it to challenge a dismissal.
- The deadline to request it is, as a rule, 20 days from notification.
- An investigating judge decides whether there is enough evidence to send the case to trial.

## 4. Trial
- The accused can file a defence and name witnesses, as a rule within 20 days.
- At the hearing, evidence is presented and the court decides: acquittal or conviction.
- In cases caught in the act, such as [drink-driving](/en/guides/drink-driving-portugal), there may be a summary trial, which is much faster.

## 5. Appeal
The judgment can be appealed to the Court of Appeal, as a rule within 30 days.

## Victims
The victim can take part in the proceedings as an assistant and claim compensation. See [crime victims’ rights](/en/guides/crime-victim-rights-portugal).

## When to speak to a lawyer
As soon as you receive a notification, are called to give a statement or are made a formal suspect. See [do I need a criminal lawyer?](/en/guides/criminal-lawyer-portugal) and the [Criminal Law](/en/services/criminal-law) practice area.$t$, $t$[{"q": "How long do criminal proceedings take in Portugal?", "a": "It varies widely. The law sets indicative deadlines for the investigation, of six to eight months in ordinary cases, but complex cases take longer. Cases caught in the act can be tried within a few days."}, {"q": "I have received a court notification. Do I have to respond?", "a": "It depends on the notification. Some require you to attend, others open a deadline to respond. Read the date and deadline carefully and seek advice as soon as you receive it."}]$t$::jsonb),
  ($t$fui-constituido-arguido$t$, 'en', $t$formal-suspect-arguido-portugal$t$, $t$Formal suspect (arguido)$t$, $t$Formal Suspect (Arguido) in Portugal: Meaning, Rights and Duties$t$, $t$What it means to be made an arguido (formal suspect) in Portugal: rights (silence, lawyer, information), duties, the identity and residence undertaking and next steps.$t$, $t$Guide · Criminal Law$t$, $t$Made a formal suspect (arguido): what it means and what to do$t$, $t$Being made an arguido means the person is formally a suspect in Portuguese criminal proceedings. It is not a charge or a conviction: it is a status that gives defence rights, such as the right not to answer questions about the facts and the right to be assisted by a lawyer. As a rule, the arguido signs an identity and residence undertaking (termo de identidade e residência), agreeing to attend when called and to report any change of address.$t$, $t$## The arguido’s rights
- To be told of the facts they are suspected of and of their rights.
- Not to answer questions about the facts, without that silence counting against them.
- To choose a lawyer or ask for one to be appointed, and to speak with them in private.
- To present evidence and request steps in the investigation.
- To have a free interpreter, if they do not speak Portuguese.

## The arguido’s duties
- To attend when summoned by the Public Prosecutor, the judge or the police.
- To answer truthfully about their identity.
- To comply with any coercive measures imposed.

## Identity and residence undertaking
This is the lightest coercive measure. The arguido gives an address for notifications and undertakes to attend and not to move house, or be away for more than five days, without notice. Notifications sent to that address are deemed received.

## Questioning
- They may be questioned by the police, the Public Prosecutor or a judge.
- Before speaking, it is advisable to talk to a lawyer: what you say can be used in the proceedings.

## What happens next
The investigation continues and ends with a charge, a dismissal or a [provisional suspension of proceedings](/en/guides/provisional-suspension-of-proceedings-portugal). See [how criminal proceedings work](/en/guides/criminal-proceedings-in-portugal).

## If you have been arrested
The rules on arrest are different and the deadlines very short. See [arrested: the first 48 hours](/en/guides/arrested-in-portugal-first-48-hours).

## When to speak to a lawyer
Before the first questioning, if possible. See the [Criminal Law](/en/services/criminal-law) practice area.$t$, $t$[{"q": "Does being an arguido go on my criminal record?", "a": "No. Being made an arguido is not a conviction and does not appear on the criminal record certificate. Only convictions are recorded."}, {"q": "Can I refuse to answer?", "a": "Yes. The arguido has the right to remain silent about the facts, and that silence cannot be used against them. They must, however, answer truthfully about their identity."}]$t$::jsonb),
  ($t$fui-detido-o-que-acontece$t$, 'en', $t$arrested-in-portugal-first-48-hours$t$, $t$Arrested: the first 48 hours$t$, $t$Arrested in Portugal: What Happens in the First 48 Hours$t$, $t$The rights of anyone arrested in Portugal: a lawyer, informing family and the consulate, an interpreter, seeing a judge within 48 hours and coercive measures.$t$, $t$Guide · Criminal Law$t$, $t$Arrested in Portugal: what happens in the first 48 hours$t$, $t$Anyone arrested in Portugal must be brought before a judge within 48 hours at most, who decides whether to keep them in custody and which coercive measures to impose. From the very first moment, the person has the right to be told the reason, to speak to a lawyer, to inform a family member and, if they are a foreign national, to contact their consulate and have an interpreter. They also have the right not to make statements about the facts.$t$, $t$## Rights of anyone arrested
- To be told the reason for the arrest.
- To be assisted by a lawyer, chosen or appointed, and to speak with them in private.
- To inform a family member or trusted person.
- Foreign nationals: to contact their consulate and have a free interpreter.
- Not to answer questions about the facts.

## When arrests happen
- When caught in the act, for example [drink-driving](/en/guides/drink-driving-portugal) at 1.2 g/l or more.
- Under a warrant issued by a judge or the Public Prosecutor.

## Within 48 hours
- The person is brought before a judge for a first judicial questioning, with a lawyer present.
- For less serious crimes caught in the act, they may be brought to a summary trial or released with a notice to appear.

## Coercive measures
Depending on the seriousness of the case and the risks of flight, reoffending or interference with evidence, the judge may impose:
- An identity and residence undertaking.
- Bail.
- Regular reporting to the police.
- A ban on contact, on leaving the country or on going to certain places.
- House arrest, with electronic monitoring.
- Pre-trial detention, only for the most serious crimes and when other measures are not enough.

## Tourists and foreign nationals
A tourist arrested in the Algarve has the same rights. If they are banned from leaving the country, they cannot return home until the case is decided or the measure is changed. That is why the defence in the first days is decisive.

## Family of someone arrested
Contact a lawyer immediately: they can assist the person at questioning and inform the family about the next steps. See the [Criminal Law](/en/services/criminal-law) practice area.$t$, $t$[{"q": "How long can someone be held without seeing a judge?", "a": "At most 48 hours. Within that time, the person must be released or brought before a judge, who decides on custody and coercive measures."}, {"q": "Does a foreign national arrested in Portugal have the right to an interpreter?", "a": "Yes, free of charge, and they also have the right to have their country’s consulate informed of the arrest."}]$t$::jsonb),
  ($t$queixa-crime$t$, 'en', $t$filing-a-criminal-complaint-portugal$t$, $t$Filing a criminal complaint$t$, $t$Filing a Criminal Complaint in Portugal: Where, How and Deadline$t$, $t$How to file a criminal complaint in Portugal: at the PSP, GNR, Public Prosecutor or online, the six-month deadline, and public, semi-public and private crimes.$t$, $t$Guide · Criminal Law$t$, $t$How to file a criminal complaint in Portugal$t$, $t$A criminal complaint (queixa-crime) can be filed in Portugal with the PSP, the GNR, the Judicial Police, the Public Prosecutor or, for some crimes, online. For many crimes, such as simple assault, threats or simple theft, the complaint must be made within six months of the day the victim learned of the crime and who committed it. For public crimes, such as domestic violence or robbery, the case proceeds even without a complaint.$t$, $t$## Where to file
- At any PSP police station or GNR post.
- At the Public Prosecutor’s offices.
- Online, through the electronic complaints system, for some crimes.
- In writing, through a lawyer, describing the facts and indicating the evidence.

## What to include
- Date, place and description of the facts.
- Identification of whoever committed them, if known.
- Witnesses, photographs, messages, medical reports and other documents.

## Types of crime
- **Public:** the case proceeds without a complaint, for example domestic violence or robbery.
- **Semi-public:** a complaint is required within six months, for example simple assault, threats or simple theft. The complaint can be withdrawn until judgment.
- **Private:** a complaint, becoming an assistant and a private charge by the victim are all required, for example for insults and defamation.

## After the complaint
The Public Prosecutor opens an investigation. The victim can become an assistant to take part in the proceedings and claim compensation. See [crime victims’ rights](/en/guides/crime-victim-rights-portugal).

## Costs
Filing a complaint is free. Becoming an assistant involves paying a court fee, unless the victim has legal aid.

## See also
[How criminal proceedings work](/en/guides/criminal-proceedings-in-portugal) and, in situations of violence within the family, [domestic violence](/en/guides/domestic-violence-portugal).$t$, $t$[{"q": "How long do I have to file a complaint?", "a": "For semi-public and private crimes, six months from the day you learned of the crime and who committed it. For public crimes, there is no such deadline, but the crime may become time-barred."}, {"q": "Can I withdraw my complaint after filing it?", "a": "For semi-public and private crimes, yes, until the first-instance judgment, provided the accused does not object. For public crimes, withdrawal does not end the proceedings."}]$t$::jsonb),
  ($t$conducao-sob-efeito-de-alcool$t$, 'en', $t$drink-driving-portugal$t$, $t$Drink-driving in Portugal$t$, $t$Drink-Driving in Portugal: Fines, Criminal Offence and Your Licence$t$, $t$Drink-drive limits in Portugal: administrative offence from 0.5 to 1.2 g/l, criminal offence from 1.2 g/l, fines, driving bans, licence points and summary trial.$t$, $t$Guide · Criminal Law$t$, $t$Drink-driving in Portugal: what you risk$t$, $t$In Portugal, driving with a blood alcohol level of 0.5 g/l or more is an administrative offence, with a fine, a driving ban and loss of licence points. From 1.2 g/l it is a criminal offence, punishable by up to one year in prison or a fine and a driving ban of three months to three years. For drivers who have held a licence for less than three years and for professional drivers, the limit is 0.2 g/l. Anyone caught in the act may be tried within a few days.$t$, $t$## Levels
- **0.5 to under 0.8 g/l:** serious administrative offence. Fine of €250 to €1,250, driving ban of 1 month to 1 year and loss of 3 points.
- **0.8 to under 1.2 g/l:** very serious administrative offence. Fine of €500 to €2,500, driving ban of 2 months to 2 years and loss of 5 points.
- **1.2 g/l or more:** criminal offence. Up to 1 year in prison or a fine of up to 120 day-rates, a driving ban of 3 months to 3 years and loss of 6 points.
- **Licence held for less than 3 years and professional drivers:** limit of 0.2 g/l.

## Refusing the test
Refusing an alcohol test is the crime of disobedience, with penalties similar to driving at 1.2 g/l or more. The driver has the right to a counter-test, by a new breath test or a blood test.

## What happens with the criminal offence
- When caught in the act, the driver may be arrested and brought to a summary trial, often on the same day or within a few days (see [arrest](/en/guides/arrested-in-portugal-first-48-hours)).
- For first offences, a [provisional suspension of proceedings](/en/guides/provisional-suspension-of-proceedings-portugal) is often possible: the case is dropped if the driver meets certain conditions, which as a rule include a period without driving.
- On conviction, the driving ban is mandatory and the licence must be handed in within the deadline set.

## Foreign drivers
The same rules apply to tourists and residents with a foreign licence. The driving ban applies in Portugal, and the case may be reported to the country that issued the licence.

## When to speak to a lawyer
Right after the roadside check and before the trial: the defence in the first days can avoid a conviction. See the [Criminal Law](/en/services/criminal-law) practice area.$t$, $t$[{"q": "At what alcohol level is drink-driving a crime in Portugal?", "a": "From 1.2 g/l. Below that, between 0.5 and 1.2 g/l, it is an administrative offence, with a fine, a driving ban and loss of points."}, {"q": "Can I avoid a conviction if it is my first time?", "a": "Often, yes, through a provisional suspension of proceedings. The case is dropped if you meet the conditions set, which usually include not driving for a period and paying an amount to a charity."}]$t$::jsonb),
  ($t$violencia-domestica$t$, 'en', $t$domestic-violence-portugal$t$, $t$Domestic violence$t$, $t$Domestic Violence in Portugal: How to Get Help, Report and Protection$t$, $t$What to do in a situation of domestic violence in Portugal: emergency and support numbers, reporting, victim status, protection measures, the home and children.$t$, $t$Guide · Criminal Law$t$, $t$Domestic violence: how to get help and protection$t$, $t$If you are in immediate danger, call 112. Domestic violence is a public crime in Portugal: the case proceeds even without a complaint from the victim, and anyone can report it. It covers physical and psychological abuse, threats, control, restrictions on freedom and sexual offences, between spouses, former spouses, partners, parents and children or other people living together. The victim is entitled to protection, support and information.$t$, $t$## Getting help
- **112:** emergency.
- **Domestic Violence Victim Information Service:** free line 800 202 148, available 24 hours, and SMS 3060.
- **APAV (victim support association):** support line 116 006, free.
- The PSP and GNR have specialised teams for these cases.

## What counts as domestic violence
- Physical assault, even if it leaves no marks.
- Repeated insults, humiliation, threats and intimidation.
- Control over money, phone, outings or contacts.
- Sexual offences.
- It is a crime punishable by 1 to 5 years in prison, more when committed in front of children or in the victim’s home.

## Victim status
After the report, victim status is granted, which gives the right to information about the case, psychological and social support, protection and, in some cases, a place in a shelter.

## Protection measures
The court can, urgently:
- Remove the aggressor from the family home.
- Ban contact with the victim, with electronic monitoring.
- Impose other coercive measures and, in the most serious cases, pre-trial detention.

## Children and the home
- Domestic violence weighs heavily in decisions about children: it can rule out joint exercise of parental responsibilities (see [parental responsibilities](/en/guides/child-custody-portugal)).
- It is also grounds for divorce, even without agreement (see [contested divorce](/en/guides/contested-divorce-portugal)).

## When to speak to a lawyer
A lawyer can represent the victim as an assistant in the criminal case, claim compensation and deal in parallel with the divorce, the home and the children. See [crime victims’ rights](/en/guides/crime-victim-rights-portugal) and the [Criminal Law](/en/services/criminal-law) practice area.$t$, $t$[{"q": "Can the victim withdraw a domestic violence complaint?", "a": "No. Domestic violence is a public crime, and the case continues even if the victim does not want to proceed. In some cases, the victim can request a provisional suspension of proceedings."}, {"q": "Is psychological abuse also domestic violence?", "a": "Yes. Repeated insults, humiliation, threats and control can amount to the crime of domestic violence, even without physical assault."}]$t$::jsonb),
  ($t$suspensao-provisoria-do-processo$t$, 'en', $t$provisional-suspension-of-proceedings-portugal$t$, $t$Provisional suspension of proceedings$t$, $t$Provisional Suspension of Proceedings in Portugal: Avoiding Trial$t$, $t$How provisional suspension of proceedings works in Portugal: crimes up to 5 years, requirements, conditions, up to 2 years and dismissal without conviction.$t$, $t$Guide · Criminal Law$t$, $t$Provisional suspension of proceedings: avoiding trial$t$, $t$Provisional suspension of proceedings (suspensão provisória do processo) makes it possible to avoid trial for less serious crimes punishable by up to five years in prison. The Public Prosecutor, with the agreement of the investigating judge, the accused and the assistant, suspends the case for a period, as a rule up to two years, and sets conditions, such as paying compensation or an amount to a charity. If the accused complies, the case is dropped and there is no conviction.$t$, $t$## Requirements
- A crime punishable by up to five years in prison or by a penalty other than prison.
- The agreement of the accused and of the assistant, if there is one.
- The agreement of the investigating judge.
- No previous conviction or provisional suspension for a crime of the same nature.
- Low culpability and conditions sufficient to meet the needs of prevention.

## Usual conditions
- Compensating the victim.
- Paying an amount to the State or a charity.
- Community service.
- Not going to certain places or contacting certain people.
- For road offences, a period without driving (see [drink-driving](/en/guides/drink-driving-portugal)).

## How to request it
It can be proposed by the Public Prosecutor or requested by the accused or the assistant during the investigation or, later, at the pre-trial review. A well-prepared proposal, with the conditions already worked out, increases the chances of acceptance.

## Effects
- During the suspension, the case is on hold and the limitation period does not run.
- If the conditions are met, the case is dropped and cannot be reopened.
- If not, the case proceeds to charge and trial.
- It is not a conviction, so it does not appear as a previous offence on the criminal record certificate.

## Domestic violence
In domestic violence cases, the suspension can be requested by the victim, under specific rules (see [domestic violence](/en/guides/domestic-violence-portugal)).

## When to speak to a lawyer
As soon as you are made a formal suspect: the suspension is easiest to negotiate during the investigation. See [formal suspect (arguido)](/en/guides/formal-suspect-arguido-portugal) and the [Criminal Law](/en/services/criminal-law) practice area.$t$, $t$[{"q": "Does a provisional suspension go on my criminal record?", "a": "It is not a conviction, so it does not appear on the criminal record certificate as a previous offence. It is, however, recorded to prevent another suspension for a crime of the same nature."}, {"q": "What happens if I do not meet the conditions?", "a": "The case resumes and proceeds to charge and trial. Anything already paid or done is not returned."}]$t$::jsonb),
  ($t$vitima-de-crime-direitos$t$, 'en', $t$crime-victim-rights-portugal$t$, $t$Crime victims’ rights$t$, $t$Crime Victims in Portugal: Rights, Assistant Status and Compensation$t$, $t$Rights of crime victims in Portugal: information, protection, becoming an assistant, claiming compensation, support and foreign victims.$t$, $t$Guide · Criminal Law$t$, $t$I am the victim of a crime: what rights do I have?$t$, $t$The victim of a crime in Portugal has the right to be informed about the case, to be protected and to be compensated. They can take an active part by becoming an assistant (assistente), which allows them to present evidence, bring charges and appeal. A claim for compensation for the harm suffered is, as a rule, made within the criminal proceedings themselves, up to 20 days after being notified of the charge.$t$, $t$## The victim’s rights
- To be informed about the progress of the case and, where relevant, about the release of the accused.
- Protection against intimidation and retaliation.
- An interpreter and translation of essential documents, if they do not speak Portuguese.
- Support from organisations such as APAV (116 006).

## Becoming an assistant
- The victim can become an assistant, with a lawyer, and pays a court fee unless they have legal aid.
- As an assistant, they can present evidence, bring charges, request a pre-trial review if the case is dismissed and appeal against decisions.
- For private crimes, such as insults and defamation, becoming an assistant is mandatory.

## Claiming compensation
- Financial and non-financial damage is, as a rule, claimed within the criminal case.
- The victim must state their intention to claim compensation and file the claim within 20 days of being notified of the charge.
- For certain violent crimes and domestic violence, if the offender does not pay, the State may advance compensation through the Commission for the Protection of Crime Victims.

## Foreign victims
Tourists who are victims of crime in the Algarve can file a complaint in Portugal and follow the case from abroad, through a lawyer with a power of attorney. They can also file a complaint in their own country, which forwards it to Portugal, in the case of EU countries.

## See also
[Filing a criminal complaint](/en/guides/filing-a-criminal-complaint-portugal), [how criminal proceedings work](/en/guides/criminal-proceedings-in-portugal) and [domestic violence](/en/guides/domestic-violence-portugal).

## When to speak to a lawyer
Before filing a complaint, when the crime caused significant harm, and whenever you want to follow the case as an assistant. See the [Criminal Law](/en/services/criminal-law) practice area.$t$, $t$[{"q": "Do I need a lawyer to claim compensation?", "a": "It depends on the amount. For higher-value claims, representation by a lawyer is mandatory. Even when it is not, a lawyer helps prove and quantify the damage."}, {"q": "I was the victim of a crime on holiday in the Algarve. Do I have to come back to Portugal?", "a": "Not always. With a lawyer in Portugal and a power of attorney, you can follow the case from abroad. You may need to give evidence, which can sometimes be done by video link."}]$t$::jsonb),
  ($t$advogado-penal$t$, 'en', $t$criminal-lawyer-portugal$t$, $t$Do I need a criminal lawyer?$t$, $t$Do I Need a Criminal Lawyer in Portugal? When It Is Mandatory$t$, $t$When a lawyer is mandatory and when it pays off in Portuguese criminal proceedings: suspect, arrest, trial, victim, assistant, appointed lawyer and fees.$t$, $t$Guide · Criminal Law$t$, $t$Do I need a lawyer in criminal proceedings?$t$, $t$In many steps of Portuguese criminal proceedings, a lawyer is mandatory: at the first questioning of an arrested suspect, at the pre-trial review, at trial and on appeal. If the accused does not choose a lawyer, a duty lawyer is appointed. But the defence starts earlier: what is said at the first questioning and the decisions taken during the investigation often decide the outcome. For victims, a lawyer is needed to take part as an assistant.$t$, $t$## For suspects and the accused
- Preparing for questioning and deciding whether to make a statement (see [formal suspect (arguido)](/en/guides/formal-suspect-arguido-portugal)).
- Assisting at arrest and the first judicial questioning (see [arrest](/en/guides/arrested-in-portugal-first-48-hours)).
- Negotiating a [provisional suspension of proceedings](/en/guides/provisional-suspension-of-proceedings-portugal).
- Requesting a pre-trial review, challenging the charge and defending at trial.
- Appealing against the judgment.

## For victims
- Preparing the [criminal complaint](/en/guides/filing-a-criminal-complaint-portugal).
- Becoming an assistant and following the case.
- Claiming compensation (see [crime victims’ rights](/en/guides/crime-victim-rights-portugal)).

## Duty lawyer and legal aid
Those without means can apply to Social Security for legal aid and have a lawyer appointed. An accused person without a chosen lawyer always has one appointed for the steps where the law requires it.

## Fees
These depend on the complexity of the case, the stage it is at and whether there is a trial. After the first consultation, we send a clear fee proposal before starting.

## When to contact us
As early as possible: right after a notification, a roadside check or an arrest. We advise in Portuguese, English and French, in person in Albufeira or by video call. See [how criminal proceedings work](/en/guides/criminal-proceedings-in-portugal) and the [Criminal Law](/en/services/criminal-law) practice area.$t$, $t$[{"q": "Can I go to trial without a lawyer?", "a": "No, in most cases. If the accused has no lawyer, the court appoints one. Having a lawyer of your choice from the start allows more time to prepare the defence."}, {"q": "Do you help tourists or foreign nationals with cases in the Algarve?", "a": "Yes. We assist foreign suspects and victims, in Portuguese, English and French, including from abroad through a power of attorney."}]$t$::jsonb),
  ($t$processo-crime-como-funciona$t$, 'fr', $t$procedure-penale-au-portugal$t$, $t$La procédure pénale au Portugal$t$, $t$Procédure pénale au Portugal : enquête, accusation et procès$t$, $t$Les étapes d’une procédure pénale au Portugal : plainte, enquête, accusation ou classement, instruction, procès et appel, avec les délais pour réagir.$t$, $t$Guide · Droit pénal$t$, $t$Comment se déroule une procédure pénale au Portugal$t$, $t$Au Portugal, une procédure pénale commence par une plainte, un signalement ou la constatation directe des faits par les autorités. Vient ensuite l’enquête (inquérito), dirigée par le ministère public, qui se termine par une accusation ou un classement. Celui qui n’est pas d’accord peut demander l’instruction, une phase où un juge décide si l’affaire est renvoyée en jugement. Beaucoup de délais pour réagir sont courts, de 20 ou 30 jours : il est donc important de savoir tôt à quelle étape se trouve la procédure.$t$, $t$## 1. Le point de départ
- La [plainte](/fr/guides/porter-plainte-au-portugal) de la victime, un signalement des autorités ou la constatation des faits par la police.
- Certains crimes ne sont poursuivis que sur plainte de la victime ; d’autres, les crimes publics, le sont toujours.

## 2. L’enquête (inquérito)
- Dirigée par le ministère public, avec l’aide de la PSP, de la GNR ou de la police judiciaire.
- On rassemble les preuves : témoins, documents, expertises.
- La personne soupçonnée peut recevoir le statut d’[arguido (suspect)](/fr/guides/suspect-arguido-au-portugal).
- Elle se termine par une accusation, un classement ou, pour les infractions moins graves, une [suspension provisoire de la procédure](/fr/guides/suspension-provisoire-de-la-procedure-au-portugal).

## 3. L’instruction (facultative)
- L’arguido peut la demander pour éviter le procès ; la victime constituée assistente peut la demander pour contester un classement.
- Le délai pour la demander est, en règle générale, de 20 jours à compter de la notification.
- Un juge d’instruction décide s’il existe des indices suffisants pour renvoyer l’affaire en jugement.

## 4. Le procès
- L’accusé peut présenter sa défense et désigner des témoins, en règle générale dans un délai de 20 jours.
- À l’audience, les preuves sont présentées et le tribunal décide : acquittement ou condamnation.
- En cas de flagrant délit, comme l’[alcool au volant](/fr/guides/alcool-au-volant-au-portugal), un jugement en procédure accélérée est possible.

## 5. L’appel
Le jugement peut faire l’objet d’un appel devant la cour d’appel, en règle générale dans un délai de 30 jours.

## Victimes
La victime peut intervenir dans la procédure comme assistente et demander une indemnisation. Voir [droits des victimes](/fr/guides/droits-des-victimes-au-portugal).

## Quand consulter une avocate
Dès réception d’une notification, d’une convocation pour témoigner ou de l’attribution du statut d’arguido. Voir [faut-il un avocat pénaliste ?](/fr/guides/avocat-penaliste-au-portugal) et le domaine [Droit pénal](/fr/services/droit-penal).$t$, $t$[{"q": "Combien de temps dure une procédure pénale au Portugal ?", "a": "Cela varie beaucoup. La loi fixe des délais indicatifs pour l’enquête, de six à huit mois dans les cas courants, mais les affaires complexes durent plus longtemps. Les flagrants délits peuvent être jugés en quelques jours."}, {"q": "J’ai reçu une notification du tribunal. Dois-je répondre ?", "a": "Cela dépend de la notification. Certaines obligent à comparaître, d’autres ouvrent un délai pour réagir. Lisez attentivement la date et le délai et demandez conseil dès réception."}]$t$::jsonb),
  ($t$fui-constituido-arguido$t$, 'fr', $t$suspect-arguido-au-portugal$t$, $t$Statut d’arguido (suspect)$t$, $t$Statut d’arguido au Portugal : signification, droits et devoirs$t$, $t$Ce que signifie être arguido (suspect) au Portugal : droits (silence, avocat, information), devoirs, engagement d’identité et de résidence et étapes suivantes.$t$, $t$Guide · Droit pénal$t$, $t$Devenir arguido : ce que cela signifie et que faire$t$, $t$Recevoir le statut d’arguido signifie que la personne est formellement soupçonnée dans une procédure pénale portugaise. Ce n’est ni une accusation ni une condamnation : c’est un statut qui donne des droits de la défense, comme celui de ne pas répondre aux questions sur les faits et d’être assisté par un avocat. En règle générale, l’arguido signe un engagement d’identité et de résidence (termo de identidade e residência), par lequel il s’engage à se présenter lorsqu’il est convoqué et à signaler tout changement d’adresse.$t$, $t$## Droits de l’arguido
- Être informé des faits qui lui sont reprochés et de ses droits.
- Ne pas répondre aux questions sur les faits, sans que ce silence puisse lui nuire.
- Choisir un avocat ou demander la désignation d’un défenseur, et s’entretenir avec lui en privé.
- Présenter des preuves et demander des actes d’enquête.
- Bénéficier d’un interprète gratuit s’il ne parle pas portugais.

## Devoirs de l’arguido
- Se présenter lorsqu’il est convoqué par le ministère public, le juge ou la police.
- Répondre avec exactitude sur son identité.
- Respecter les mesures de contrainte qui lui sont imposées.

## Engagement d’identité et de résidence
C’est la mesure de contrainte la plus légère. L’arguido indique une adresse pour les notifications et s’engage à se présenter et à ne pas déménager, ni s’absenter plus de cinq jours, sans le signaler. Les notifications envoyées à cette adresse sont réputées reçues.

## Interrogatoire
- Il peut être entendu par la police, le ministère public ou un juge.
- Avant de parler, il est conseillé de consulter un avocat : ce que vous dites peut être utilisé dans la procédure.

## La suite
L’enquête se poursuit et se termine par une accusation, un classement ou une [suspension provisoire de la procédure](/fr/guides/suspension-provisoire-de-la-procedure-au-portugal). Voir [la procédure pénale au Portugal](/fr/guides/procedure-penale-au-portugal).

## En cas d’arrestation
Les règles de l’arrestation sont différentes et les délais très courts. Voir [arrestation : les 48 premières heures](/fr/guides/arrestation-au-portugal-premieres-48-heures).

## Quand consulter une avocate
Avant le premier interrogatoire, si possible. Voir le domaine [Droit pénal](/fr/services/droit-penal).$t$, $t$[{"q": "Être arguido figure-t-il au casier judiciaire ?", "a": "Non. Le statut d’arguido n’est pas une condamnation et ne figure pas au casier judiciaire. Seules les condamnations y sont inscrites."}, {"q": "Puis-je refuser de répondre ?", "a": "Oui. L’arguido a le droit de garder le silence sur les faits, et ce silence ne peut pas être retenu contre lui. Il doit toutefois répondre avec exactitude sur son identité."}]$t$::jsonb),
  ($t$fui-detido-o-que-acontece$t$, 'fr', $t$arrestation-au-portugal-premieres-48-heures$t$, $t$Arrestation : les 48 premières heures$t$, $t$Arrestation au Portugal : ce qui se passe les 48 premières heures$t$, $t$Les droits de la personne arrêtée au Portugal : avocat, famille et consulat prévenus, interprète, présentation à un juge sous 48 heures et mesures de contrainte.$t$, $t$Guide · Droit pénal$t$, $t$Arrêté au Portugal : ce qui se passe les 48 premières heures$t$, $t$Toute personne arrêtée au Portugal doit être présentée à un juge dans un délai maximal de 48 heures, qui décide du maintien en détention et des mesures de contrainte. Dès le premier instant, elle a le droit d’être informée du motif, de parler à un avocat, de prévenir un proche et, si elle est étrangère, de contacter son consulat et d’avoir un interprète. Elle a aussi le droit de ne faire aucune déclaration sur les faits.$t$, $t$## Droits de la personne arrêtée
- Être informée du motif de l’arrestation.
- Être assistée par un avocat, choisi ou commis d’office, et s’entretenir avec lui en privé.
- Prévenir un proche ou une personne de confiance.
- Étrangers : contacter leur consulat et bénéficier d’un interprète gratuit.
- Ne pas répondre aux questions sur les faits.

## Quand y a-t-il arrestation
- En flagrant délit, par exemple pour [alcool au volant](/fr/guides/alcool-au-volant-au-portugal) à 1,2 g/l ou plus.
- Sur mandat d’un juge ou du ministère public.

## Dans les 48 heures
- La personne est présentée à un juge pour un premier interrogatoire judiciaire, en présence d’un avocat.
- Pour les infractions moins graves commises en flagrant délit, elle peut être jugée en procédure accélérée ou libérée avec une convocation.

## Mesures de contrainte
Selon la gravité des faits et les risques de fuite, de récidive ou d’atteinte aux preuves, le juge peut imposer :
- Un engagement d’identité et de résidence.
- Une caution.
- Un pointage régulier au commissariat.
- Une interdiction de contact, de quitter le pays ou de fréquenter certains lieux.
- Une assignation à résidence, sous surveillance électronique.
- La détention provisoire, seulement pour les infractions les plus graves et lorsque les autres mesures ne suffisent pas.

## Touristes et étrangers
Un touriste arrêté en Algarve a les mêmes droits. S’il reçoit une interdiction de quitter le pays, il ne peut pas rentrer chez lui avant la décision ou la modification de la mesure. C’est pourquoi la défense des premiers jours est décisive.

## Famille de la personne arrêtée
Contactez immédiatement une avocate : elle peut assister la personne lors de l’interrogatoire et informer la famille des étapes suivantes. Voir le domaine [Droit pénal](/fr/services/droit-penal).$t$, $t$[{"q": "Combien de temps peut-on être détenu sans voir un juge ?", "a": "48 heures au maximum. Dans ce délai, la personne doit être libérée ou présentée à un juge, qui statue sur la détention et les mesures de contrainte."}, {"q": "Un étranger arrêté au Portugal a-t-il droit à un interprète ?", "a": "Oui, gratuitement, et il a aussi le droit que le consulat de son pays soit informé de l’arrestation."}]$t$::jsonb),
  ($t$queixa-crime$t$, 'fr', $t$porter-plainte-au-portugal$t$, $t$Porter plainte$t$, $t$Porter plainte au Portugal : où, comment et dans quel délai$t$, $t$Comment porter plainte au Portugal : auprès de la PSP, de la GNR, du ministère public ou en ligne, délai de six mois, crimes publics, semi-publics et privés.$t$, $t$Guide · Droit pénal$t$, $t$Comment porter plainte au Portugal$t$, $t$Une plainte pénale (queixa-crime) peut être déposée au Portugal auprès de la PSP, de la GNR, de la police judiciaire, du ministère public ou, pour certaines infractions, en ligne. Pour de nombreuses infractions, comme les violences simples, les menaces ou le vol simple, la plainte doit être déposée dans les six mois suivant le jour où la victime a eu connaissance des faits et de leur auteur. Pour les crimes publics, comme les violences conjugales ou le vol avec violence, la procédure avance même sans plainte.$t$, $t$## Où porter plainte
- Dans n’importe quel commissariat de la PSP ou poste de la GNR.
- Auprès des services du ministère public.
- En ligne, via le système de plainte électronique, pour certaines infractions.
- Par écrit, par l’intermédiaire d’un avocat, avec la description des faits et l’indication des preuves.

## Ce qu’il faut indiquer
- La date, le lieu et la description des faits.
- L’identité de l’auteur, si elle est connue.
- Les témoins, photos, messages, certificats médicaux et autres documents.

## Types d’infractions
- **Publiques :** la procédure avance sans plainte, par exemple pour les violences conjugales ou le vol avec violence.
- **Semi-publiques :** une plainte est nécessaire dans les six mois, par exemple pour les violences simples, les menaces ou le vol simple. La plainte peut être retirée jusqu’au jugement.
- **Privées :** il faut une plainte, la constitution d’assistente et une accusation par la victime elle-même, par exemple pour l’injure et la diffamation.

## Après la plainte
Le ministère public ouvre une enquête. La victime peut se constituer assistente pour intervenir dans la procédure et demander une indemnisation. Voir [droits des victimes](/fr/guides/droits-des-victimes-au-portugal).

## Coûts
Porter plainte est gratuit. Se constituer assistente implique le paiement de frais de justice, sauf si la victime bénéficie de l’aide juridictionnelle.

## Voir aussi
[La procédure pénale au Portugal](/fr/guides/procedure-penale-au-portugal) et, en cas de violence dans la famille, [violences conjugales](/fr/guides/violences-conjugales-au-portugal).$t$, $t$[{"q": "De combien de temps je dispose pour porter plainte ?", "a": "Pour les infractions semi-publiques et privées, six mois à compter du jour où vous avez eu connaissance des faits et de leur auteur. Pour les crimes publics, ce délai n’existe pas, mais l’infraction peut se prescrire."}, {"q": "Puis-je retirer ma plainte après l’avoir déposée ?", "a": "Pour les infractions semi-publiques et privées, oui, jusqu’au jugement de première instance, si l’accusé ne s’y oppose pas. Pour les crimes publics, le retrait ne met pas fin à la procédure."}]$t$::jsonb),
  ($t$conducao-sob-efeito-de-alcool$t$, 'fr', $t$alcool-au-volant-au-portugal$t$, $t$Alcool au volant au Portugal$t$, $t$Alcool au volant au Portugal : amendes, délit et permis de conduire$t$, $t$Taux d’alcool au volant au Portugal : contravention de 0,5 à 1,2 g/l, délit à partir de 1,2 g/l, amendes, suspension du permis, points et procédure accélérée.$t$, $t$Guide · Droit pénal$t$, $t$Alcool au volant au Portugal : ce que vous risquez$t$, $t$Au Portugal, conduire avec un taux d’alcool dans le sang de 0,5 g/l ou plus est une contravention, sanctionnée par une amende, une interdiction de conduire et un retrait de points. À partir de 1,2 g/l, c’est un délit, puni d’une peine de prison jusqu’à un an ou d’une amende et d’une interdiction de conduire de trois mois à trois ans. Pour les titulaires du permis depuis moins de trois ans et les conducteurs professionnels, la limite est de 0,2 g/l. En cas de flagrant délit, le jugement peut intervenir en quelques jours.$t$, $t$## Seuils
- **De 0,5 à moins de 0,8 g/l :** contravention grave. Amende de 250 € à 1 250 €, interdiction de conduire de 1 mois à 1 an et retrait de 3 points.
- **De 0,8 à moins de 1,2 g/l :** contravention très grave. Amende de 500 € à 2 500 €, interdiction de conduire de 2 mois à 2 ans et retrait de 5 points.
- **1,2 g/l ou plus :** délit. Prison jusqu’à 1 an ou jusqu’à 120 jours-amende, interdiction de conduire de 3 mois à 3 ans et retrait de 6 points.
- **Permis de moins de 3 ans et conducteurs professionnels :** limite de 0,2 g/l.

## Refuser le contrôle
Refuser le contrôle d’alcoolémie constitue le délit de désobéissance, avec des peines semblables à celles de la conduite à 1,2 g/l ou plus. Le conducteur a droit à une contre-expertise, par un nouveau test ou une prise de sang.

## En cas de délit
- En flagrant délit, le conducteur peut être arrêté et jugé en procédure accélérée, souvent le jour même ou en quelques jours (voir [arrestation](/fr/guides/arrestation-au-portugal-premieres-48-heures)).
- Pour une première infraction, une [suspension provisoire de la procédure](/fr/guides/suspension-provisoire-de-la-procedure-au-portugal) est souvent possible : l’affaire est classée si le conducteur respecte certaines conditions, qui comprennent en règle générale une période sans conduire.
- En cas de condamnation, l’interdiction de conduire est obligatoire et le permis doit être remis dans le délai fixé.

## Conducteurs étrangers
Les mêmes règles s’appliquent aux touristes et aux résidents titulaires d’un permis étranger. L’interdiction de conduire s’applique au Portugal, et l’affaire peut être signalée au pays qui a délivré le permis.

## Quand consulter une avocate
Juste après le contrôle et avant le jugement : la défense des premiers jours peut éviter une condamnation. Voir le domaine [Droit pénal](/fr/services/droit-penal).$t$, $t$[{"q": "À partir de quel taux l’alcool au volant est-il un délit au Portugal ?", "a": "À partir de 1,2 g/l. En dessous, entre 0,5 et 1,2 g/l, c’est une contravention, avec amende, interdiction de conduire et retrait de points."}, {"q": "Puis-je éviter une condamnation si c’est la première fois ?", "a": "Souvent, oui, grâce à la suspension provisoire de la procédure. L’affaire est classée si vous respectez les conditions fixées, qui comprennent en général une période sans conduire et le versement d’une somme à une association."}]$t$::jsonb),
  ($t$violencia-domestica$t$, 'fr', $t$violences-conjugales-au-portugal$t$, $t$Violences conjugales$t$, $t$Violences conjugales au Portugal : trouver de l’aide et se protéger$t$, $t$Que faire en cas de violences conjugales ou familiales au Portugal : numéros d’urgence et d’aide, plainte, statut de victime, mesures de protection, logement et enfants.$t$, $t$Guide · Droit pénal$t$, $t$Violences conjugales et familiales : obtenir de l’aide et une protection$t$, $t$En cas de danger immédiat, appelez le 112. La violence domestique est un crime public au Portugal : la procédure avance même sans plainte de la victime, et toute personne peut la signaler. Elle couvre les violences physiques et psychologiques, les menaces, le contrôle, les atteintes à la liberté et les infractions sexuelles, entre époux, ex-époux, partenaires, parents et enfants ou autres personnes vivant ensemble. La victime a droit à une protection, à un soutien et à l’information.$t$, $t$## Obtenir de l’aide
- **112 :** urgences.
- **Service d’information aux victimes de violence domestique :** ligne gratuite 800 202 148, 24 heures sur 24, et SMS 3060.
- **APAV (association d’aide aux victimes) :** ligne d’aide 116 006, gratuite.
- La PSP et la GNR disposent d’équipes spécialisées pour ces situations.

## Ce qui constitue une violence domestique
- Les violences physiques, même sans trace.
- Les insultes, humiliations, menaces et intimidations répétées.
- Le contrôle de l’argent, du téléphone, des sorties ou des contacts.
- Les infractions sexuelles.
- C’est un crime puni de 1 à 5 ans de prison, davantage s’il est commis devant des mineurs ou au domicile de la victime.

## Statut de victime
Après le signalement, le statut de victime est attribué. Il donne droit à l’information sur la procédure, à un soutien psychologique et social, à une protection et, dans certains cas, à un hébergement en foyer.

## Mesures de protection
Le tribunal peut, en urgence :
- Éloigner l’agresseur du logement familial.
- Interdire tout contact avec la victime, sous surveillance électronique.
- Imposer d’autres mesures de contrainte et, dans les cas les plus graves, la détention provisoire.

## Enfants et logement
- Les violences pèsent lourdement dans les décisions concernant les enfants : elles peuvent écarter l’exercice conjoint de l’autorité parentale (voir [autorité parentale](/fr/guides/autorite-parentale-au-portugal)).
- Elles sont aussi un motif de divorce, même sans accord (voir [divorce sans consentement](/fr/guides/divorce-sans-consentement-au-portugal)).

## Quand consulter une avocate
L’avocate peut représenter la victime comme assistente dans la procédure pénale, demander une indemnisation et traiter en parallèle le divorce, le logement et les enfants. Voir [droits des victimes](/fr/guides/droits-des-victimes-au-portugal) et le domaine [Droit pénal](/fr/services/droit-penal).$t$, $t$[{"q": "La victime peut-elle retirer sa plainte pour violences conjugales ?", "a": "Non. La violence domestique est un crime public, et la procédure se poursuit même si la victime ne le souhaite plus. Dans certains cas, la victime peut demander une suspension provisoire de la procédure."}, {"q": "La violence psychologique est-elle aussi une violence domestique ?", "a": "Oui. Les insultes, humiliations, menaces et le contrôle répétés peuvent constituer le crime de violence domestique, même sans violences physiques."}]$t$::jsonb),
  ($t$suspensao-provisoria-do-processo$t$, 'fr', $t$suspension-provisoire-de-la-procedure-au-portugal$t$, $t$Suspension provisoire de la procédure$t$, $t$Suspension provisoire de la procédure au Portugal : éviter le procès$t$, $t$Fonctionnement de la suspension provisoire de la procédure au Portugal : infractions jusqu’à 5 ans, conditions, durée jusqu’à 2 ans et classement sans condamnation.$t$, $t$Guide · Droit pénal$t$, $t$Suspension provisoire de la procédure : éviter le procès$t$, $t$La suspension provisoire de la procédure (suspensão provisória do processo) permet d’éviter le procès pour les infractions moins graves, punies d’une peine de prison jusqu’à cinq ans. Le ministère public, avec l’accord du juge d’instruction, de l’arguido et de l’assistente, suspend la procédure pendant une période, en règle générale jusqu’à deux ans, et fixe des conditions, comme indemniser la victime ou verser une somme à une association. Si l’arguido les respecte, l’affaire est classée et il n’y a pas de condamnation.$t$, $t$## Conditions d’accès
- Infraction punie d’une peine de prison jusqu’à cinq ans ou d’une peine autre que la prison.
- Accord de l’arguido et de l’assistente, s’il y en a un.
- Accord du juge d’instruction.
- Absence de condamnation ou de suspension provisoire antérieure pour une infraction de même nature.
- Faible culpabilité et mesures suffisantes pour répondre aux exigences de prévention.

## Obligations habituelles
- Indemniser la victime.
- Verser une somme à l’État ou à une association caritative.
- Effectuer un travail d’intérêt général.
- Ne pas fréquenter certains lieux ou ne pas contacter certaines personnes.
- Pour les infractions routières, une période sans conduire (voir [alcool au volant](/fr/guides/alcool-au-volant-au-portugal)).

## Comment la demander
Elle peut être proposée par le ministère public ou demandée par l’arguido ou l’assistente pendant l’enquête ou, plus tard, lors de l’instruction. Une proposition bien préparée, avec des obligations déjà réfléchies, augmente les chances qu’elle soit acceptée.

## Effets
- Pendant la suspension, la procédure est à l’arrêt et la prescription ne court pas.
- Si les obligations sont respectées, l’affaire est classée et ne peut pas être rouverte.
- Sinon, la procédure reprend vers l’accusation et le procès.
- Ce n’est pas une condamnation : elle ne figure donc pas comme antécédent au casier judiciaire.

## Violences conjugales
Dans les affaires de violence domestique, la suspension peut être demandée par la victime, selon des règles propres (voir [violences conjugales](/fr/guides/violences-conjugales-au-portugal)).

## Quand consulter une avocate
Dès l’attribution du statut d’arguido : c’est pendant l’enquête que la suspension se négocie le plus facilement. Voir [statut d’arguido](/fr/guides/suspect-arguido-au-portugal) et le domaine [Droit pénal](/fr/services/droit-penal).$t$, $t$[{"q": "La suspension provisoire figure-t-elle au casier judiciaire ?", "a": "Ce n’est pas une condamnation : elle ne figure donc pas comme antécédent au casier judiciaire. Elle est toutefois enregistrée pour empêcher une nouvelle suspension pour une infraction de même nature."}, {"q": "Que se passe-t-il si je ne respecte pas les obligations ?", "a": "La procédure reprend vers l’accusation et le procès. Ce qui a déjà été payé ou accompli n’est pas restitué."}]$t$::jsonb),
  ($t$vitima-de-crime-direitos$t$, 'fr', $t$droits-des-victimes-au-portugal$t$, $t$Droits des victimes$t$, $t$Victime d’une infraction au Portugal : droits et indemnisation$t$, $t$Les droits des victimes d’infractions au Portugal : information, protection, constitution d’assistente, demande d’indemnisation, soutien et victimes étrangères.$t$, $t$Guide · Droit pénal$t$, $t$Victime d’une infraction : quels sont mes droits ?$t$, $t$La victime d’une infraction au Portugal a le droit d’être informée de la procédure, d’être protégée et d’être indemnisée. Elle peut y participer activement en se constituant assistente, ce qui lui permet de présenter des preuves, d’accuser et de faire appel. La demande d’indemnisation du préjudice subi se fait, en règle générale, dans la procédure pénale elle-même, dans les 20 jours suivant la notification de l’accusation.$t$, $t$## Droits de la victime
- Être informée de l’avancement de la procédure et, le cas échéant, de la remise en liberté de l’accusé.
- Être protégée contre l’intimidation et les représailles.
- Un interprète et la traduction des actes essentiels, si elle ne parle pas portugais.
- Le soutien d’organismes comme l’APAV (116 006).

## Se constituer assistente
- La victime peut se constituer assistente, avec un avocat, et paie des frais de justice sauf si elle bénéficie de l’aide juridictionnelle.
- En tant qu’assistente, elle peut présenter des preuves, accuser, demander l’instruction en cas de classement et faire appel des décisions.
- Pour les infractions privées, comme l’injure et la diffamation, la constitution d’assistente est obligatoire.

## Demander une indemnisation
- Les préjudices matériels et moraux se réclament, en règle générale, dans la procédure pénale.
- La victime doit manifester son intention de demander une indemnisation et déposer sa demande dans les 20 jours suivant la notification de l’accusation.
- Pour certaines infractions violentes et les violences conjugales, si l’auteur ne paie pas, l’État peut avancer une indemnisation par l’intermédiaire de la Commission de protection des victimes d’infractions.

## Victimes étrangères
Les touristes victimes d’une infraction en Algarve peuvent porter plainte au Portugal et suivre la procédure à distance, par un avocat muni d’une procuration. Ils peuvent aussi porter plainte dans leur pays, qui la transmet au Portugal, s’il s’agit d’un pays de l’Union européenne.

## Voir aussi
[Porter plainte](/fr/guides/porter-plainte-au-portugal), [la procédure pénale au Portugal](/fr/guides/procedure-penale-au-portugal) et [violences conjugales](/fr/guides/violences-conjugales-au-portugal).

## Quand consulter une avocate
Avant de porter plainte, lorsque l’infraction a causé un préjudice important, et chaque fois que vous souhaitez suivre la procédure comme assistente. Voir le domaine [Droit pénal](/fr/services/droit-penal).$t$, $t$[{"q": "Ai-je besoin d’un avocat pour demander une indemnisation ?", "a": "Cela dépend du montant. Pour les demandes d’un montant plus élevé, la représentation par avocat est obligatoire. Même lorsqu’elle ne l’est pas, un avocat aide à prouver et à chiffrer le préjudice."}, {"q": "J’ai été victime d’une infraction pendant mes vacances en Algarve. Dois-je revenir au Portugal ?", "a": "Pas toujours. Avec un avocat au Portugal et une procuration, vous pouvez suivre la procédure à distance. Il peut être nécessaire de témoigner, ce qui se fait parfois par visioconférence."}]$t$::jsonb),
  ($t$advogado-penal$t$, 'fr', $t$avocat-penaliste-au-portugal$t$, $t$Faut-il un avocat pénaliste ?$t$, $t$Faut-il un avocat pénaliste au Portugal ? Quand est-ce obligatoire$t$, $t$Quand l’avocat est obligatoire ou utile dans une procédure pénale au Portugal : suspect, arrestation, procès, victime, avocat commis d’office et honoraires.$t$, $t$Guide · Droit pénal$t$, $t$Ai-je besoin d’un avocat dans une procédure pénale ?$t$, $t$Dans de nombreux actes de la procédure pénale portugaise, l’avocat est obligatoire : lors du premier interrogatoire d’un suspect arrêté, de l’instruction, du procès et de l’appel. Si l’arguido ne choisit pas d’avocat, un avocat est commis d’office. Mais la défense commence plus tôt : ce qui est dit au premier interrogatoire et les décisions prises pendant l’enquête déterminent souvent l’issue. Pour les victimes, l’avocat est nécessaire pour intervenir comme assistente.$t$, $t$## Pour le suspect ou l’accusé
- Préparer l’interrogatoire et décider s’il faut faire une déclaration (voir [statut d’arguido](/fr/guides/suspect-arguido-au-portugal)).
- Assister lors de l’arrestation et du premier interrogatoire judiciaire (voir [arrestation](/fr/guides/arrestation-au-portugal-premieres-48-heures)).
- Négocier une [suspension provisoire de la procédure](/fr/guides/suspension-provisoire-de-la-procedure-au-portugal).
- Demander l’instruction, contester l’accusation et défendre au procès.
- Faire appel du jugement.

## Pour la victime
- Préparer la [plainte](/fr/guides/porter-plainte-au-portugal).
- Se constituer assistente et suivre la procédure.
- Demander une indemnisation (voir [droits des victimes](/fr/guides/droits-des-victimes-au-portugal)).

## Avocat commis d’office et aide juridictionnelle
Les personnes sans ressources peuvent demander l’aide juridictionnelle à la Sécurité sociale et obtenir la désignation d’un avocat. L’arguido sans avocat choisi a toujours un défenseur désigné pour les actes où la loi l’exige.

## Honoraires
Ils dépendent de la complexité de l’affaire, du stade de la procédure et de l’existence d’un procès. Après la première consultation, nous envoyons une proposition d’honoraires claire, avant de commencer.

## Quand nous contacter
Le plus tôt possible : juste après une notification, un contrôle routier ou une arrestation. Nous recevons en portugais, en anglais et en français, au cabinet à Albufeira ou par visioconférence. Voir [la procédure pénale au Portugal](/fr/guides/procedure-penale-au-portugal) et le domaine [Droit pénal](/fr/services/droit-penal).$t$, $t$[{"q": "Puis-je être jugé sans avocat ?", "a": "Non, dans la plupart des cas. Si l’accusé n’a pas d’avocat, le tribunal en désigne un. Avoir un avocat de son choix dès le départ permet de préparer la défense avec plus de temps."}, {"q": "Assistez-vous des touristes ou des étrangers ayant une affaire en Algarve ?", "a": "Oui. Nous assistons des suspects et des victimes étrangers, en portugais, en anglais et en français, y compris à distance grâce à une procuration."}]$t$::jsonb)
) as t (pt_slug, lang, slug, nav_label, title, meta_description, eyebrow, h1, intro, body, faq)
join public.site_pages pt on pt.slug = t.pt_slug and pt.lang = 'pt' and pt.translation_of is null
where not exists (select 1 from public.site_pages x where x.translation_of = pt.id and x.lang = t.lang)
  and not exists (select 1 from public.site_pages x where x.lang = t.lang and x.slug = t.slug);
