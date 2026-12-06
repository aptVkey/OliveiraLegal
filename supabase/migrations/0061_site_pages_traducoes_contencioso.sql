-- Traduções EN e FR (rascunho) dos 8 guias de Contencioso e Arbitragem (0060).
-- Cada tradução fica ligada à página portuguesa (translation_of) e herda o tipo, o tema, a cidade e a ordem.
-- Revistas e publicadas pela sócia em Backoffice → Páginas do site. Não altera traduções que já existam.
insert into public.site_pages (slug, kind, topic, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, status, sort, lang, translation_of)
select t.slug, pt.kind, pt.topic, pt.city, t.nav_label, t.title, t.meta_description, t.eyebrow, t.h1, t.intro, t.body, t.faq, 'rascunho', pt.sort, t.lang, pt.id
from (values
  ($t$acao-em-tribunal-como-funciona$t$, 'en', $t$civil-court-proceedings-portugal$t$, $t$How a court case works$t$, $t$Civil Court Proceedings in Portugal: How a Lawsuit Works$t$, $t$The stages of a civil lawsuit in Portugal: statement of claim, service, 30-day defence, preliminary hearing, trial, judgment and appeal. Deadlines and alternatives.$t$, $t$Guide · Litigation and Arbitration$t$, $t$Going to court in Portugal: how a civil lawsuit works$t$, $t$A civil lawsuit in Portugal starts with the statement of claim (petição inicial), in which the claimant sets out the facts and what they are asking for. The other party is served and, as a rule, has 30 days to file a defence. This is often followed by a preliminary hearing, a trial with witnesses and the judgment, which can be appealed within 30 days. Before going ahead, it is worth considering quicker and cheaper alternatives, such as negotiation, mediation, small claims courts or a payment order.$t$, $t$## Before the case
- Gather the evidence: contracts, invoices, messages, photographs, witnesses.
- Send a letter of claim with a deadline to reply: it often settles the matter.
- Check the deadlines: some rights become time-barred or lapse (see [limitation periods](/en/guides/limitation-periods-portugal)).
- Consider the alternatives: for debts, a [payment order](/en/guides/payment-order-injuncao-portugal); for amounts up to €15,000, [small claims courts and mediation](/en/guides/small-claims-courts-and-mediation-portugal).

## The stages
1. **Statement of claim:** the claimant describes the facts, attaches the evidence and states what they ask for.
2. **Service:** the other party is formally notified of the case.
3. **Defence:** as a rule, 30 days to respond (see [served with a lawsuit](/en/guides/served-with-a-lawsuit-portugal)).
4. **Preliminary hearing:** the judge tries to reach a settlement, defines the issues in dispute and schedules the trial.
5. **Trial:** the parties and witnesses are heard and the evidence is examined.
6. **Judgment:** the judge decides.
7. **Appeal:** as a rule, 30 days to appeal, where the amount allows it.

## After the judgment
If the losing party does not comply, the judgment allows enforcement and seizure of assets. See [enforcement and seizure](/en/guides/enforcement-and-seizure-of-assets-portugal).

## Time and cost
A defended case usually takes one to several years to reach a final judgment. There are court fees and lawyer’s fees. See [court costs](/en/guides/court-costs-portugal).

## When to speak to a lawyer
Before sending the first letter or as soon as you are served. See [do I need a lawyer to go to court?](/en/guides/litigation-lawyer-portugal) and the [Litigation and Arbitration](/en/services/litigation-and-arbitration) practice area.$t$, $t$[{"q": "How long does a court case take in Portugal?", "a": "It varies widely with complexity, the other party’s opposition and the court. A defended case usually takes one to several years, longer with an appeal. That is why a settlement before or during the case is often the best outcome."}, {"q": "Is a lawyer mandatory?", "a": "As a rule, yes, when the claim is worth more than €5,000, and always on appeal. Below that, the law does not require one, but a lawyer helps prepare the evidence and avoid missing deadlines."}]$t$::jsonb),
  ($t$fui-citado-para-uma-acao$t$, 'en', $t$served-with-a-lawsuit-portugal$t$, $t$Served with a lawsuit$t$, $t$Served with a Lawsuit in Portugal: Deadlines and What to Do$t$, $t$What to do when you are served by a Portuguese court: 30 days to file a defence, extra time, default, enforcement and the 20-day deadline to oppose.$t$, $t$Guide · Litigation and Arbitration$t$, $t$Served with a lawsuit: what to do$t$, $t$Being served (citado) means someone has started court proceedings against you in Portugal. In an ordinary claim, you usually have 30 days to file a defence, plus some extra days in certain cases, for example if the papers were received by someone else or you live abroad. If you do not respond, the facts alleged may be treated as admitted and the case decided against you. In enforcement proceedings, the deadline to oppose is 20 days.$t$, $t$## First: identify the type of case
- **Declaratory claim:** someone asks the court to recognise a right or a debt. Usual deadline for a defence: 30 days.
- **Enforcement:** someone already has a title, such as a judgment or an unopposed payment order, and asks for seizure. Deadline to oppose: 20 days.
- **Payment order:** 15 days to pay or oppose (see [payment order](/en/guides/payment-order-injuncao-portugal)).
- **Urgent or special proceedings:** may have shorter deadlines.

## How deadlines are counted
- Court deadlines run continuously, but are suspended during the court holidays, except in urgent proceedings.
- If the deadline falls on a day the court is closed, it moves to the next working day.
- Extra time (dilação) may apply, for example when the papers were served on another person or the person served lives outside the district or abroad.

## If you do not respond
In a declaratory claim, failing to file a defence usually means the facts alleged are treated as admitted. The decision can then be used to seize your assets.

## What to do now
- Keep the envelope and note the date you received the papers.
- Gather the documents on the matter.
- Speak to a lawyer as early as possible: the defence must be prepared within the deadline, and in many cases a lawyer is mandatory.

## See also
[How a court case works](/en/guides/civil-court-proceedings-portugal) and [enforcement and seizure](/en/guides/enforcement-and-seizure-of-assets-portugal).$t$, $t$[{"q": "I was served while I was away. Has the deadline already started?", "a": "It depends on how service was made. There are specific rules when the letter is received by someone else or left with a notice. Take the papers to a lawyer to confirm the exact date from which the deadline runs."}, {"q": "Can I ask for more time to file a defence?", "a": "In some cases, yes, for example where there is good reason and the case is complex, but an extension is not automatic. The safest course is to prepare the defence within the normal deadline."}]$t$::jsonb),
  ($t$quanto-custa-um-processo$t$, 'en', $t$court-costs-portugal$t$, $t$Court costs$t$, $t$Court Costs in Portugal: Fees, Costs and Lawyer’s Fees$t$, $t$The costs of a lawsuit in Portugal: court fees, recoverable costs, lawyer’s fees, who pays at the end and legal aid.$t$, $t$Guide · Litigation and Arbitration$t$, $t$How much does a court case cost in Portugal?$t$, $t$A court case in Portugal has three kinds of cost: the court fee (taxa de justiça), which each party pays and which depends on the value of the claim; other charges, such as expert reports; and lawyer’s fees. At the end, the losing party pays the court costs and part of the winner’s expenses, but this rarely covers everything. People on low incomes can apply to Social Security for legal aid.$t$, $t$## Court fee
- Paid by each party on entering the proceedings, calculated in units of account according to the value of the claim.
- In more complex cases, an additional fee may be due at the end.

## Charges
Expert reports, travel, translations and other case expenses.

## Lawyer’s fees
These depend on complexity, time and the stage of the case. After the first consultation, we send a clear fee proposal before starting.

## Who pays at the end
- The losing party is ordered to pay the court costs.
- The winning party can claim recoverable costs from the other: the court fee they paid and a contribution towards lawyer’s fees, within legal limits.
- If each party wins in part, costs are split proportionally.

## Cheaper alternatives
- A [payment order](/en/guides/payment-order-injuncao-portugal) to collect debts.
- [Small claims courts and mediation](/en/guides/small-claims-courts-and-mediation-portugal), for amounts up to €15,000.
- A settlement, before or during the case, which saves both parties time and money.

## Legal aid
Applied for from Social Security, based on household income. It can waive the court fee and include the appointment of a lawyer.$t$, $t$[{"q": "Does the winning party recover what it paid its lawyer?", "a": "In part. Recoverable costs include a contribution towards lawyer’s fees, but it is capped by law, so it rarely covers everything paid."}, {"q": "How much is the court fee?", "a": "It depends on the value of the claim and the type of proceedings, and is set in units of account under a legal table. At the first consultation we tell you the amount that applies to your case."}]$t$::jsonb),
  ($t$prazos-de-prescricao$t$, 'en', $t$limitation-periods-portugal$t$, $t$Limitation periods$t$, $t$Limitation Periods in Portugal: How Long You Have to Make a Claim$t$, $t$The main limitation periods in Portugal: 20 years, 5 years, 3 years for damages, presumptive periods, utility bills and how the period is interrupted.$t$, $t$Guide · Litigation and Arbitration$t$, $t$Limitation periods: how long you have to make a claim$t$, $t$Limitation (prescrição) is the loss of the right to demand a debt or compensation because it was not exercised within the legal period. In Portugal, the general period is 20 years, but many are much shorter: 5 years for rents and interest, 3 years for compensation for damage, and only 6 months for bills for services such as electricity or telecoms. Service of court proceedings or the debtor’s acknowledgement of the debt interrupts the period.$t$, $t$## Main periods
- **20 years:** the general period, for example for most contract debts.
- **5 years:** rents, interest, condominium fees and other periodic payments.
- **3 years:** compensation for damage outside a contract, such as an accident, counted from when the injured party learned of their right.
- **6 months or 2 years (presumptive periods):** certain everyday debts, such as those of traders to consumers, are presumed paid after that time.
- **6 months:** essential public services such as water, electricity, gas and telecoms, counted from when the service was provided.
- **1 year:** employment claims, counted from the end of the employment contract.

## Interrupting the period
- Service or judicial notification on the debtor.
- Acknowledgement of the debt by the debtor, for example a part payment or a written payment proposal.
- After an interruption, the period starts again from the beginning.

## Limitation and lapse
Lapse (caducidade) is different: it is the deadline to take a step or bring a claim, and as a rule it cannot be interrupted. For example, challenging resolutions or reporting defects have short lapse periods.

## Limitation must be raised
The court does not apply it of its own motion: the defendant must raise it in their defence (see [served with a lawsuit](/en/guides/served-with-a-lawsuit-portugal)).

## When to speak to a lawyer
As soon as you realise you have a claim to make or an old debt is being chased: the period may be close to ending. See the [Litigation and Arbitration](/en/services/litigation-and-arbitration) practice area.$t$, $t$[{"q": "Can an old debt still be collected?", "a": "It can, if it is not time-barred. If the period has passed, the debtor can raise limitation and no longer be obliged to pay. But they must raise it: if they pay, they cannot later ask for the money back."}, {"q": "Does a letter chasing payment interrupt the limitation period?", "a": "A simple letter, as a rule, does not. The period is interrupted by service or judicial notification, or by the debtor acknowledging the debt."}]$t$::jsonb),
  ($t$julgados-de-paz-e-mediacao$t$, 'en', $t$small-claims-courts-and-mediation-portugal$t$, $t$Small claims courts and mediation$t$, $t$Small Claims Courts and Mediation in Portugal: Avoiding Court$t$, $t$How Portugal’s small claims courts (julgados de paz) work, up to €15,000 with a €70 fee, plus mediation, consumer arbitration centres and when they pay off.$t$, $t$Guide · Litigation and Arbitration$t$, $t$Small claims courts and mediation: alternatives to court$t$, $t$Portugal’s small claims courts (julgados de paz) resolve civil disputes worth up to €15,000 quickly and cheaply: the fee is €70, paid by the losing party, or €25 per party if agreement is reached in mediation. They do not deal with family, inheritance or employment matters. Mediation, inside or outside these courts, helps the parties reach an agreement with a mediator’s help. For consumer disputes, there are free or low-cost arbitration centres.$t$, $t$## Small claims courts (julgados de paz)
- Civil disputes up to €15,000, such as debts, condominium, tenancy, civil liability and property rights.
- They do not deal with family, inheritance, employment or crimes.
- They usually start with a mediation session. Without agreement, the case goes to a hearing, with a quick decision.
- A lawyer is not mandatory, but is possible and often useful.
- They only exist in some municipalities: check whether one has jurisdiction over your case.

## Mediation
- An impartial mediator helps the parties negotiate.
- The agreement can be approved by a court, giving it the force of a judgment.
- It works well in disputes between neighbours, shareholders, relatives or business partners who want to keep the relationship.

## Consumer arbitration
Disputes between consumers and businesses, such as purchases, repairs or services, can go to consumer arbitration centres, at low or no cost. For businesses that have signed up, the decision is binding.

## Commercial arbitration
For disputes between businesses, especially high-value or international ones, see [arbitration](/en/guides/arbitration-portugal).

## When going to court pays off
When the amount exceeds €15,000, the matter is outside the small claims courts’ jurisdiction or the other party will not negotiate. See [how a court case works](/en/guides/civil-court-proceedings-portugal).$t$, $t$[{"q": "How much does a small claims case cost in Portugal?", "a": "The fee is €70, paid by the losing party after the decision. If agreement is reached in mediation, each party pays €25."}, {"q": "Does a small claims court decision have the same force as a judgment?", "a": "Yes. The decision and an approved agreement have the force of a judgment and can be enforced if not complied with."}]$t$::jsonb),
  ($t$arbitragem$t$, 'en', $t$arbitration-portugal$t$, $t$Arbitration$t$, $t$Arbitration in Portugal: How It Works and When It Beats Court$t$, $t$Voluntary arbitration in Portugal: arbitration clause, choosing arbitrators, speed, confidentiality, costs, appeals and setting aside the award.$t$, $t$Guide · Litigation and Arbitration$t$, $t$Arbitration: resolving disputes outside the courts$t$, $t$In arbitration, the parties agree to hand their dispute to one or more arbitrators of their choice, instead of a state court. The decision, the arbitral award, has the same force as a court judgment. It is usually faster and confidential, and lets the parties choose specialist arbitrators, but it is also more expensive. It is only possible when the parties agree to it, normally through a clause in the contract.$t$, $t$## How a case gets to arbitration
- **Arbitration clause:** a clause in the contract stating that future disputes will go to arbitration.
- **Submission agreement:** an agreement made after the dispute arises.
- Arbitration can be institutional, at an arbitration centre with its own rules, or ad hoc, organised by the parties.

## Advantages
- Speed: deadlines are usually much shorter than in the courts.
- Arbitrators chosen for their expertise in the subject.
- Confidentiality.
- Useful in international contracts, with parties from several countries.

## Disadvantages
- Cost: arbitrators’ and arbitration centre fees.
- Limited appeal: as a rule, there is only an appeal if the parties provided for one.
- The award can be set aside by the Court of Appeal, but only on limited grounds, such as breach of fundamental procedural principles.

## When it pays off
- High-value contracts between businesses.
- Technical disputes, such as construction, technology or shareholder agreements.
- International relationships, where neither party wants to go to the other country’s courts.

## Drafting the clause
A poorly drafted arbitration clause can cause arguments before the dispute even begins: how many arbitrators, which centre, which language, which law. See [commercial contracts](/en/guides/commercial-contracts-portugal).

## Alternatives
For lower amounts, see [small claims courts and mediation](/en/guides/small-claims-courts-and-mediation-portugal).$t$, $t$[{"q": "Is an arbitral award binding?", "a": "Yes. It has the same force as a court judgment and can be enforced through the courts if not complied with."}, {"q": "Can I refuse arbitration if I signed a contract with that clause?", "a": "As a rule, no: the clause binds the parties. If the other party goes to court, you can ask for the case to be referred to arbitration. The clause can only be set aside if it is invalid or both parties agree."}]$t$::jsonb),
  ($t$penhora-o-que-pode-ser-penhorado$t$, 'en', $t$enforcement-and-seizure-of-assets-portugal$t$, $t$Enforcement and seizure$t$, $t$Enforcement and Seizure of Assets in Portugal: Limits and Defences$t$, $t$How seizure (penhora) works in Portugal: enforcement, enforcement agent, limits on seizing salary and bank accounts, the family home and the 20-day opposition.$t$, $t$Guide · Litigation and Arbitration$t$, $t$Seizure of assets: what can be seized and how to respond$t$, $t$When a creditor in Portugal has a judgment or another enforceable title and the debtor does not pay, they can start enforcement and ask for assets to be seized (penhora). Seizure is carried out by an enforcement agent and can reach bank accounts, salaries, property and vehicles, within limits: as a rule, two thirds of a salary cannot be seized, and an amount equal to the minimum wage is protected in a bank account. The debtor has 20 days to oppose the enforcement.$t$, $t$## How it starts
- The creditor files the enforcement application with the title: a judgment, an unopposed payment order, a document signed by the debtor acknowledging the debt, among others.
- An enforcement agent looks for assets and seizes them.
- The debtor is served and can pay, agree a payment plan or oppose.

## Limits on seizure
- **Salary and pensions:** as a rule, two thirds of the net amount cannot be seized, with an upper and lower limit linked to the national minimum wage.
- **Bank account:** an amount equal to the national minimum wage is protected.
- **Essential items:** items essential to daily life at home and tools of the trade are protected.
- **Family home:** has some protection. As a rule, it is only seized when other assets are not enough to pay the debt within a reasonable time, and for tax debts the sale of the permanent own home is, as a rule, barred.

## How to respond
- **Opposing the enforcement:** 20 days from service, for example if the debt does not exist, has been paid or is time-barred (see [limitation periods](/en/guides/limitation-periods-portugal)).
- **Opposing the seizure:** when assets were seized that could not be, or too many were seized.
- **Payment agreement:** the creditor and debtor can agree a plan in instalments.

## For creditors
A judgment or an unopposed payment order lets you move on to seizure. See [debt collection](/en/guides/debt-collection-portugal).

## When to speak to a lawyer
As soon as you are served or notified of the seizure: the 20-day deadline is short. See the [Litigation and Arbitration](/en/services/litigation-and-arbitration) practice area.$t$, $t$[{"q": "Can my whole salary be seized?", "a": "No. As a rule, two thirds of the net salary cannot be seized, within limits linked to the national minimum wage. If the salary is the only income, an amount equal to the minimum wage is always protected."}, {"q": "Can my house be seized?", "a": "It can, but the family home has some protection: as a rule, it is only seized when other assets are not enough. For tax debts, the sale of the permanent own home is, as a rule, barred."}]$t$::jsonb),
  ($t$advogado-de-contencioso$t$, 'en', $t$litigation-lawyer-portugal$t$, $t$Do I need a lawyer to go to court?$t$, $t$Do I Need a Lawyer to Go to Court in Portugal? When It Is Mandatory$t$, $t$When a lawyer is mandatory in Portuguese civil proceedings: claims over €5,000, appeals and enforcement. When it pays off, alternatives and fees.$t$, $t$Guide · Litigation and Arbitration$t$, $t$Do I need a lawyer to go to court?$t$, $t$In a Portuguese civil case, a lawyer is, as a rule, mandatory when the claim is worth more than €5,000, and always on appeal. Below that amount, and in small claims courts, you can act without a lawyer. But even when it is not mandatory, a lawyer often makes the difference: short deadlines, well-prepared evidence and choosing the right route, which is sometimes a settlement rather than a lawsuit.$t$, $t$## When it is mandatory
- Claims worth more than €5,000.
- Appeals, whatever the amount.
- Enforcement above certain amounts and when there is opposition.

## What a lawyer does in a dispute
- Assesses whether the case has merit and what it may cost, before starting.
- Sends the first letter and negotiates a settlement.
- Chooses the most suitable route: a [payment order](/en/guides/payment-order-injuncao-portugal), a [small claims court or mediation](/en/guides/small-claims-courts-and-mediation-portugal), [arbitration](/en/guides/arbitration-portugal) or a [court case](/en/guides/civil-court-proceedings-portugal).
- Prepares the claim or the defence and the evidence.
- Represents you at trial and on appeal.
- Handles enforcement and seizure (see [enforcement and seizure](/en/guides/enforcement-and-seizure-of-assets-portugal)).

## Legal aid
People on low incomes can ask Social Security to appoint a lawyer and waive the fees. See [court costs](/en/guides/court-costs-portugal).

## Fees
These depend on complexity, value and the stage of the case. After the first consultation, we send a clear fee proposal before starting.

## When to contact us
Before sending the first letter or as soon as you are served (see [served with a lawsuit](/en/guides/served-with-a-lawsuit-portugal)). We advise in Portuguese, English and French, in person in Albufeira or by video call. See the [Litigation and Arbitration](/en/services/litigation-and-arbitration) practice area.$t$, $t$[{"q": "Can I represent myself in a low-value case?", "a": "For claims up to €5,000 and in small claims courts, the law allows it. Even so, deadlines and the rules of evidence are demanding, and one mistake can lose the case."}, {"q": "Do you help people and businesses outside the Algarve?", "a": "Yes. We handle cases throughout Portugal and for clients abroad, with consultations by video call and a power of attorney."}]$t$::jsonb),
  ($t$acao-em-tribunal-como-funciona$t$, 'fr', $t$procedure-civile-au-portugal$t$, $t$La procédure civile au Portugal$t$, $t$Procédure civile au Portugal : comment se déroule un procès$t$, $t$Les étapes d’une action civile au Portugal : requête, assignation, défense en 30 jours, audience préalable, procès, jugement et appel. Délais et alternatives.$t$, $t$Guide · Contentieux et arbitrage$t$, $t$Aller en justice au Portugal : comment se déroule une action civile$t$, $t$Au Portugal, une action civile commence par la requête introductive (petição inicial), dans laquelle le demandeur expose les faits et ce qu’il demande. L’autre partie est assignée et dispose, en règle générale, de 30 jours pour se défendre. Suivent souvent une audience préalable, le procès avec témoins et le jugement, dont on peut faire appel dans les 30 jours. Avant de se lancer, il vaut la peine d’envisager des solutions plus rapides et moins chères : négociation, médiation, juges de paix ou injonction de payer.$t$, $t$## Avant la procédure
- Réunir les preuves : contrats, factures, messages, photos, témoins.
- Envoyer une mise en demeure avec un délai de réponse : elle règle souvent l’affaire.
- Vérifier les délais : certains droits se prescrivent ou expirent (voir [délais de prescription](/fr/guides/delais-de-prescription-au-portugal)).
- Envisager les alternatives : pour les dettes, l’[injonction de payer](/fr/guides/injonction-de-payer-au-portugal) ; jusqu’à 15 000 €, les [juges de paix et la médiation](/fr/guides/juges-de-paix-et-mediation-au-portugal).

## Les étapes
1. **Requête introductive :** le demandeur décrit les faits, joint les preuves et indique ce qu’il demande.
2. **Assignation :** l’autre partie est appelée à la procédure.
3. **Défense :** en règle générale, 30 jours pour répondre (voir [assigné en justice](/fr/guides/assigne-en-justice-au-portugal)).
4. **Audience préalable :** le juge tente une conciliation, délimite les points en litige et fixe le procès.
5. **Procès :** les parties et les témoins sont entendus et les preuves examinées.
6. **Jugement :** le juge statue.
7. **Appel :** en règle générale, 30 jours pour faire appel, lorsque le montant le permet.

## Après le jugement
Si la partie perdante ne s’exécute pas, le jugement permet l’exécution forcée et la saisie des biens. Voir [saisie](/fr/guides/saisie-au-portugal).

## Durée et coût
Une action contestée dure en général d’un à plusieurs années jusqu’au jugement définitif. Il y a des frais de justice et des honoraires. Voir [frais de justice](/fr/guides/frais-de-justice-au-portugal).

## Quand consulter une avocate
Avant d’envoyer le premier courrier ou dès réception d’une assignation. Voir [faut-il un avocat pour aller en justice ?](/fr/guides/avocat-contentieux-au-portugal) et le domaine [Contentieux et arbitrage](/fr/services/contentieux-et-arbitrage).$t$, $t$[{"q": "Combien de temps dure un procès au Portugal ?", "a": "Cela varie beaucoup selon la complexité, l’opposition de l’autre partie et le tribunal. Une action contestée dure en général d’un à plusieurs années, davantage en cas d’appel. C’est pourquoi un accord avant ou pendant la procédure est souvent la meilleure issue."}, {"q": "L’avocat est-il obligatoire ?", "a": "En règle générale, oui, lorsque la demande dépasse 5 000 €, et toujours en appel. En dessous, la loi ne l’exige pas, mais un avocat aide à préparer les preuves et à ne pas manquer les délais."}]$t$::jsonb),
  ($t$fui-citado-para-uma-acao$t$, 'fr', $t$assigne-en-justice-au-portugal$t$, $t$Assigné en justice$t$, $t$Assigné en justice au Portugal : délais et que faire$t$, $t$Que faire quand vous recevez une assignation d’un tribunal portugais : 30 jours pour se défendre, délais supplémentaires, défaut, exécution et opposition en 20 jours.$t$, $t$Guide · Contentieux et arbitrage$t$, $t$Assigné en justice : que faire$t$, $t$Recevoir une assignation (citação) signifie que quelqu’un a engagé une procédure contre vous au Portugal. Dans une action ordinaire, vous disposez en règle générale de 30 jours pour vous défendre, plus quelques jours dans certains cas, par exemple si l’acte a été remis à une autre personne ou si vous vivez à l’étranger. Sans réponse, les faits allégués peuvent être tenus pour avoués et l’affaire tranchée contre vous. Dans une procédure d’exécution, le délai pour faire opposition est de 20 jours.$t$, $t$## D’abord : identifier le type de procédure
- **Action au fond :** quelqu’un demande au tribunal de reconnaître un droit ou une dette. Délai habituel pour se défendre : 30 jours.
- **Exécution :** quelqu’un dispose déjà d’un titre, comme un jugement ou une injonction non contestée, et demande la saisie. Délai d’opposition : 20 jours.
- **Injonction de payer :** 15 jours pour payer ou faire opposition (voir [injonction de payer](/fr/guides/injonction-de-payer-au-portugal)).
- **Procédures urgentes ou spéciales :** elles peuvent avoir des délais plus courts.

## Comment se comptent les délais
- Les délais judiciaires courent de façon continue, mais sont suspendus pendant les vacances judiciaires, sauf dans les procédures urgentes.
- Si le délai expire un jour où le tribunal est fermé, il est reporté au jour ouvrable suivant.
- Un délai supplémentaire (dilação) peut s’appliquer, par exemple lorsque l’acte a été remis à une autre personne ou que la personne assignée vit hors de l’arrondissement ou à l’étranger.

## En l’absence de réponse
Dans une action au fond, l’absence de défense entraîne en règle générale que les faits allégués sont tenus pour avoués. La décision peut ensuite servir à saisir vos biens.

## Que faire maintenant
- Garder l’enveloppe et noter la date de réception de l’assignation.
- Rassembler les documents sur l’affaire.
- Consulter un avocat le plus tôt possible : la défense doit être préparée dans le délai, et dans de nombreuses affaires l’avocat est obligatoire.

## Voir aussi
[La procédure civile au Portugal](/fr/guides/procedure-civile-au-portugal) et [saisie](/fr/guides/saisie-au-portugal).$t$, $t$[{"q": "J’ai reçu une assignation pendant mon absence. Le délai a-t-il déjà commencé ?", "a": "Cela dépend de la façon dont l’assignation a été faite. Des règles particulières s’appliquent lorsque la lettre est reçue par une autre personne ou laissée avec un avis de passage. Montrez l’acte à un avocat pour confirmer la date exacte à partir de laquelle le délai court."}, {"q": "Puis-je demander plus de temps pour me défendre ?", "a": "Dans certains cas, oui, par exemple pour un motif justifié dans une affaire complexe, mais la prolongation n’est pas automatique. Le plus sûr est de préparer la défense dans le délai normal."}]$t$::jsonb),
  ($t$quanto-custa-um-processo$t$, 'fr', $t$frais-de-justice-au-portugal$t$, $t$Frais de justice$t$, $t$Frais de justice au Portugal : taxes, dépens et honoraires$t$, $t$Le coût d’un procès au Portugal : taxe de justice, dépens récupérables, honoraires d’avocat, qui paie à la fin et aide juridictionnelle.$t$, $t$Guide · Contentieux et arbitrage$t$, $t$Combien coûte un procès au Portugal ?$t$, $t$Un procès au Portugal comporte trois types de frais : la taxe de justice (taxa de justiça), payée par chaque partie et fonction de la valeur du litige ; d’autres frais, comme les expertises ; et les honoraires d’avocat. À la fin, la partie perdante paie les frais de justice et une partie des dépenses du gagnant, mais cela couvre rarement tout. Les personnes aux revenus modestes peuvent demander l’aide juridictionnelle à la Sécurité sociale.$t$, $t$## Taxe de justice
- Payée par chaque partie à son entrée dans la procédure, calculée en unités de compte selon la valeur du litige.
- Dans les affaires plus complexes, une taxe supplémentaire peut être due à la fin.

## Frais
Expertises, déplacements, traductions et autres dépenses de la procédure.

## Honoraires d’avocat
Ils dépendent de la complexité, du temps et du stade de la procédure. Après la première consultation, nous envoyons une proposition d’honoraires claire, avant de commencer.

## Qui paie à la fin
- La partie perdante est condamnée aux dépens.
- La partie gagnante peut réclamer à l’autre les dépens récupérables : la taxe de justice payée et une participation aux honoraires, dans des limites légales.
- Si chaque partie gagne en partie, les frais se partagent en proportion.

## Alternatives moins chères
- L’[injonction de payer](/fr/guides/injonction-de-payer-au-portugal) pour recouvrer des dettes.
- Les [juges de paix et la médiation](/fr/guides/juges-de-paix-et-mediation-au-portugal), jusqu’à 15 000 €.
- Un accord, avant ou pendant la procédure, qui fait gagner du temps et de l’argent aux deux parties.

## Aide juridictionnelle
Elle se demande à la Sécurité sociale, selon les revenus du foyer. Elle peut dispenser de la taxe de justice et inclure la désignation d’un avocat.$t$, $t$[{"q": "La partie gagnante récupère-t-elle les honoraires de son avocat ?", "a": "En partie. Les dépens récupérables comprennent une participation aux honoraires, plafonnée par la loi : elle couvre donc rarement tout ce qui a été payé."}, {"q": "Quel est le montant de la taxe de justice ?", "a": "Il dépend de la valeur du litige et du type de procédure, et se fixe en unités de compte selon un barème légal. Lors de la première consultation, nous indiquons le montant applicable à votre cas."}]$t$::jsonb),
  ($t$prazos-de-prescricao$t$, 'fr', $t$delais-de-prescription-au-portugal$t$, $t$Délais de prescription$t$, $t$Délais de prescription au Portugal : combien de temps pour agir$t$, $t$Les principaux délais de prescription au Portugal : 20 ans, 5 ans, 3 ans pour les dommages, prescriptions présomptives, factures de services et interruption.$t$, $t$Guide · Contentieux et arbitrage$t$, $t$Délais de prescription : combien de temps pour réclamer$t$, $t$La prescription (prescrição) est la perte du droit d’exiger une dette ou une indemnisation faute d’avoir agi dans le délai légal. Au Portugal, le délai général est de 20 ans, mais beaucoup sont bien plus courts : 5 ans pour les loyers et intérêts, 3 ans pour l’indemnisation d’un dommage, et seulement 6 mois pour les factures de services comme l’électricité ou les télécommunications. L’assignation ou la reconnaissance de la dette par le débiteur interrompent le délai.$t$, $t$## Principaux délais
- **20 ans :** délai général, par exemple pour la plupart des dettes contractuelles.
- **5 ans :** loyers, intérêts, charges de copropriété et autres paiements périodiques.
- **3 ans :** indemnisation d’un dommage hors contrat, comme un accident, à compter du moment où la victime a connu son droit.
- **6 mois ou 2 ans (prescriptions présomptives) :** certaines dettes de la vie courante, comme celles de commerçants envers des consommateurs, sont présumées payées au bout de ce délai.
- **6 mois :** services publics essentiels comme l’eau, l’électricité, le gaz et les télécommunications, à compter de la fourniture du service.
- **1 an :** créances salariales, à compter de la fin du contrat de travail.

## Interrompre la prescription
- L’assignation ou la notification judiciaire du débiteur.
- La reconnaissance de la dette par le débiteur, par exemple un paiement partiel ou une proposition de paiement écrite.
- Après l’interruption, le délai recommence depuis le début.

## Prescription et forclusion
La forclusion (caducidade) est différente : c’est le délai pour accomplir un acte ou agir en justice, et elle ne s’interrompt pas en règle générale. Par exemple, la contestation de délibérations ou la dénonciation de vices ont des délais de forclusion courts.

## La prescription doit être invoquée
Le tribunal ne l’applique pas d’office : le défendeur doit l’invoquer dans sa défense (voir [assigné en justice](/fr/guides/assigne-en-justice-au-portugal)).

## Quand consulter une avocate
Dès que vous réalisez que vous avez un droit à faire valoir ou qu’une vieille dette vous est réclamée : le délai est peut-être près d’expirer. Voir le domaine [Contentieux et arbitrage](/fr/services/contentieux-et-arbitrage).$t$, $t$[{"q": "Une vieille dette peut-elle encore être recouvrée ?", "a": "Oui, si elle n’est pas prescrite. Si le délai est passé, le débiteur peut invoquer la prescription et n’est plus obligé de payer. Mais il doit l’invoquer : s’il paie, il ne peut pas ensuite réclamer le remboursement."}, {"q": "Une lettre de relance interrompt-elle la prescription ?", "a": "Une simple lettre, en règle générale, non. Le délai est interrompu par l’assignation ou la notification judiciaire, ou par la reconnaissance de la dette par le débiteur."}]$t$::jsonb),
  ($t$julgados-de-paz-e-mediacao$t$, 'fr', $t$juges-de-paix-et-mediation-au-portugal$t$, $t$Juges de paix et médiation$t$, $t$Juges de paix et médiation au Portugal : régler un litige sans procès$t$, $t$Fonctionnement des juges de paix au Portugal (jusqu’à 15 000 €, taxe de 70 €), de la médiation et des centres d’arbitrage de la consommation.$t$, $t$Guide · Contentieux et arbitrage$t$, $t$Juges de paix et médiation : des alternatives au tribunal$t$, $t$Au Portugal, les juges de paix (julgados de paz) tranchent les litiges civils jusqu’à 15 000 €, rapidement et à faible coût : la taxe est de 70 €, payée par la partie perdante, ou de 25 € par partie en cas d’accord en médiation. Ils ne traitent ni de la famille, ni des successions, ni du travail. La médiation, au sein ou en dehors de ces juridictions, aide les parties à trouver un accord avec l’aide d’un médiateur. Pour les litiges de consommation, il existe des centres d’arbitrage gratuits ou peu coûteux.$t$, $t$## Juges de paix (julgados de paz)
- Litiges civils jusqu’à 15 000 €, comme les dettes, la copropriété, la location, la responsabilité civile et les droits sur des biens.
- Ils ne traitent ni de la famille, ni des successions, ni du travail, ni des infractions pénales.
- La procédure commence en général par une séance de médiation. Sans accord, l’affaire passe à l’audience, avec une décision rapide.
- L’avocat n’est pas obligatoire, mais il est possible et souvent utile.
- Ils n’existent que dans certaines communes : vérifiez s’il y en a un compétent pour votre affaire.

## Médiation
- Un médiateur impartial aide les parties à négocier.
- L’accord peut être homologué et acquiert alors la force d’un jugement.
- Elle fonctionne bien dans les litiges entre voisins, associés, proches ou partenaires d’affaires qui veulent préserver la relation.

## Arbitrage de la consommation
Les litiges entre consommateurs et entreprises, comme les achats, réparations ou services, peuvent être portés devant des centres d’arbitrage de la consommation, gratuits ou peu coûteux. Pour les entreprises adhérentes, la décision est contraignante.

## Arbitrage commercial
Pour les litiges entre entreprises, surtout importants ou internationaux, voir [arbitrage](/fr/guides/arbitrage-au-portugal).

## Quand le tribunal s’impose
Lorsque le montant dépasse 15 000 €, que l’affaire ne relève pas des juges de paix ou que l’autre partie refuse de négocier. Voir [la procédure civile au Portugal](/fr/guides/procedure-civile-au-portugal).$t$, $t$[{"q": "Combien coûte une procédure devant un juge de paix au Portugal ?", "a": "La taxe est de 70 €, payée par la partie perdante après la décision. En cas d’accord en médiation, chaque partie paie 25 €."}, {"q": "La décision d’un juge de paix a-t-elle la valeur d’un jugement ?", "a": "Oui. La décision et l’accord homologué ont la valeur d’un jugement et peuvent être exécutés s’ils ne sont pas respectés."}]$t$::jsonb),
  ($t$arbitragem$t$, 'fr', $t$arbitrage-au-portugal$t$, $t$Arbitrage$t$, $t$Arbitrage au Portugal : fonctionnement et intérêt face au tribunal$t$, $t$L’arbitrage volontaire au Portugal : clause compromissoire, choix des arbitres, rapidité, confidentialité, coûts, recours et annulation de la sentence.$t$, $t$Guide · Contentieux et arbitrage$t$, $t$L’arbitrage : régler un litige hors des tribunaux$t$, $t$Dans l’arbitrage, les parties conviennent de confier leur litige à un ou plusieurs arbitres de leur choix, au lieu d’un tribunal de l’État. La décision, la sentence arbitrale, a la même force qu’un jugement. L’arbitrage est en général plus rapide et confidentiel, et permet de choisir des arbitres spécialisés, mais il coûte aussi plus cher. Il n’est possible que si les parties l’ont convenu, en général par une clause du contrat.$t$, $t$## Comment on arrive à l’arbitrage
- **Clause compromissoire :** une clause du contrat qui prévoit que les litiges futurs iront en arbitrage.
- **Compromis d’arbitrage :** un accord conclu après la naissance du litige.
- L’arbitrage peut être institutionnel, dans un centre d’arbitrage doté de son propre règlement, ou ad hoc, organisé par les parties.

## Avantages
- Rapidité : les délais sont en général bien plus courts qu’au tribunal.
- Des arbitres choisis pour leur spécialisation.
- La confidentialité.
- Utile dans les contrats internationaux, entre parties de plusieurs pays.

## Inconvénients
- Le coût : honoraires des arbitres et du centre d’arbitrage.
- Un recours limité : en règle générale, l’appel n’est possible que si les parties l’ont prévu.
- La sentence peut être annulée par la cour d’appel, mais seulement pour des motifs limités, comme la violation de principes fondamentaux de la procédure.

## Quand c’est intéressant
- Contrats d’un montant élevé entre entreprises.
- Litiges techniques, comme la construction, la technologie ou les pactes d’associés.
- Relations internationales, où aucune partie ne veut aller devant les tribunaux de l’autre pays.

## Rédiger la clause
Une clause d’arbitrage mal rédigée peut créer des discussions avant même le début du litige : combien d’arbitres, quel centre, quelle langue, quelle loi. Voir [contrats commerciaux](/fr/guides/contrats-commerciaux-au-portugal).

## Alternatives
Pour des montants plus faibles, voir [juges de paix et médiation](/fr/guides/juges-de-paix-et-mediation-au-portugal).$t$, $t$[{"q": "La sentence arbitrale est-elle obligatoire ?", "a": "Oui. Elle a la même force qu’un jugement et peut être exécutée devant les tribunaux si elle n’est pas respectée."}, {"q": "Puis-je refuser l’arbitrage si j’ai signé un contrat avec cette clause ?", "a": "En règle générale, non : la clause lie les parties. Si l’autre partie saisit le tribunal, vous pouvez demander le renvoi à l’arbitrage. La clause ne peut être écartée que si elle est invalide ou si les deux parties en conviennent."}]$t$::jsonb),
  ($t$penhora-o-que-pode-ser-penhorado$t$, 'fr', $t$saisie-au-portugal$t$, $t$Saisie$t$, $t$Saisie au Portugal : ce qui peut être saisi et comment réagir$t$, $t$La saisie (penhora) au Portugal : exécution, agent d’exécution, limites sur le salaire et le compte bancaire, logement familial et opposition en 20 jours.$t$, $t$Guide · Contentieux et arbitrage$t$, $t$La saisie : ce qui peut être saisi et comment réagir$t$, $t$Lorsqu’un créancier dispose au Portugal d’un jugement ou d’un autre titre exécutoire et que le débiteur ne paie pas, il peut engager l’exécution et demander la saisie (penhora) de ses biens. La saisie est faite par un agent d’exécution et peut porter sur les comptes bancaires, les salaires, les immeubles et les véhicules, dans certaines limites : en règle générale, deux tiers du salaire sont insaisissables, et un montant égal au salaire minimum est protégé sur un compte. Le débiteur dispose de 20 jours pour s’opposer à l’exécution.$t$, $t$## Comment elle commence
- Le créancier dépose la requête en exécution avec le titre : un jugement, une injonction non contestée, un document signé par le débiteur reconnaissant la dette, entre autres.
- Un agent d’exécution recherche les biens et les saisit.
- Le débiteur est assigné et peut payer, convenir d’un échéancier ou faire opposition.

## Limites à la saisie
- **Salaire et pensions :** en règle générale, deux tiers du montant net sont insaisissables, avec un plafond et un plancher liés au salaire minimum national.
- **Compte bancaire :** un montant égal au salaire minimum national est protégé.
- **Biens essentiels :** les objets indispensables à la vie du foyer et les instruments de travail sont protégés.
- **Logement familial :** il bénéficie d’une certaine protection. En règle générale, il n’est saisi que si les autres biens ne suffisent pas à payer la dette dans un délai raisonnable, et pour les dettes fiscales la vente de la résidence principale est en principe exclue.

## Comment réagir
- **Opposition à l’exécution :** 20 jours à compter de l’assignation, par exemple si la dette n’existe pas, a été payée ou est prescrite (voir [délais de prescription](/fr/guides/delais-de-prescription-au-portugal)).
- **Opposition à la saisie :** lorsque des biens insaisissables ou en excès ont été saisis.
- **Accord de paiement :** le créancier et le débiteur peuvent convenir d’un paiement échelonné.

## Pour les créanciers
Un jugement ou une injonction non contestée permettent de passer à la saisie. Voir [recouvrement de créances](/fr/guides/recouvrement-de-creances-au-portugal).

## Quand consulter une avocate
Dès réception de l’assignation ou de la notification de la saisie : le délai de 20 jours est court. Voir le domaine [Contentieux et arbitrage](/fr/services/contentieux-et-arbitrage).$t$, $t$[{"q": "Peut-on saisir tout mon salaire ?", "a": "Non. En règle générale, deux tiers du salaire net sont insaisissables, dans des limites liées au salaire minimum national. Si le salaire est le seul revenu, un montant égal au salaire minimum est toujours protégé."}, {"q": "Peut-on saisir ma maison ?", "a": "Oui, mais le logement familial bénéficie d’une certaine protection : en règle générale, il n’est saisi que si les autres biens ne suffisent pas. Pour les dettes fiscales, la vente de la résidence principale est en principe exclue."}]$t$::jsonb),
  ($t$advogado-de-contencioso$t$, 'fr', $t$avocat-contentieux-au-portugal$t$, $t$Faut-il un avocat pour aller en justice ?$t$, $t$Faut-il un avocat pour aller en justice au Portugal ?$t$, $t$Quand l’avocat est obligatoire dans une procédure civile au Portugal : demandes de plus de 5 000 €, appels et exécutions. Quand il est utile, alternatives et honoraires.$t$, $t$Guide · Contentieux et arbitrage$t$, $t$Ai-je besoin d’un avocat pour aller en justice ?$t$, $t$Dans une procédure civile portugaise, l’avocat est en règle générale obligatoire lorsque la demande dépasse 5 000 €, et toujours en appel. En dessous de ce montant, et devant les juges de paix, on peut agir sans avocat. Mais même lorsqu’il n’est pas obligatoire, l’avocat fait souvent la différence : délais courts, preuves bien préparées et choix de la bonne voie, qui est parfois un accord plutôt qu’un procès.$t$, $t$## Quand il est obligatoire
- Demandes d’un montant supérieur à 5 000 €.
- Appels, quel que soit le montant.
- Exécutions au-delà de certains montants et en cas d’opposition.

## Ce que fait un avocat dans un litige
- Il évalue si l’affaire est fondée et ce qu’elle peut coûter, avant de commencer.
- Il envoie le premier courrier et négocie un accord.
- Il choisit la voie la plus adaptée : [injonction de payer](/fr/guides/injonction-de-payer-au-portugal), [juge de paix ou médiation](/fr/guides/juges-de-paix-et-mediation-au-portugal), [arbitrage](/fr/guides/arbitrage-au-portugal) ou [action en justice](/fr/guides/procedure-civile-au-portugal).
- Il prépare la requête ou la défense et les preuves.
- Il vous représente au procès et en appel.
- Il suit l’exécution et la saisie (voir [saisie](/fr/guides/saisie-au-portugal)).

## Aide juridictionnelle
Les personnes aux revenus modestes peuvent demander à la Sécurité sociale la désignation d’un avocat et la dispense des frais. Voir [frais de justice](/fr/guides/frais-de-justice-au-portugal).

## Honoraires
Ils dépendent de la complexité, du montant et du stade de la procédure. Après la première consultation, nous envoyons une proposition d’honoraires claire, avant de commencer.

## Quand nous contacter
Avant d’envoyer le premier courrier ou dès réception d’une assignation (voir [assigné en justice](/fr/guides/assigne-en-justice-au-portugal)). Nous recevons en portugais, en anglais et en français, au cabinet à Albufeira ou par visioconférence. Voir le domaine [Contentieux et arbitrage](/fr/services/contentieux-et-arbitrage).$t$, $t$[{"q": "Puis-je me défendre seul dans une affaire de faible montant ?", "a": "Pour les demandes jusqu’à 5 000 € et devant les juges de paix, la loi le permet. Même ainsi, les délais et les règles de preuve sont exigeants, et une erreur peut faire perdre l’affaire."}, {"q": "Recevez-vous des particuliers et des entreprises hors de l’Algarve ?", "a": "Oui. Nous suivons des affaires dans tout le Portugal et pour des clients à l’étranger, avec des consultations par visioconférence et une procuration."}]$t$::jsonb)
) as t (pt_slug, lang, slug, nav_label, title, meta_description, eyebrow, h1, intro, body, faq)
join public.site_pages pt on pt.slug = t.pt_slug and pt.lang = 'pt' and pt.translation_of is null
where not exists (select 1 from public.site_pages x where x.translation_of = pt.id and x.lang = t.lang)
  and not exists (select 1 from public.site_pages x where x.lang = t.lang and x.slug = t.slug);
