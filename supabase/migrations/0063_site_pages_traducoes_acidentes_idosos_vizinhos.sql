-- Traduções EN e FR (rascunho) dos 17 guias de 0062: acidentes e seguros, idosos e casamento, vizinhos e licenças.
-- Cada tradução fica ligada à página portuguesa (translation_of) e herda o tipo, o tema e subtema, a cidade e a ordem.
-- Revistas e publicadas pela sócia em Backoffice → Páginas do site. Não altera traduções que já existam.
insert into public.site_pages (slug, kind, topic, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, status, sort, lang, translation_of)
select t.slug, pt.kind, pt.topic, pt.city, t.nav_label, t.title, t.meta_description, t.eyebrow, t.h1, t.intro, t.body, t.faq, 'rascunho', pt.sort, t.lang, pt.id
from (values
  ($t$acidente-de-viacao-o-que-fazer$t$, 'en', $t$car-accident-in-portugal-what-to-do$t$, $t$Car accident: what to do$t$, $t$Car Accident in Portugal: What to Do at the Scene and Afterwards$t$, $t$Steps after a car accident in Portugal: safety, the friendly accident report, police, reporting to your insurer within 8 days, evidence and compensation.$t$, $t$Guide · Accidents and Insurance$t$, $t$Car accident in Portugal: what to do at the scene and in the days after$t$, $t$After an accident in Portugal, safety comes first: secure the scene and, if anyone is hurt, call 112. If no one is injured and the drivers agree, fill in the friendly accident report (declaração amigável); if they do not agree, call the police. The accident must be reported to the insurer, as a rule within 8 days. What you do in the first hours weighs heavily on the compensation you receive.$t$, $t$## At the scene
- Turn on the hazard lights, put on the vest and place the warning triangle.
- If anyone is injured, call 112 and do not move the injured unless they are in danger.
- Photograph the position of the cars, the damage, number plates, the road and signs.
- Note names, contact details and witnesses.

## Friendly report or police
- **If you agree:** fill in the friendly accident report together and both sign it. Each driver keeps a copy.
- **If you disagree, someone is hurt or alcohol is suspected:** call the PSP or GNR, who will draw up a report. Do not sign a report you do not agree with.

## In the following days
- Report the accident to your insurer, as a rule within 8 days.
- See a doctor, even for minor injuries, and keep all reports and receipts.
- Keep receipts for taxis, transport, car hire and other expenses.
- If the other driver is at fault, their insurer must contact you, inspect the car and reply within deadlines set by law.

## Special situations
- Uninsured or hit-and-run driver: see [the Motor Guarantee Fund](/en/guides/uninsured-or-hit-and-run-driver-portugal).
- Rental car or foreign number plate: see [accident in a rental or foreign car](/en/guides/accident-in-rental-or-foreign-car-portugal).
- Car beyond repair: see [car written off](/en/guides/car-written-off-portugal).
- Accident on the way to work: it may also be a [workplace accident](/en/guides/workplace-accident-portugal).

## Compensation
See [car accident compensation](/en/guides/car-accident-compensation-portugal) and, if the insurer refuses, [insurer refuses to pay](/en/guides/insurer-refuses-to-pay-portugal).$t$, $t$[{"q": "Do I have to call the police after an accident with no injuries?", "a": "It is not mandatory if the drivers agree and fill in the friendly report. But call the police if you disagree, if the other driver has no documents or if you suspect alcohol."}, {"q": "How long do I have to report the accident to my insurer?", "a": "As a rule, 8 days. Reporting late can cause problems with your own insurer, so do it as soon as possible."}]$t$::jsonb),
  ($t$indemnizacao-acidente-de-viacao$t$, 'en', $t$car-accident-compensation-portugal$t$, $t$Car accident compensation$t$, $t$Car Accident Compensation in Portugal: What You Can Claim$t$, $t$What you can claim after a car accident in Portugal: damage to the car, expenses, injuries, lost income, non-financial damage and the 3-year deadline.$t$, $t$Guide · Accidents and Insurance$t$, $t$Car accident compensation: what you can claim$t$, $t$Anyone injured in an accident caused by another driver in Portugal is entitled to compensation for all their losses: repairs to the car, expenses, treatment, lost income and the suffering caused. The at-fault driver’s insurer pays. The insurer’s offer does not always cover everything and can be negotiated or challenged. The deadline to claim in court is, as a rule, 3 years.$t$, $t$## Material damage
- Repair of the vehicle or, if it is [written off](/en/guides/car-written-off-portugal), its value.
- Loss of use: a replacement car or compensation for the days without one.
- Damaged items, such as phones, child seats or luggage.

## Personal injury
- Medical expenses, medicines, physiotherapy and transport.
- Income lost while off work and, if there is permanent incapacity, loss of earning capacity.
- Biological damage: harm to physical integrity, even without lost income.
- Non-financial damage: pain, suffering, scarring and loss of quality of life.

## The insurer’s offer
- Insurers use legal tables to calculate offers, but courts are not bound by them.
- Before accepting, check that the offer covers all losses and that the medical assessment is final.
- Signing a full and final settlement usually prevents later claims.

## Deadlines
- As a rule, 3 years from when you learned of your right.
- If the accident was also a crime, the period may be longer (see [limitation periods](/en/guides/limitation-periods-portugal)).

## If there is no agreement
You can complain to the insurer, use mediation or arbitration, or go to court. See [insurer refuses to pay](/en/guides/insurer-refuses-to-pay-portugal).$t$, $t$[{"q": "The insurer has offered me compensation. Should I accept?", "a": "Only after checking that it covers all your losses, including injuries still being treated. Once a full settlement is signed, it is very hard to ask for more."}, {"q": "Am I entitled to a replacement car?", "a": "If your car is off the road because of another driver’s fault, you are entitled to compensation for loss of use, usually a replacement vehicle during the repair."}]$t$::jsonb),
  ($t$seguradora-nao-paga$t$, 'en', $t$insurer-refuses-to-pay-portugal$t$, $t$Insurer refuses to pay$t$, $t$Insurer Refuses or Delays a Claim in Portugal: What You Can Do$t$, $t$What to do when an insurer in Portugal refuses or delays payment: written complaint, customer ombudsman, the ASF regulator, insurance arbitration and court.$t$, $t$Guide · Accidents and Insurance$t$, $t$Insurer refuses to pay: what you can do$t$, $t$When a Portuguese insurer refuses responsibility, offers too little or simply does not reply, there are several steps before court: a reasoned written complaint, the insurer’s customer ombudsman, the insurance regulator (ASF) and insurance arbitration centres. If none of these works, a court claim remains available, within the limitation periods.$t$, $t$## 1. Ask for the decision in writing
Ask the insurer for its reasoned position in writing and the inspection report. In motor insurance, the law sets deadlines for the insurer to contact you, inspect and reply, and provides for increased interest when they are missed.

## 2. Complain
- A written complaint to the insurer, with the facts, documents and what you ask for.
- The Complaints Book (Livro de Reclamações), also available online.
- The insurer’s customer ombudsman.

## 3. The ASF
The Insurance and Pension Funds Supervisory Authority (ASF) receives complaints against insurers. It does not award compensation, but it can lead the insurer to review its position.

## 4. Mediation and arbitration
There are mediation and arbitration centres specialising in insurance, faster and cheaper than court. See also [small claims courts and mediation](/en/guides/small-claims-courts-and-mediation-portugal).

## 5. Court
If there is no solution, a court claim can seek full compensation with interest. See [how a court case works](/en/guides/civil-court-proceedings-portugal) and do not miss the [limitation period](/en/guides/limitation-periods-portugal).

## Home and other insurance
The same steps apply to home, health or life insurance. Read the policy: exclusions and reporting deadlines are often the reason for refusal.

## When to speak to a lawyer
When the refusal or the amount offered has no clear basis, or when there are injuries. See the [Litigation and Arbitration](/en/services/litigation-and-arbitration) practice area.$t$, $t$[{"q": "Can the insurer refuse to pay because I reported late?", "a": "It can raise the delay, especially if it was prejudiced by it. But the refusal must be reasoned and can be challenged, particularly when the delay changed nothing in assessing the claim."}, {"q": "Does complaining to the ASF force the insurer to pay?", "a": "Not directly. The ASF supervises insurers and reviews the complaint, but does not set compensation. For that you need an agreement, arbitration or court."}]$t$::jsonb),
  ($t$perda-total-do-carro$t$, 'en', $t$car-written-off-portugal$t$, $t$Car written off$t$, $t$Car Written Off in Portugal: When It Happens and What You Get$t$, $t$When a car is written off after an accident in Portugal: the 100% and 120% market value rule, salvage value, how compensation is calculated and how to challenge it.$t$, $t$Guide · Accidents and Insurance$t$, $t$Car written off: when it happens and what you receive$t$, $t$After an accident in Portugal, the insurer may declare the car a total loss (perda total) instead of paying for repairs. This happens when the repair cost plus the salvage value exceeds the car’s market value before the accident: 100% of that value, or 120% if the car is less than two years old. In that case you receive the market value and can keep the salvage, minus its value. The market value offered can, and should, be checked.$t$, $t$## When a car is written off
- Repair plus salvage above 100% of market value, for cars two or more years old.
- Above 120%, for cars less than two years old.
- Also when the car has disappeared or repair is not technically possible.

## What you receive
- The market value: what it would cost to buy an equivalent car just before the accident.
- If you keep the salvage (the damaged car), the insurer deducts its value.
- You may also be entitled to compensation for loss of use until you are paid.

## How to challenge the value
- Gather adverts for identical cars, with the same age, mileage and equipment.
- Attach maintenance invoices, extras and new tyres.
- Reply to the insurer in writing with this evidence.

## Car finance
If the car is still being paid for, part of the compensation may have to go to the finance company. Check the contract before accepting.

## See also
[Car accident compensation](/en/guides/car-accident-compensation-portugal) and [insurer refuses to pay](/en/guides/insurer-refuses-to-pay-portugal).$t$, $t$[{"q": "Can I insist on repair instead of a write-off?", "a": "If repair exceeds the legal limits, the insurer can choose the write-off. You can negotiate, for example keeping the salvage and paying for the repair yourself."}, {"q": "Is the market value offered by the insurer final?", "a": "No. You can challenge it with adverts for equivalent cars and documents on your car’s condition before the accident."}]$t$::jsonb),
  ($t$acidente-sem-seguro-fundo-de-garantia$t$, 'en', $t$uninsured-or-hit-and-run-driver-portugal$t$, $t$Uninsured or hit-and-run driver$t$, $t$Uninsured or Hit-and-Run Driver in Portugal: Motor Guarantee Fund$t$, $t$What to do when the at-fault driver has no insurance or was not identified in Portugal: the Motor Guarantee Fund, what it covers and how to claim.$t$, $t$Guide · Accidents and Insurance$t$, $t$Uninsured or hit-and-run driver: the Motor Guarantee Fund$t$, $t$When the driver responsible for an accident in Portugal has no insurance, or is not identified, the injured party can claim from the Motor Guarantee Fund (Fundo de Garantia Automóvel, FGA), managed by the insurance regulator. The Fund pays for personal injury in these cases. Material damage has stricter rules: as a rule, it is only paid when the responsible driver is known and uninsured, or when there is also serious personal injury.$t$, $t$## What the Fund covers
- **Personal injury:** when the responsible driver is unknown or has no valid insurance.
- **Material damage, known uninsured driver:** covered.
- **Material damage, unknown driver:** as a rule, only if there is also significant personal injury.
- Always up to the limits of compulsory insurance.

## What it does not cover
- Damage to the driver who was driving without insurance.
- Material damage when the responsible driver fled and there were no serious injuries, except in specific situations.

## How to claim
- Call the police to the scene for an accident report: essential, especially if the other driver flees.
- Claim from the Fund, online or with the official forms, attaching the report, photos and medical documents.
- The Fund assesses and replies, then seeks reimbursement from the responsible driver.

## Deadlines
The deadlines are short and differ between material damage and personal injury. Claim as soon as possible (see [limitation periods](/en/guides/limitation-periods-portugal)).

## See also
[Car accident: what to do](/en/guides/car-accident-in-portugal-what-to-do) and, if the Fund refuses, [insurer refuses to pay](/en/guides/insurer-refuses-to-pay-portugal).$t$, $t$[{"q": "The driver who hit me fled. Who pays for the damage to my car?", "a": "If there were no serious injuries, the Motor Guarantee Fund usually does not pay for material damage. Your own comprehensive cover, if you have it, may pay. Always call the police to the scene."}, {"q": "Does the Fund pay if the other driver had no insurance?", "a": "Yes. It pays for personal injury and, if the responsible driver is identified, also material damage, within the limits of compulsory insurance."}]$t$::jsonb),
  ($t$acidente-com-carro-alugado-ou-estrangeiro$t$, 'en', $t$accident-in-rental-or-foreign-car-portugal$t$, $t$Accident in a rental or foreign car$t$, $t$Accident in a Rental or Foreign Car in the Algarve: What to Do$t$, $t$What to do after an accident in Portugal in a rental car or a foreign-registered car: insurance, excess, Green Card and compensation for tourists.$t$, $t$Guide · Accidents and Insurance$t$, $t$Accident in a rental car or a foreign-registered car$t$, $t$In the Algarve, many accidents involve rental cars or foreign-registered cars. Rental cars always have compulsory insurance, but damage to the car itself depends on the cover taken out and the excess. When the at-fault car is foreign, the claim is handled in Portugal through the foreign insurer’s representative. A tourist who is injured can, as a rule, also claim from their own country.$t$, $t$## Rental car
- Third-party liability insurance is always included: it covers damage you cause to others.
- Damage to the rental car depends on the cover taken out (for example, excess reduction) and the excess or deposit.
- Fill in the friendly accident report and tell the rental company immediately, following the contract’s instructions.
- Keep photos of the car at pick-up and return.

## Foreign-registered car
- Cars from the European Union and Green Card countries are covered in Portugal.
- The claim is handled by the foreign insurer’s representative in Portugal or through the Portuguese Green Card Bureau.
- Note the other driver’s number plate, insurer and policy number.

## Tourists injured in Portugal
- You can claim against the at-fault driver’s insurer in Portugal.
- Residents of other EU countries can, as a rule, also claim through that insurer’s representative in their own country.
- The case can be followed from abroad, with a lawyer and a power of attorney.

## Alcohol and offences
Tourists are subject to the same traffic rules. See [drink-driving](/en/guides/drink-driving-portugal).

## See also
[Car accident: what to do](/en/guides/car-accident-in-portugal-what-to-do) and [car accident compensation](/en/guides/car-accident-compensation-portugal). We advise in Portuguese, English and French.$t$, $t$[{"q": "I had an accident in a rental car. Do I have to pay the excess?", "a": "If you were at fault or the other driver was not identified, the rental company may charge the excess, unless you took out excess reduction. If the other driver was at fault, their insurer should pay for the damage."}, {"q": "I am a tourist and was injured in an accident in the Algarve. Can I handle it from my own country?", "a": "As a rule, yes. You can claim through the insurer’s representative in your country, or follow the case in Portugal from abroad with a lawyer and a power of attorney."}]$t$::jsonb),
  ($t$maior-acompanhado$t$, 'en', $t$adult-guardianship-portugal$t$, $t$Adult guardianship$t$, $t$Adult Guardianship in Portugal: When a Relative Cannot Decide$t$, $t$Portugal’s adult support regime (maior acompanhado), which replaced incapacity orders: who can apply, how the court decides, the supporter’s role and reviews.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Adult guardianship: when a relative can no longer decide alone$t$, $t$When an adult in Portugal can no longer manage their affairs because of illness, disability or old age, the court can order support (acompanhamento). This regime replaced the former incapacity orders in 2019. The court appoints a supporter (acompanhante) and decides, case by case, what they can do: only assist, manage the assets or represent the person in certain acts. The person keeps every right the court does not restrict.$t$, $t$## When it makes sense
- Dementia, mental illness or disability preventing the person from managing money, signing contracts or making decisions.
- Situations of risk: debts, financial abuse, scams or neglect.

## Who can apply
- The person themselves.
- Their spouse, de facto partner or a relative who is an heir, usually with the person’s authorisation unless they cannot give it.
- The Public Prosecutor.

## How the court decides
- The judge hears the person personally, orders a medical report if needed and hears the family.
- The judge chooses the supporter, giving preference to whoever the person has indicated.
- Measures are tailored: for example, prior authorisation to sell property, full or partial management of assets, or representation in certain acts.
- The measures are reviewed regularly, at least every five years.

## The supporter
- Must act in the person’s interest and respect their wishes whenever possible.
- Accounts to the court when managing assets.
- Major acts, such as selling the home, may need the court’s authorisation.

## Planning ahead
Anyone who wants to choose now who will handle their affairs can make a mandate for that purpose and a living will. See [power of attorney](/en/guides/power-of-attorney-portugal) and [living will](/en/guides/living-will-portugal).

## When to speak to a lawyer
When a relative starts to have difficulties and there are assets, accounts or urgent decisions. See the [Family and Inheritance Law](/en/services/family-and-inheritance-law) practice area.$t$, $t$[{"q": "Does support take away all the person’s rights?", "a": "No. The court restricts only what is necessary. In everything else, the person keeps their rights, usually including personal rights such as marrying or making a will, unless the court decides otherwise."}, {"q": "Can children apply for support for a parent with dementia?", "a": "Yes, as relatives who are heirs. If the parent cannot authorise the application, the court can dispense with that authorisation. The Public Prosecutor can also apply."}]$t$::jsonb),
  ($t$procuracao-e-mandato$t$, 'en', $t$power-of-attorney-portugal$t$, $t$Power of attorney$t$, $t$Power of Attorney in Portugal: Types, Form and Future Mandates$t$, $t$How to make a power of attorney for Portugal: general or specific, the form needed to sell property, powers signed abroad, revocation and mandates for future incapacity.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Power of attorney: how to make one and when to use it$t$, $t$A power of attorney (procuração) lets another person act on your behalf in Portugal: sign a deed, deal with an inheritance, operate accounts or represent you before the Tax Office. It can be general or for specific acts, and must take the form required for the act. To sell property, for example, it must be made with the involvement of a notary, lawyer or solicitor. Since 2018, the law also provides for a mandate designed for when a person may lose capacity.$t$, $t$## Types
- **General:** powers of ordinary management.
- **Specific:** powers for specific acts, such as selling a particular house or accepting an inheritance.
- The more specific the powers, the fewer questions from banks, notaries and registries.

## Form
- The power of attorney must take the form required for the act. For property, it is made by authenticated document or with a certified signature, depending on the act.
- **Signed abroad:** before a notary or consulate, apostilled and translated where needed. This is how foreigners with property in the Algarve usually handle matters from a distance.

## Revocation and end
- It can be revoked at any time, unless it was also given in the attorney’s interest.
- It ends on the death of the person who granted it.
- Notify the revocation to the attorney and to the bodies where the power was used.

## Mandate for the future
The law allows a mandate so that someone handles your affairs if you lose capacity. The court takes it into account if [adult guardianship](/en/guides/adult-guardianship-portugal) becomes necessary.

## Points of care
- Choose someone you fully trust: a power of attorney gives real power over your assets.
- Avoid very broad powers with no time or value limits.
- For health decisions, see [living will](/en/guides/living-will-portugal).

## When to speak to a lawyer
Before granting powers to sell property, deal with inheritances or operate accounts. See the [Family and Inheritance Law](/en/services/family-and-inheritance-law) practice area.$t$, $t$[{"q": "Can I sell my house in Portugal without being there?", "a": "Yes, through a power of attorney with specific powers and the required form, made in Portugal or abroad before a notary or consulate, apostilled and translated where needed."}, {"q": "Does a power of attorney remain valid if the person develops dementia?", "a": "It may be called into question. For that situation, the law provides a specific mandate and the adult guardianship regime, in which the court decides who acts and within what limits."}]$t$::jsonb),
  ($t$testamento-vital$t$, 'en', $t$living-will-portugal$t$, $t$Living will$t$, $t$Living Will in Portugal: How to Make Advance Healthcare Directives$t$, $t$What a living will is in Portugal: advance healthcare directives, a healthcare attorney, how to make one, registration with RENTEV and 5-year validity.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Living will: deciding today about your healthcare tomorrow$t$, $t$A living will (testamento vital), or advance healthcare directive, is a document in which a person states the care they do or do not want if one day they cannot express their wishes. They can also appoint a healthcare attorney. It is made in writing, before a notary or at a desk of the National Living Will Register (RENTEV), and is valid for five years, renewable. It has nothing to do with inheritance.$t$, $t$## What it can include
- Refusing treatments that only artificially prolong life in irreversible situations.
- Accepting or refusing certain treatments or life support.
- Receiving appropriate palliative care.
- Taking part or not in clinical trials.
- Appointing a healthcare attorney to decide on your behalf.

## How it is made
- A written, signed document, before a notary or a RENTEV official.
- You can use the official form.
- Registering it with RENTEV lets doctors consult it when needed.
- It is valid for five years and can be renewed, changed or revoked at any time.

## Living will and will
They are different documents: a will decides what happens to your assets after death (see [making a will](/en/guides/making-a-will-in-portugal)).

## Complete planning
Many people make, at the same time, a living will, a [power of attorney or mandate](/en/guides/power-of-attorney-portugal) for financial matters and a will. That way the family knows what to do if the person can no longer decide.

## When to speak to a lawyer
To plan healthcare, asset management and inheritance together. See the [Family and Inheritance Law](/en/services/family-and-inheritance-law) practice area.$t$, $t$[{"q": "Does a living will expire?", "a": "Yes. It is valid for five years from signature and can be renewed. It can also be changed or revoked at any time."}, {"q": "Can a foreigner living in Portugal make a living will?", "a": "Yes. Anyone living in Portugal can make advance healthcare directives and register them with RENTEV, so that Portuguese doctors can consult them."}]$t$::jsonb),
  ($t$convencao-antenupcial$t$, 'en', $t$prenuptial-agreement-portugal$t$, $t$Prenuptial agreement$t$, $t$Prenuptial Agreement in Portugal: Choosing a Property Regime$t$, $t$How to make a prenuptial agreement in Portugal: property regimes, where it is made, waiving inheritance between spouses, international couples and the default regime.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Prenuptial agreement: choosing the property regime before marrying$t$, $t$A prenuptial agreement (convenção antenupcial) is the agreement, made before marriage, in which the couple choose their property regime. Without one, community of acquired property applies. It is made by deed before a notary or by a record at the registry office during the marriage process, and as a rule cannot be changed afterwards. Since 2018, couples who choose separation of property can also waive being each other’s heir.$t$, $t$## Property regimes
- **Community of acquired property:** the default regime. Assets acquired during the marriage are joint, except inheritances and gifts.
- **General community:** almost all assets are joint, including those from before the marriage.
- **Separation of property:** each keeps their own. It is mandatory for anyone marrying at 60 or over.
- Rules can be adapted within these regimes.

## Waiving inheritance
Under separation of property, the couple can mutually waive their status as forced heirs of each other. Useful, for example, in second marriages with children from earlier relationships (see [forced heirship](/en/guides/forced-heirship-portugal)).

## Where and when
- By deed before a notary or by declaration at the registry office, before the marriage.
- It is registered, to be effective against third parties.
- After the marriage, the regime cannot, as a rule, be changed.

## International couples
Couples can choose the law that governs their property, for example the law of one partner’s country. That choice matters a great deal in a future divorce or inheritance (see [divorce for foreigners](/en/guides/divorce-for-foreigners-in-portugal)).

## On divorce
The property regime decides what is divided. See [dividing property in a divorce](/en/guides/dividing-property-in-divorce-portugal).

## When to speak to a lawyer
Before setting the wedding date, especially when there are companies, property, children from other relationships or one partner is foreign. See [getting married in Portugal](/en/guides/getting-married-in-portugal) and the [Family and Inheritance Law](/en/services/family-and-inheritance-law) practice area.$t$, $t$[{"q": "Can I change the property regime after marrying?", "a": "As a rule, no. The regime chosen before marriage stays, so the decision should be made in good time and with advice."}, {"q": "Does separation of property protect against the spouse’s inheritance rights?", "a": "Not on its own: the spouse remains an heir. For that, a mutual waiver of heir status is needed in the prenuptial agreement."}]$t$::jsonb),
  ($t$casar-em-portugal$t$, 'en', $t$getting-married-in-portugal$t$, $t$Getting married in Portugal$t$, $t$Getting Married in Portugal: Process, Documents and Foreign Couples$t$, $t$How to get married in Portugal: the registry office process, documents, certificate of no impediment for foreigners, civil or religious wedding and property.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Getting married in Portugal: what you need$t$, $t$To marry in Portugal, the couple open the preliminary marriage process at a civil registry office, which checks there are no impediments. Foreign nationals usually need a certificate of no impediment (certificate of capacity to marry) issued by their country, legalised and translated. The wedding can be civil, Catholic or a civil wedding in religious form. In the Algarve, many weddings involve foreign couples, and documents should be prepared months in advance.$t$, $t$## The preliminary process
- A declaration of marriage at a registry office, by the couple or through an attorney.
- Identity documents and, for foreigners, a birth certificate and certificate of no impediment.
- The registry checks for impediments and authorises the marriage, which must take place within a limited period.

## Foreign couples
- The certificate of no impediment is issued by each partner’s home country. Some countries do not issue it, and there are alternatives.
- Foreign documents usually need an apostille and a certified translation.
- A marriage celebrated in Portugal may then need to be registered in the home country, if its law requires it.

## Types of wedding
- **Civil:** at the registry office or another authorised place, with a registrar.
- **Catholic:** with civil effects once registered.
- **Civil in religious form:** celebrated by a minister of another recognised religion.

## Property regime
Without a prenuptial agreement, community of acquired property applies; at 60 or over, separation of property. See [prenuptial agreement](/en/guides/prenuptial-agreement-portugal).

## De facto union
Living together in a de facto union gives some rights, but fewer than marriage, especially on inheritance. See [de facto partners and inheritance](/en/guides/de-facto-partner-inheritance-rights-portugal).

## When to speak to a lawyer
When one partner is foreign, there are assets to protect or a previous marriage in another country. We advise in Portuguese, English and French. See the [Family and Inheritance Law](/en/services/family-and-inheritance-law) practice area.$t$, $t$[{"q": "Can two foreigners marry in Portugal?", "a": "Yes. They must open the process at a registry office, with each partner’s certificate of no impediment or equivalent document, legalised and translated. The marriage may then need recognition in each partner’s country."}, {"q": "How far in advance should we start?", "a": "For foreign couples, it is best to start several months before, because of documents from the home country. The registry process itself is quick once the documents are complete."}]$t$::jsonb),
  ($t$problemas-com-vizinhos$t$, 'en', $t$neighbour-disputes-portugal$t$, $t$Neighbour disputes$t$, $t$Neighbour Disputes in Portugal: Noise, Trees, Leaks and Boundaries$t$, $t$How to resolve neighbour disputes in Portugal: noise, trees and roots, water leaks, rainwater, walls and access. From a conversation to mediation and court.$t$, $t$Guide · Real Estate Law$t$, $t$Neighbour disputes: what Portuguese law says$t$, $t$Most disputes between neighbours are settled with a conversation or a letter. When that is not enough, Portuguese law gives specific answers: noise at night can lead to police intervention, branches and roots encroaching on your land can be cut, and leaks from another property give a right to repairs and compensation. Small claims courts, where they exist, resolve many of these cases quickly and cheaply.$t$, $t$## Noise
- Neighbourhood noise at night, such as loud music or parties, can lead the police to order it to stop.
- Noisy works have permitted hours and days set by law and municipal regulations.
- In repeated cases, you can complain to the municipality or go to court.

## Trees, branches and roots
- You can cut roots that enter your land.
- For branches, you must ask your neighbour to cut them; if they do not within a few days, you can cut them.
- Trees at risk of falling can justify an urgent request to the neighbour or the municipality.

## Water and leaks
- No one may let rainwater from roofs run straight onto the neighbouring property.
- Leaks from another home or from common parts oblige repair and compensation. In a building, see also [condominium problems](/en/guides/condominium-problems-portugal).
- Claim on your home insurance: many policies cover water damage.

## Walls, boundaries and access
- Doubts about boundaries are resolved with documents, a topographic survey and, if needed, a boundary action.
- For the right to cross a neighbour’s land, see [right of way](/en/guides/right-of-way-portugal).

## How to resolve it
1. Talk to the neighbour and record the problem (photos, dates, videos).
2. A registered letter, preferably from a lawyer.
3. Mediation or a [small claims court](/en/guides/small-claims-courts-and-mediation-portugal).
4. A court claim, when needed.

## When to speak to a lawyer
When the problem keeps happening, causes damage or involves boundaries and access. See the [Real Estate Law](/en/services/real-estate-law) practice area.$t$, $t$[{"q": "My neighbour’s tree branch hangs over my land. Can I cut it?", "a": "First ask your neighbour to cut it. If they do not within a few days, you can cut it. Roots that enter your land you can cut directly."}, {"q": "From what time must my neighbour keep quiet?", "a": "Neighbourhood noise at night can lead the police to order it to stop. During the day, excessive and repeated noise can also be unlawful. The specific rules are in the noise law and municipal regulations."}]$t$::jsonb),
  ($t$obras-sem-licenca$t$, 'en', $t$unlicensed-building-works-portugal$t$, $t$Unlicensed building works$t$, $t$Unlicensed Building Works in Portugal: Risks and How to Legalise$t$, $t$What happens when a Portuguese property has unlicensed works: exempt works, licence and prior notice, fines, demolition, legalisation and risks when buying or selling.$t$, $t$Guide · Real Estate Law$t$, $t$Unlicensed building works: risks and how to legalise$t$, $t$Many homes in the Algarve have extensions, outbuildings, pools or alterations built without a licence. Some small works are exempt, but most need a licence or prior notice to the municipality. Unlawful works can lead to fines, stop orders and, in the most serious cases, demolition. The good news is that many can be legalised, if they meet planning rules, through a specific procedure at the municipality.$t$, $t$## Which works need approval
- **Exempt:** works of minor planning relevance and interior works that do not touch the structure or façade, among others.
- **Prior notice or licence:** extensions, new buildings, outbuildings, pools and changes to the façade or use, depending on the case and the municipal plan.
- The Municipal Master Plan (PDM) and restrictions on the land decide what is possible.

## Risks of unlawful works
- Fines, stop orders and demolition orders.
- Difficulty getting a mortgage or insurance.
- Loss of value and problems when selling.

## Legalising
- An application to the municipality, with a design and a survey of what exists.
- Only possible if the works meet current planning rules, or if the law allows exemptions for older buildings.
- It may require corrective works and fees.

## Buying or selling a home with unlawful works
- The deed no longer requires the habitation licence to be shown, but the problem does not go away: it passes to the buyer.
- Before buying, compare the plan approved by the municipality with the actual house (see [property checks before buying](/en/guides/property-checks-before-buying)).
- The seller should inform the buyer; the contract can provide for legalisation or a price adjustment.

## See also
[Habitation licence](/en/guides/habitation-licence-portugal) and [buying rural land](/en/guides/buying-rural-land-portugal).

## When to speak to a lawyer
Before buying or selling a home with unlicensed alterations, or when you receive a notice from the municipality. See the [Real Estate Law](/en/services/real-estate-law) practice area.$t$, $t$[{"q": "Can I sell a house with an illegal outbuilding?", "a": "You can, but you must inform the buyer, and the outbuilding may face a fine or demolition order. It often pays to legalise before selling, or to agree in the contract who will deal with it."}, {"q": "Can the municipality order an old structure to be demolished?", "a": "It can, if the works are unlawful and cannot be legalised. Before that, the municipality should give the chance to legalise, where the works meet planning rules."}]$t$::jsonb),
  ($t$licenca-de-utilizacao$t$, 'en', $t$habitation-licence-portugal$t$, $t$Habitation licence$t$, $t$Habitation Licence in Portugal: What It Is and What Has Changed$t$, $t$What the habitation licence (licença de utilização) is, when it is needed, pre-1951 buildings, what Simplex Urbanístico changed for property sales, and the risks.$t$, $t$Guide · Real Estate Law$t$, $t$Habitation licence: what it is and what has changed$t$, $t$The habitation licence (licença de utilização), now called a use authorisation (autorização de utilização), confirms that a property was built according to the approved design and can be used for its stated purpose, such as housing, commerce or short-term rental. Since March 2024, under the Simplex Urbanístico reform, it no longer has to be shown at the property sale deed. But it still matters: without it, the bank may refuse a mortgage and selling later becomes harder.$t$, $t$## What it is for
- It proves the building matches the design approved by the municipality.
- It sets the permitted use: housing, commerce, services, tourism.
- Banks, insurers and [short-term rental](/en/guides/short-term-rental-albufeira) registration ask for it.

## Older buildings
Buildings constructed before 1951, when the licence became compulsory, may not have one. In that case, the municipality issues a certificate confirming it.

## What Simplex Urbanístico changed
- Since March 2024, the sale deed no longer requires the habitation licence or the housing technical file to be shown.
- The promissory contract still refers to the licence (see [CPCV](/en/guides/cpcv-promissory-contract)).
- Not having to show it at the deed legalises nothing: if the house has no licence or has unlawful works, the problem passes to the buyer.
- Planning law continues to be revised; check the rules in force at the date of purchase.

## Before buying
- Ask the municipality for the licence or confirm it exists, and that the use is the one you want.
- Compare the approved plan with the actual house.
- See [property checks before buying](/en/guides/property-checks-before-buying) and [unlicensed building works](/en/guides/unlicensed-building-works-portugal).

## When to speak to a lawyer
When the house has no licence, a different use from the one you want, or unlicensed alterations. See the [Real Estate Law](/en/services/real-estate-law) practice area.$t$, $t$[{"q": "Can I buy a house in Portugal without a habitation licence?", "a": "Yes: since March 2024, the deed no longer requires the licence. But without it you may not get a mortgage, and selling later becomes harder. Check the position with the municipality before paying a deposit."}, {"q": "My house is old and has no licence. Is it illegal?", "a": "Not necessarily. Buildings constructed before 1951 did not need a licence, and the municipality can issue a certificate confirming this."}]$t$::jsonb),
  ($t$usucapiao$t$, 'en', $t$adverse-possession-usucapiao-portugal$t$, $t$Adverse possession (usucapião)$t$, $t$Adverse Possession (Usucapião) in Portugal: Owning Through Long Use$t$, $t$What usucapião is in Portugal, the 10 to 20-year periods depending on good faith and registration, how possession is proven and how it is registered.$t$, $t$Guide · Real Estate Law$t$, $t$Usucapião: when long possession gives ownership$t$, $t$Usucapião, similar to adverse possession, allows someone to acquire ownership of a property in Portugal through long, public and peaceful possession as if they were the owner. The periods usually range from 10 to 20 years, depending on registration and good faith. It is widely used in the Algarve to regularise land and houses inherited or bought decades ago without a deed. To register the property, usucapião is recognised by a notarial justification, at the registry office or in court.$t$, $t$## Requirements
- Possession: using the property as owner, for example farming it, living in it, paying the municipal property tax (IMI) or doing works.
- Public: openly, not hidden.
- Peaceful: without violence.
- For the period required by law.

## Periods (property)
- **With a registered title:** 10 years in good faith, 15 in bad faith.
- **With only the possession registered:** shorter periods.
- **Without registration:** 15 years in good faith, 20 in bad faith.
- Good faith exists when the possessor did not know they were harming someone else’s right.

## How it is recognised
- **Notarial justification:** a deed in which the possessor declares the possession, confirmed by three witnesses, with publication and the possibility of objection.
- **Justification procedure at the registry office.**
- **Court action:** when there is opposition or the case is complex.
- The property is then registered in the new owner’s name.

## Common cases
- Land bought decades ago on a private agreement without a deed.
- Family houses where the estate was never divided.
- Differences in areas or boundaries between neighbours.

## Points of care
- Heirs and neighbours can object.
- A justification based on false statements is a crime.
- See also [dividing an inheritance](/en/guides/dividing-an-inheritance-in-portugal) and [buying rural land](/en/guides/buying-rural-land-portugal).

## When to speak to a lawyer
Before starting a justification, to confirm the period, the evidence and the risk of objection. See the [Real Estate Law](/en/services/real-estate-law) practice area.$t$, $t$[{"q": "I bought land 30 years ago without a deed. Can I register it?", "a": "As a rule, yes, through usucapião, if you held public and peaceful possession for the legal period. It is done by notarial justification, at the registry office or in court."}, {"q": "Can an heir living in the family house acquire it by usucapião?", "a": "It is difficult: someone living there with the other heirs’ permission does not possess as sole owner. Only if they began acting clearly as sole owner, visibly to the others, for the legal period."}]$t$::jsonb),
  ($t$comprar-terreno-rustico$t$, 'en', $t$buying-rural-land-portugal$t$, $t$Buying rural land$t$, $t$Buying Rural Land in Portugal: Can You Build? Risks and Pre-emption$t$, $t$What to check before buying rural land in Portugal: whether you can build, the municipal plan, RAN and REN, neighbours’ pre-emption rights, IMT and registration.$t$, $t$Guide · Real Estate Law$t$, $t$Buying rural land: what to check first$t$, $t$Rural land (terreno rústico) in Portugal is, as a rule, intended for farming or forestry, and buying it gives no right to build. Whether you can build depends on the Municipal Master Plan and restrictions on the land, such as the National Agricultural Reserve or the National Ecological Reserve. Before buying, ask the municipality for a prior information request. Also watch out for neighbours’ pre-emption rights, which can let them take the land at the same price.$t$, $t$## Can you build?
- Check the Municipal Master Plan (PDM) and its zoning and constraint maps.
- Check whether the land is in the National Agricultural Reserve (RAN), the National Ecological Reserve (REN) or a protected area.
- Submit a prior information request to the municipality: the safest way to find out what can be built.
- A ruin or old building does not guarantee you can rebuild or extend.

## Pre-emption rights
- Owners of adjoining land may have a pre-emption right on the sale, when the plot is smaller than the minimum farming unit.
- If they were not notified, they can ask the court to take the land at the same price.

## Documents and boundaries
- Land registry certificate and tax record: confirm the owner, the area and any charges.
- Area discrepancies are common: consider a topographic survey.
- Check the boundaries in the cadastre or BUPi, where available.
- Access: does the land reach a public road? See [right of way](/en/guides/right-of-way-portugal).

## Taxes
Property transfer tax (IMT) on rural land is 5%, plus stamp duty. See [costs of buying property](/en/guides/costs-of-buying-property-in-portugal).

## Land without a deed
Inherited land or land bought without a deed may need regularising. See [usucapião](/en/guides/adverse-possession-usucapiao-portugal).

## When to speak to a lawyer
Before signing the promissory contract, especially if you intend to build. See [buying property in the Algarve](/en/guides/buying-property-in-the-algarve) and the [Real Estate Law](/en/services/real-estate-law) practice area.$t$, $t$[{"q": "Can I build a house on rural land in Portugal?", "a": "It depends on the Municipal Master Plan and the restrictions on the land. Many rural plots do not allow building. Ask the municipality for prior information before buying."}, {"q": "Can a neighbour take the land I bought?", "a": "They can, if they have a pre-emption right and were not notified of the sale. That is why the seller should notify adjoining owners before the deed."}]$t$::jsonb),
  ($t$servidao-de-passagem$t$, 'en', $t$right-of-way-portugal$t$, $t$Right of way$t$, $t$Right of Way in Portugal: Crossing a Neighbour’s Land$t$, $t$How a right of way (servidão de passagem) works in Portugal: landlocked land, creation by agreement, long use or court, compensation, blocking and extinction.$t$, $t$Guide · Real Estate Law$t$, $t$Right of way: when you can cross a neighbour’s land$t$, $t$A right of way (servidão de passagem) is the right to cross someone else’s land to reach your own. The owner of land with no access to a public road, landlocked land, can require neighbours to grant passage, against compensation. A right of way can arise from an agreement, long use, the way plots were divided or a court decision. Blocking an existing passage can lead to a court claim.$t$, $t$## Landlocked land
- Land with no connection to a public road, or with insufficient access, can require passage across neighbouring land.
- The passage should be where it causes least harm.
- The owner of the land crossed is entitled to compensation.

## How a right of way arises
- **Contract:** by deed or authenticated document, with registration.
- **Long use:** visible and continuous use for the legal period (see [usucapião](/en/guides/adverse-possession-usucapiao-portugal)).
- **Division of land:** when land was split and one part served the other.
- **Court decision:** when there is no agreement.

## Rights and duties
- The holder can carry out the works needed to use it, such as surfacing the track.
- The owner of the land crossed cannot prevent or obstruct the passage.
- The right of way cannot be extended beyond what was established.

## Extinction
- Non-use for 20 years.
- When no longer needed, for example if the land gained other access, as declared by the court.
- By agreement or when the same person comes to own both plots.

## Disputes
Locked gates, walls or changes to the track are frequent causes of dispute. See [neighbour disputes](/en/guides/neighbour-disputes-portugal).

## When to speak to a lawyer
Before buying land without direct access to a public road, or when a passage is blocked. See [buying rural land](/en/guides/buying-rural-land-portugal) and the [Real Estate Law](/en/services/real-estate-law) practice area.$t$, $t$[{"q": "My neighbour has closed a track I have used for 30 years. What can I do?", "a": "If a right of way has been established, for example by long use, you can demand that the track be reopened, in court if necessary. Gather evidence of use over the years."}, {"q": "My land has no access to the road. Am I entitled to a right of way?", "a": "Yes, if the land is landlocked. You can require passage across neighbouring land, where it causes least harm, paying compensation to the owner of the land crossed."}]$t$::jsonb),
  ($t$acidente-de-viacao-o-que-fazer$t$, 'fr', $t$accident-de-voiture-au-portugal-que-faire$t$, $t$Accident de voiture : que faire$t$, $t$Accident de voiture au Portugal : que faire sur place et après$t$, $t$Les étapes après un accident de voiture au Portugal : sécurité, constat amiable, police, déclaration à l’assureur sous 8 jours, preuves et indemnisation.$t$, $t$Guide · Accidents et assurances$t$, $t$Accident de voiture au Portugal : que faire sur place et les jours suivants$t$, $t$Après un accident au Portugal, la sécurité passe d’abord : sécuriser les lieux et, en cas de blessés, appeler le 112. S’il n’y a pas de blessés et que les conducteurs sont d’accord, on remplit le constat amiable (declaração amigável) ; sinon, on appelle la police. L’accident doit être déclaré à l’assureur, en règle générale dans les 8 jours. Ce que vous faites dans les premières heures pèse beaucoup sur l’indemnisation.$t$, $t$## Sur place
- Allumer les feux de détresse, enfiler le gilet et placer le triangle.
- En cas de blessés, appeler le 112 et ne pas les déplacer, sauf danger.
- Photographier la position des voitures, les dégâts, les plaques, la route et la signalisation.
- Noter les noms, les coordonnées et les témoins.

## Constat amiable ou police
- **En cas d’accord :** remplissez ensemble le constat amiable et signez-le tous les deux. Chacun en garde un exemplaire.
- **En cas de désaccord, de blessés ou de soupçon d’alcool :** appelez la PSP ou la GNR, qui dressera un procès-verbal. Ne signez pas un constat avec lequel vous n’êtes pas d’accord.

## Les jours suivants
- Déclarer l’accident à votre assureur, en règle générale dans les 8 jours.
- Consulter un médecin, même pour des blessures légères, et garder rapports et factures.
- Garder les reçus de taxi, transports, location de voiture et autres frais.
- Si l’autre conducteur est responsable, son assureur doit vous contacter, expertiser la voiture et répondre dans des délais fixés par la loi.

## Situations particulières
- Conducteur non assuré ou en fuite : voir [le Fonds de garantie automobile](/fr/guides/conducteur-sans-assurance-ou-en-fuite-au-portugal).
- Voiture de location ou immatriculée à l’étranger : voir [accident avec une voiture de location ou étrangère](/fr/guides/accident-voiture-de-location-ou-etrangere-au-portugal).
- Voiture irréparable : voir [voiture économiquement irréparable](/fr/guides/voiture-economiquement-irreparable-au-portugal).
- Accident sur le trajet du travail : il peut aussi s’agir d’un [accident du travail](/fr/guides/accident-du-travail-au-portugal).

## L’indemnisation
Voir [indemnisation après un accident de la route](/fr/guides/indemnisation-accident-de-la-route-au-portugal) et, si l’assureur refuse, [l’assureur refuse de payer](/fr/guides/assureur-refuse-de-payer-au-portugal).$t$, $t$[{"q": "Faut-il appeler la police après un accident sans blessés ?", "a": "Ce n’est pas obligatoire si les conducteurs sont d’accord et remplissent le constat amiable. Mais appelez la police en cas de désaccord, si l’autre conducteur n’a pas de papiers ou si vous soupçonnez l’alcool."}, {"q": "De combien de temps je dispose pour déclarer l’accident à l’assureur ?", "a": "En règle générale, 8 jours. Une déclaration tardive peut poser problème avec votre propre assureur : faites-la au plus vite."}]$t$::jsonb),
  ($t$indemnizacao-acidente-de-viacao$t$, 'fr', $t$indemnisation-accident-de-la-route-au-portugal$t$, $t$Indemnisation après un accident$t$, $t$Indemnisation d’un accident de la route au Portugal : que demander$t$, $t$Ce que vous pouvez réclamer après un accident de la route au Portugal : dégâts, frais, blessures, perte de revenus, préjudice moral et délai de 3 ans.$t$, $t$Guide · Accidents et assurances$t$, $t$Indemnisation après un accident de la route : que pouvez-vous demander ?$t$, $t$Toute personne victime d’un accident causé par un autre conducteur au Portugal a droit à l’indemnisation de tous ses préjudices : réparation de la voiture, frais, soins, revenus perdus et souffrances subies. C’est l’assureur du responsable qui paie. Son offre ne couvre pas toujours tout et peut être négociée ou contestée. Le délai pour agir en justice est, en règle générale, de 3 ans.$t$, $t$## Dommages matériels
- Réparation du véhicule ou, s’il est [économiquement irréparable](/fr/guides/voiture-economiquement-irreparable-au-portugal), sa valeur.
- Privation de jouissance : un véhicule de remplacement ou une compensation pour les jours sans voiture.
- Objets endommagés, comme téléphones, sièges enfant ou bagages.

## Dommages corporels
- Frais médicaux, médicaments, kinésithérapie et transports.
- Revenus perdus pendant l’arrêt et, en cas d’incapacité permanente, perte de capacité de gain.
- Préjudice biologique : l’atteinte à l’intégrité physique, même sans perte de revenus.
- Préjudice moral : douleurs, souffrances, cicatrices et perte de qualité de vie.

## L’offre de l’assureur
- Les assureurs utilisent des barèmes légaux pour leurs offres, mais les tribunaux n’y sont pas tenus.
- Avant d’accepter, vérifiez que l’offre couvre tous les préjudices et que l’évaluation médicale est définitive.
- Signer une quittance pour solde de tout compte empêche en général toute réclamation ultérieure.

## Délais
- En règle générale, 3 ans à compter du moment où vous avez connu votre droit.
- Si l’accident constitue aussi une infraction pénale, le délai peut être plus long (voir [délais de prescription](/fr/guides/delais-de-prescription-au-portugal)).

## En l’absence d’accord
Vous pouvez réclamer auprès de l’assureur, recourir à la médiation ou à l’arbitrage, ou saisir le tribunal. Voir [l’assureur refuse de payer](/fr/guides/assureur-refuse-de-payer-au-portugal).$t$, $t$[{"q": "L’assureur m’a fait une offre. Dois-je l’accepter ?", "a": "Seulement après avoir vérifié qu’elle couvre tous vos préjudices, y compris les blessures encore en traitement. Une fois la quittance signée, il est très difficile d’obtenir plus."}, {"q": "Ai-je droit à un véhicule de remplacement ?", "a": "Si votre voiture est immobilisée par la faute d’un autre conducteur, vous avez droit à une compensation pour la privation de jouissance, en général un véhicule de remplacement pendant la réparation."}]$t$::jsonb),
  ($t$seguradora-nao-paga$t$, 'fr', $t$assureur-refuse-de-payer-au-portugal$t$, $t$L’assureur refuse de payer$t$, $t$L’assureur refuse ou tarde à payer au Portugal : que faire$t$, $t$Que faire quand un assureur au Portugal refuse ou retarde le paiement : réclamation écrite, médiateur, autorité de contrôle ASF, arbitrage des assurances et tribunal.$t$, $t$Guide · Accidents et assurances$t$, $t$L’assureur refuse de payer : que pouvez-vous faire ?$t$, $t$Lorsqu’un assureur portugais refuse sa responsabilité, propose trop peu ou ne répond tout simplement pas, plusieurs étapes existent avant le tribunal : une réclamation écrite et motivée, le médiateur de l’assureur, l’autorité de contrôle des assurances (ASF) et les centres d’arbitrage des assurances. Si rien n’aboutit, l’action en justice reste possible, dans les délais de prescription.$t$, $t$## 1. Demander la décision par écrit
Demandez à l’assureur sa position motivée par écrit et le rapport d’expertise. En assurance automobile, la loi fixe des délais pour contacter, expertiser et répondre, et prévoit des intérêts majorés en cas de retard.

## 2. Réclamer
- Une réclamation écrite à l’assureur, avec les faits, les documents et votre demande.
- Le livre de réclamations (Livro de Reclamações), aussi en ligne.
- Le médiateur (provedor do cliente) de l’assureur.

## 3. L’ASF
L’Autorité de contrôle des assurances et des fonds de pension (ASF) reçoit les réclamations contre les assureurs. Elle ne fixe pas d’indemnités, mais peut amener l’assureur à revoir sa position.

## 4. Médiation et arbitrage
Il existe des centres de médiation et d’arbitrage spécialisés dans les assurances, plus rapides et moins chers que le tribunal. Voir aussi [juges de paix et médiation](/fr/guides/juges-de-paix-et-mediation-au-portugal).

## 5. Tribunal
Faute de solution, une action en justice permet de demander l’indemnisation complète, avec intérêts. Voir [la procédure civile au Portugal](/fr/guides/procedure-civile-au-portugal) et ne laissez pas passer le [délai de prescription](/fr/guides/delais-de-prescription-au-portugal).

## Assurance habitation et autres
Les mêmes étapes valent pour l’assurance habitation, santé ou vie. Lisez le contrat : les exclusions et les délais de déclaration sont souvent la cause du refus.

## Quand consulter une avocate
Lorsque le refus ou le montant proposé n’a pas de fondement clair, ou en cas de blessures. Voir le domaine [Contentieux et arbitrage](/fr/services/contentieux-et-arbitrage).$t$, $t$[{"q": "L’assureur peut-il refuser de payer parce que j’ai déclaré tard ?", "a": "Il peut invoquer le retard, surtout s’il lui a porté préjudice. Mais le refus doit être motivé et peut être contesté, notamment si le retard n’a rien changé à l’évaluation du sinistre."}, {"q": "Une réclamation à l’ASF oblige-t-elle l’assureur à payer ?", "a": "Pas directement. L’ASF contrôle les assureurs et examine la réclamation, mais ne fixe pas d’indemnité. Pour cela, il faut un accord, un arbitrage ou le tribunal."}]$t$::jsonb),
  ($t$perda-total-do-carro$t$, 'fr', $t$voiture-economiquement-irreparable-au-portugal$t$, $t$Voiture irréparable$t$, $t$Voiture économiquement irréparable au Portugal : ce que vous recevez$t$, $t$Quand une voiture est déclarée irréparable après un accident au Portugal : règle des 100 % et 120 % de la valeur vénale, épave, calcul de l’indemnité et contestation.$t$, $t$Guide · Accidents et assurances$t$, $t$Voiture économiquement irréparable : quand et combien$t$, $t$Après un accident au Portugal, l’assureur peut déclarer la voiture en perte totale (perda total) au lieu de payer la réparation. C’est le cas lorsque le coût de réparation, ajouté à la valeur de l’épave, dépasse la valeur vénale de la voiture avant l’accident : 100 % de cette valeur, ou 120 % si la voiture a moins de deux ans. Vous recevez alors la valeur vénale, et pouvez garder l’épave en déduisant sa valeur. La valeur proposée peut, et doit, être vérifiée.$t$, $t$## Quand la voiture est irréparable
- Réparation plus épave au-delà de 100 % de la valeur vénale, pour les voitures de deux ans ou plus.
- Au-delà de 120 %, pour les voitures de moins de deux ans.
- Aussi lorsque la voiture a disparu ou que la réparation est techniquement impossible.

## Ce que vous recevez
- La valeur vénale : ce que coûterait l’achat d’une voiture équivalente juste avant l’accident.
- Si vous gardez l’épave, l’assureur en déduit la valeur.
- Vous pouvez aussi avoir droit à une compensation pour la privation de jouissance jusqu’au paiement.

## Comment contester la valeur
- Rassemblez des annonces de voitures identiques, de même âge, kilométrage et équipement.
- Joignez les factures d’entretien, d’options et de pneus neufs.
- Répondez par écrit à l’assureur avec ces éléments.

## Crédit auto
Si la voiture est encore financée, une partie de l’indemnité peut revenir à l’organisme de crédit. Vérifiez le contrat avant d’accepter.

## Voir aussi
[Indemnisation après un accident de la route](/fr/guides/indemnisation-accident-de-la-route-au-portugal) et [l’assureur refuse de payer](/fr/guides/assureur-refuse-de-payer-au-portugal).$t$, $t$[{"q": "Puis-je exiger la réparation plutôt que la perte totale ?", "a": "Si la réparation dépasse les limites légales, l’assureur peut opter pour la perte totale. Vous pouvez négocier, par exemple en gardant l’épave et en faisant réparer à vos frais."}, {"q": "La valeur vénale proposée par l’assureur est-elle définitive ?", "a": "Non. Vous pouvez la contester avec des annonces de voitures équivalentes et des documents sur l’état de votre voiture avant l’accident."}]$t$::jsonb),
  ($t$acidente-sem-seguro-fundo-de-garantia$t$, 'fr', $t$conducteur-sans-assurance-ou-en-fuite-au-portugal$t$, $t$Conducteur sans assurance ou en fuite$t$, $t$Conducteur non assuré ou en fuite au Portugal : le Fonds de garantie$t$, $t$Que faire quand le responsable d’un accident au Portugal n’est pas assuré ou n’est pas identifié : le Fonds de garantie automobile, ce qu’il couvre et comment le saisir.$t$, $t$Guide · Accidents et assurances$t$, $t$Conducteur sans assurance ou en fuite : le Fonds de garantie automobile$t$, $t$Lorsque le responsable d’un accident au Portugal n’est pas assuré, ou n’est pas identifié, la victime peut demander une indemnisation au Fonds de garantie automobile (Fundo de Garantia Automóvel, FGA), géré par l’autorité de contrôle des assurances. Le Fonds indemnise les dommages corporels dans ces cas. Les dommages matériels obéissent à des règles plus strictes : en règle générale, ils ne sont payés que si le responsable est connu et non assuré, ou s’il y a aussi des dommages corporels graves.$t$, $t$## Ce que couvre le Fonds
- **Dommages corporels :** lorsque le responsable est inconnu ou n’a pas d’assurance valable.
- **Dommages matériels, responsable connu non assuré :** couverts.
- **Dommages matériels, responsable inconnu :** en règle générale, seulement s’il y a aussi des dommages corporels importants.
- Toujours dans les limites de l’assurance obligatoire.

## Ce qu’il ne couvre pas
- Les dommages du conducteur qui circulait lui-même sans assurance.
- Les dommages matériels lorsque le responsable a fui sans blessés graves, sauf situations particulières.

## Comment le saisir
- Appelez la police sur place pour un procès-verbal : c’est essentiel, surtout si l’autre conducteur prend la fuite.
- Déclarez le sinistre au Fonds, en ligne ou avec les formulaires officiels, avec le procès-verbal, les photos et les documents médicaux.
- Le Fonds examine et répond, puis se retourne contre le responsable.

## Délais
Les délais sont courts et diffèrent entre dommages matériels et corporels. Déclarez au plus vite (voir [délais de prescription](/fr/guides/delais-de-prescription-au-portugal)).

## Voir aussi
[Accident de voiture : que faire](/fr/guides/accident-de-voiture-au-portugal-que-faire) et, si le Fonds refuse, [l’assureur refuse de payer](/fr/guides/assureur-refuse-de-payer-au-portugal).$t$, $t$[{"q": "Le conducteur qui m’a percuté a pris la fuite. Qui paie les dégâts de ma voiture ?", "a": "Sans blessés graves, le Fonds de garantie automobile ne paie en général pas les dommages matériels. Votre assurance dommages tous accidents, si vous en avez une, peut les couvrir. Appelez toujours la police sur place."}, {"q": "Le Fonds paie-t-il si l’autre conducteur n’était pas assuré ?", "a": "Oui. Il paie les dommages corporels et, si le responsable est identifié, aussi les dommages matériels, dans les limites de l’assurance obligatoire."}]$t$::jsonb),
  ($t$acidente-com-carro-alugado-ou-estrangeiro$t$, 'fr', $t$accident-voiture-de-location-ou-etrangere-au-portugal$t$, $t$Accident en voiture de location ou étrangère$t$, $t$Accident en voiture de location ou étrangère en Algarve : que faire$t$, $t$Que faire après un accident au Portugal avec une voiture de location ou immatriculée à l’étranger : assurance, franchise, carte verte et indemnisation des touristes.$t$, $t$Guide · Accidents et assurances$t$, $t$Accident avec une voiture de location ou immatriculée à l’étranger$t$, $t$En Algarve, de nombreux accidents impliquent des voitures de location ou immatriculées à l’étranger. Les voitures de location ont toujours l’assurance obligatoire, mais les dégâts sur la voiture elle-même dépendent des garanties souscrites et de la franchise. Lorsque la voiture responsable est étrangère, le sinistre est géré au Portugal par le représentant de l’assureur étranger. Un touriste blessé peut, en règle générale, aussi réclamer depuis son pays.$t$, $t$## Voiture de location
- L’assurance responsabilité civile est toujours incluse : elle couvre les dommages causés aux tiers.
- Les dégâts sur la voiture louée dépendent des garanties souscrites (par exemple le rachat de franchise) et du montant de la franchise ou de la caution.
- Remplissez le constat amiable et prévenez immédiatement le loueur, en suivant les instructions du contrat.
- Gardez des photos de la voiture au départ et au retour.

## Voiture immatriculée à l’étranger
- Les voitures de l’Union européenne et des pays du système carte verte sont couvertes au Portugal.
- Le sinistre est géré par le représentant de l’assureur étranger au Portugal ou par le bureau portugais de la carte verte.
- Notez la plaque, l’assureur et le numéro de police de l’autre conducteur.

## Touristes blessés au Portugal
- Vous pouvez réclamer auprès de l’assureur du responsable au Portugal.
- Les résidents d’autres pays de l’UE peuvent, en règle générale, réclamer aussi auprès du représentant de cet assureur dans leur propre pays.
- Le dossier peut être suivi à distance, avec un avocat et une procuration.

## Alcool et infractions
Les touristes sont soumis aux mêmes règles de circulation. Voir [alcool au volant](/fr/guides/alcool-au-volant-au-portugal).

## Voir aussi
[Accident de voiture : que faire](/fr/guides/accident-de-voiture-au-portugal-que-faire) et [indemnisation après un accident de la route](/fr/guides/indemnisation-accident-de-la-route-au-portugal). Nous recevons en portugais, en anglais et en français.$t$, $t$[{"q": "J’ai eu un accident avec une voiture de location. Dois-je payer la franchise ?", "a": "Si vous êtes responsable ou si l’autre conducteur n’a pas été identifié, le loueur peut retenir la franchise, sauf rachat de franchise. Si l’autre conducteur est responsable, son assureur doit payer les dégâts."}, {"q": "Je suis touriste et j’ai été blessé dans un accident en Algarve. Puis-je tout gérer depuis mon pays ?", "a": "En règle générale, oui. Vous pouvez réclamer auprès du représentant de l’assureur dans votre pays, ou suivre le dossier au Portugal à distance avec une avocate et une procuration."}]$t$::jsonb),
  ($t$maior-acompanhado$t$, 'fr', $t$mesure-de-protection-majeur-au-portugal$t$, $t$Mesure de protection d’un majeur$t$, $t$Protection d’un majeur au Portugal : un proche qui ne décide plus$t$, $t$Le régime portugais du majeur accompagné, qui a remplacé l’interdiction : qui peut le demander, décision du juge, rôle de l’accompagnant et révision.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Protection d’un majeur : quand un proche ne peut plus décider seul$t$, $t$Lorsqu’un adulte ne parvient plus, au Portugal, à gérer ses affaires en raison d’une maladie, d’un handicap ou de l’âge, le tribunal peut ordonner une mesure d’accompagnement (acompanhamento), proche de la tutelle ou de la curatelle. Ce régime a remplacé en 2019 l’interdiction et l’inhabilitation. Le tribunal désigne un accompagnant et décide, au cas par cas, de ce qu’il peut faire : seulement assister, gérer les biens ou représenter la personne pour certains actes. La personne conserve tous les droits que le tribunal ne limite pas.$t$, $t$## Quand y recourir
- Démence, maladie mentale ou handicap empêchant de gérer l’argent, de signer des contrats ou de prendre des décisions.
- Situations à risque : dettes, abus financiers, escroqueries ou abandon.

## Qui peut le demander
- La personne elle-même.
- Le conjoint, le partenaire en union de fait ou un parent héritier, en principe avec l’autorisation de la personne, sauf si elle ne peut pas la donner.
- Le ministère public.

## Comment décide le tribunal
- Le juge entend personnellement la personne, ordonne une expertise médicale si nécessaire et entend la famille.
- Il choisit l’accompagnant, en privilégiant la personne que l’intéressé a désignée.
- Les mesures sont adaptées : par exemple, autorisation préalable pour vendre un bien, gestion totale ou partielle du patrimoine, représentation pour certains actes.
- Les mesures sont révisées régulièrement, au moins tous les cinq ans.

## L’accompagnant
- Il doit agir dans l’intérêt de la personne et respecter sa volonté autant que possible.
- Il rend des comptes au tribunal lorsqu’il gère des biens.
- Les actes importants, comme vendre la maison, peuvent nécessiter l’autorisation du tribunal.

## Anticiper
Celui qui veut choisir dès maintenant qui gérera ses affaires peut établir un mandat à cet effet et des directives anticipées. Voir [procuration](/fr/guides/procuration-au-portugal) et [directives anticipées](/fr/guides/directives-anticipees-au-portugal).

## Quand consulter une avocate
Lorsqu’un proche commence à avoir des difficultés et qu’il y a des biens, des comptes ou des décisions urgentes. Voir le domaine [Droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).$t$, $t$[{"q": "L’accompagnement retire-t-il tous ses droits à la personne ?", "a": "Non. Le tribunal ne limite que le nécessaire. Pour le reste, la personne conserve ses droits, en principe y compris les droits personnels comme se marier ou tester, sauf décision contraire."}, {"q": "Les enfants peuvent-ils demander l’accompagnement d’un parent atteint de démence ?", "a": "Oui, en tant que parents héritiers. Si le parent ne peut pas autoriser la demande, le tribunal peut s’en passer. Le ministère public peut aussi agir."}]$t$::jsonb),
  ($t$procuracao-e-mandato$t$, 'fr', $t$procuration-au-portugal$t$, $t$Procuration$t$, $t$Procuration au Portugal : types, forme et mandat pour l’avenir$t$, $t$Établir une procuration pour le Portugal : générale ou spéciale, forme pour vendre un bien, signature à l’étranger, révocation et mandat de protection future.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Procuration : comment l’établir et quand l’utiliser$t$, $t$La procuration (procuração) permet à une autre personne d’agir en votre nom au Portugal : signer un acte, régler une succession, gérer des comptes ou vous représenter auprès du fisc. Elle peut être générale ou limitée à des actes précis, et doit revêtir la forme exigée pour l’acte. Pour vendre un bien immobilier, par exemple, elle doit être établie avec l’intervention d’un notaire, d’un avocat ou d’un solicitador. Depuis 2018, la loi prévoit aussi un mandat pensé pour le cas où la personne perdrait ses capacités.$t$, $t$## Types
- **Générale :** pouvoirs de gestion courante.
- **Spéciale :** pouvoirs pour des actes précis, comme vendre une maison déterminée ou accepter une succession.
- Plus les pouvoirs sont précis, moins les banques, notaires et registres posent de questions.

## Forme
- La procuration doit revêtir la forme exigée pour l’acte. Pour un bien immobilier, elle est établie par acte authentifié ou avec signature certifiée, selon l’acte.
- **Signée à l’étranger :** devant un notaire ou un consulat, apostillée et traduite si nécessaire. C’est ainsi que les étrangers propriétaires en Algarve gèrent habituellement leurs affaires à distance.

## Révocation et fin
- Elle peut être révoquée à tout moment, sauf si elle a été donnée aussi dans l’intérêt du mandataire.
- Elle prend fin au décès de celui qui l’a donnée.
- Informez le mandataire et les organismes auprès desquels elle a été utilisée de la révocation.

## Mandat pour l’avenir
La loi permet un mandat pour que quelqu’un gère vos affaires si vous perdez vos capacités. Le tribunal en tient compte si une [mesure de protection](/fr/guides/mesure-de-protection-majeur-au-portugal) devient nécessaire.

## Précautions
- Choisissez une personne de toute confiance : la procuration donne un vrai pouvoir sur vos biens.
- Évitez les pouvoirs très larges sans limite de durée ou de montant.
- Pour les décisions de santé, voir [directives anticipées](/fr/guides/directives-anticipees-au-portugal).

## Quand consulter une avocate
Avant de donner des pouvoirs pour vendre un bien, régler une succession ou gérer des comptes. Voir le domaine [Droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).$t$, $t$[{"q": "Puis-je vendre ma maison au Portugal sans être présent ?", "a": "Oui, grâce à une procuration avec des pouvoirs spéciaux et la forme requise, établie au Portugal ou à l’étranger devant un notaire ou un consulat, apostillée et traduite si nécessaire."}, {"q": "Une procuration reste-t-elle valable si la personne développe une démence ?", "a": "Elle peut être remise en cause. Pour cette situation, la loi prévoit un mandat spécifique et le régime du majeur accompagné, où le tribunal décide qui agit et dans quelles limites."}]$t$::jsonb),
  ($t$testamento-vital$t$, 'fr', $t$directives-anticipees-au-portugal$t$, $t$Directives anticipées$t$, $t$Directives anticipées au Portugal : le testament de vie$t$, $t$Ce qu’est le testament de vie au Portugal : directives anticipées, personne de confiance pour la santé, comment le rédiger, registre RENTEV et validité de 5 ans.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Directives anticipées : décider aujourd’hui de vos soins de demain$t$, $t$Le testament de vie (testamento vital), ou directives anticipées, est un document dans lequel une personne indique les soins qu’elle veut ou ne veut pas recevoir si un jour elle ne peut plus exprimer sa volonté. Elle peut aussi désigner un mandataire de santé. Il se fait par écrit, devant un notaire ou à un guichet du Registre national du testament de vie (RENTEV), et vaut cinq ans, renouvelables. Il n’a rien à voir avec la succession.$t$, $t$## Ce qu’il peut prévoir
- Refuser les traitements qui ne font que prolonger artificiellement la vie dans des situations irréversibles.
- Accepter ou refuser certains traitements ou moyens de maintien en vie.
- Bénéficier de soins palliatifs adaptés.
- Participer ou non à des essais cliniques.
- Désigner un mandataire de santé qui décide en votre nom.

## Comment le rédiger
- Un document écrit et signé, devant un notaire ou un agent du RENTEV.
- Vous pouvez utiliser le formulaire officiel.
- L’enregistrement au RENTEV permet aux médecins de le consulter si nécessaire.
- Il vaut cinq ans et peut être renouvelé, modifié ou révoqué à tout moment.

## Testament de vie et testament
Ce sont deux documents différents : le testament règle le sort des biens après le décès (voir [faire un testament](/fr/guides/faire-un-testament-au-portugal)).

## Une planification complète
Beaucoup de personnes établissent en même temps des directives anticipées, une [procuration ou un mandat](/fr/guides/procuration-au-portugal) pour les affaires financières et un testament. Ainsi, la famille sait quoi faire si la personne ne peut plus décider.

## Quand consulter une avocate
Pour organiser ensemble les soins, la gestion des biens et la succession. Voir le domaine [Droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).$t$, $t$[{"q": "Les directives anticipées ont-elles une durée de validité ?", "a": "Oui. Elles valent cinq ans à compter de la signature et peuvent être renouvelées. Elles peuvent aussi être modifiées ou révoquées à tout moment."}, {"q": "Un étranger résidant au Portugal peut-il établir des directives anticipées ?", "a": "Oui. Toute personne vivant au Portugal peut établir des directives anticipées et les enregistrer au RENTEV, pour que les médecins portugais puissent les consulter."}]$t$::jsonb),
  ($t$convencao-antenupcial$t$, 'fr', $t$contrat-de-mariage-au-portugal$t$, $t$Contrat de mariage$t$, $t$Contrat de mariage au Portugal : choisir le régime matrimonial$t$, $t$Comment établir un contrat de mariage au Portugal : régimes matrimoniaux, où le faire, renonciation à la succession entre époux, couples internationaux et régime légal.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Contrat de mariage : choisir le régime matrimonial avant de se marier$t$, $t$Le contrat de mariage (convenção antenupcial) est l’accord, conclu avant le mariage, par lequel les futurs époux choisissent leur régime matrimonial. Sans contrat, c’est la communauté d’acquêts qui s’applique. Il se fait par acte notarié ou par procès-verbal à l’état civil pendant la procédure de mariage, et ne peut en principe pas être modifié ensuite. Depuis 2018, les époux qui choisissent la séparation de biens peuvent aussi renoncer à être héritiers l’un de l’autre.$t$, $t$## Régimes matrimoniaux
- **Communauté d’acquêts :** le régime légal. Les biens acquis pendant le mariage sont communs, sauf successions et donations.
- **Communauté universelle :** presque tous les biens sont communs, y compris ceux d’avant le mariage.
- **Séparation de biens :** chacun garde les siens. Elle est obligatoire pour ceux qui se marient à 60 ans ou plus.
- Des règles peuvent être adaptées au sein de ces régimes.

## Renonciation à la succession
En séparation de biens, les époux peuvent renoncer réciproquement à leur qualité d’héritier réservataire. Utile, par exemple, dans un remariage avec des enfants d’unions précédentes (voir [réserve héréditaire](/fr/guides/reserve-hereditaire-au-portugal)).

## Où et quand
- Par acte notarié ou par déclaration à l’état civil, avant le mariage.
- Il est enregistré, pour être opposable aux tiers.
- Après le mariage, le régime ne peut en principe plus être modifié.

## Couples internationaux
Les époux peuvent choisir la loi qui régit leurs biens, par exemple celle du pays de l’un d’eux. Ce choix compte beaucoup en cas de divorce ou de succession (voir [divorce des étrangers](/fr/guides/divorce-des-etrangers-au-portugal)).

## En cas de divorce
Le régime matrimonial détermine ce qui se partage. Voir [partage des biens](/fr/guides/partage-des-biens-divorce-au-portugal).

## Quand consulter une avocate
Avant de fixer la date du mariage, surtout en présence de sociétés, de biens immobiliers, d’enfants d’autres unions ou d’un futur époux étranger. Voir [se marier au Portugal](/fr/guides/se-marier-au-portugal) et le domaine [Droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).$t$, $t$[{"q": "Puis-je changer de régime matrimonial après le mariage ?", "a": "En règle générale, non. Le régime choisi avant le mariage est maintenu : la décision doit donc être prise à l’avance et avec conseil."}, {"q": "La séparation de biens protège-t-elle contre les droits successoraux du conjoint ?", "a": "Pas à elle seule : le conjoint reste héritier. Il faut pour cela une renonciation réciproque à la qualité d’héritier dans le contrat de mariage."}]$t$::jsonb),
  ($t$casar-em-portugal$t$, 'fr', $t$se-marier-au-portugal$t$, $t$Se marier au Portugal$t$, $t$Se marier au Portugal : procédure, documents et couples étrangers$t$, $t$Comment se marier au Portugal : procédure à l’état civil, documents, certificat de capacité matrimoniale pour les étrangers, mariage civil ou religieux et régime.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Se marier au Portugal : ce qu’il faut$t$, $t$Pour se marier au Portugal, les futurs époux ouvrent la procédure préalable de mariage dans un bureau de l’état civil, qui vérifie l’absence d’empêchement. Les étrangers ont en règle générale besoin d’un certificat de capacité matrimoniale délivré par leur pays, légalisé et traduit. Le mariage peut être civil, catholique ou civil sous forme religieuse. En Algarve, beaucoup de mariages concernent des couples étrangers, et les documents doivent être préparés plusieurs mois à l’avance.$t$, $t$## La procédure préalable
- Une déclaration de mariage à l’état civil, par les futurs époux ou par un mandataire.
- Les pièces d’identité et, pour les étrangers, l’acte de naissance et le certificat de capacité matrimoniale.
- L’état civil vérifie les empêchements et autorise le mariage, qui doit être célébré dans un délai limité.

## Couples étrangers
- Le certificat de capacité matrimoniale est délivré par le pays de chacun. Certains pays ne le délivrent pas, et il existe des alternatives.
- Les documents étrangers nécessitent en général une apostille et une traduction certifiée.
- Le mariage célébré au Portugal doit ensuite être transcrit dans le pays d’origine, si sa loi l’exige.

## Types de mariage
- **Civil :** à l’état civil ou dans un autre lieu autorisé, devant un officier.
- **Catholique :** avec effets civils une fois enregistré.
- **Civil sous forme religieuse :** célébré par un ministre d’une autre religion reconnue.

## Régime matrimonial
Sans contrat de mariage, la communauté d’acquêts s’applique ; à 60 ans ou plus, la séparation de biens. Voir [contrat de mariage](/fr/guides/contrat-de-mariage-au-portugal).

## Union de fait
Vivre en union de fait donne certains droits, mais moins que le mariage, surtout en matière de succession. Voir [union de fait et succession](/fr/guides/union-de-fait-et-succession-au-portugal).

## Quand consulter une avocate
Lorsque l’un des futurs époux est étranger, qu’il y a des biens à protéger ou un mariage antérieur dans un autre pays. Nous recevons en portugais, en anglais et en français. Voir le domaine [Droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).$t$, $t$[{"q": "Deux étrangers peuvent-ils se marier au Portugal ?", "a": "Oui. Ils doivent ouvrir la procédure à l’état civil, avec le certificat de capacité matrimoniale de chacun ou un document équivalent, légalisé et traduit. Le mariage peut ensuite devoir être reconnu dans le pays de chacun."}, {"q": "Combien de temps à l’avance faut-il commencer ?", "a": "Pour les couples étrangers, mieux vaut commencer plusieurs mois avant, en raison des documents du pays d’origine. La procédure à l’état civil est rapide une fois le dossier complet."}]$t$::jsonb),
  ($t$problemas-com-vizinhos$t$, 'fr', $t$conflits-de-voisinage-au-portugal$t$, $t$Conflits de voisinage$t$, $t$Conflits de voisinage au Portugal : bruit, arbres, infiltrations$t$, $t$Régler un conflit de voisinage au Portugal : bruit, arbres et racines, infiltrations, eaux de pluie, murs et passages. De la discussion au tribunal.$t$, $t$Guide · Droit immobilier$t$, $t$Conflits de voisinage : ce que dit la loi portugaise$t$, $t$La plupart des conflits entre voisins se règlent par une discussion ou un courrier. Lorsque cela ne suffit pas, la loi portugaise apporte des réponses concrètes : le bruit nocturne peut entraîner l’intervention de la police, les branches et racines qui empiètent sur votre terrain peuvent être coupées, et les infiltrations venant d’un autre logement donnent droit à réparation et indemnisation. Les juges de paix, là où ils existent, règlent beaucoup de ces affaires rapidement et à faible coût.$t$, $t$## Bruit
- Le bruit de voisinage la nuit, comme la musique forte ou les fêtes, peut amener la police à ordonner qu’il cesse.
- Les travaux bruyants ont des horaires et des jours autorisés, fixés par la loi et les règlements municipaux.
- En cas de récidive, on peut saisir la mairie ou le tribunal.

## Arbres, branches et racines
- Vous pouvez couper les racines qui pénètrent sur votre terrain.
- Pour les branches, vous devez demander au voisin de les couper ; s’il ne le fait pas dans les jours qui suivent, vous pouvez les couper.
- Les arbres qui menacent de tomber justifient une demande urgente au voisin ou à la mairie.

## Eaux et infiltrations
- Nul ne peut faire couler les eaux de ses toits directement sur le terrain voisin.
- Les infiltrations venant d’un autre logement ou des parties communes obligent à réparer et à indemniser. Dans un immeuble, voir aussi [problèmes de copropriété](/fr/guides/problemes-de-copropriete-au-portugal).
- Faites jouer votre assurance habitation : beaucoup couvrent les dégâts des eaux.

## Murs, limites et passages
- Les doutes sur les limites se règlent avec les documents, un relevé topographique et, si besoin, une action en bornage.
- Pour le droit de passer sur le terrain voisin, voir [servitude de passage](/fr/guides/servitude-de-passage-au-portugal).

## Comment régler le conflit
1. Parler au voisin et garder une trace du problème (photos, dates, vidéos).
2. Une lettre recommandée, de préférence d’avocat.
3. La médiation ou un [juge de paix](/fr/guides/juges-de-paix-et-mediation-au-portugal).
4. Une action en justice, si nécessaire.

## Quand consulter une avocate
Lorsque le problème se répète, cause des dégâts ou concerne des limites et des passages. Voir le domaine [Droit immobilier](/fr/services/droit-immobilier).$t$, $t$[{"q": "La branche de l’arbre du voisin dépasse sur mon terrain. Puis-je la couper ?", "a": "Demandez d’abord au voisin de la couper. S’il ne le fait pas dans les jours qui suivent, vous pouvez la couper. Les racines qui pénètrent sur votre terrain, vous pouvez les couper directement."}, {"q": "À partir de quelle heure le voisin doit-il faire silence ?", "a": "Le bruit de voisinage la nuit peut amener la police à ordonner qu’il cesse. En journée, un bruit excessif et répété peut aussi être illicite. Les règles précises figurent dans la loi sur le bruit et les règlements municipaux."}]$t$::jsonb),
  ($t$obras-sem-licenca$t$, 'fr', $t$travaux-sans-permis-au-portugal$t$, $t$Travaux sans permis$t$, $t$Travaux sans permis au Portugal : risques et régularisation$t$, $t$Que se passe-t-il quand un bien au Portugal a des travaux sans permis : travaux dispensés, permis et déclaration préalable, amendes, démolition, régularisation et vente.$t$, $t$Guide · Droit immobilier$t$, $t$Travaux sans permis : risques et régularisation$t$, $t$Beaucoup de maisons en Algarve ont des extensions, annexes, piscines ou modifications réalisées sans permis. Certains petits travaux sont dispensés, mais la plupart nécessitent un permis ou une déclaration préalable à la mairie. Les travaux illégaux peuvent entraîner des amendes, un arrêt de chantier et, dans les cas les plus graves, la démolition. Bonne nouvelle : beaucoup peuvent être régularisés, s’ils respectent les règles d’urbanisme, par une procédure spécifique auprès de la mairie.$t$, $t$## Quels travaux nécessitent une autorisation
- **Dispensés :** travaux de faible importance urbanistique et travaux intérieurs qui ne touchent ni la structure ni la façade, entre autres.
- **Déclaration préalable ou permis :** extensions, constructions neuves, annexes, piscines et modifications de façade ou d’usage, selon le cas et le plan municipal.
- Le plan d’urbanisme municipal (PDM) et les contraintes du terrain déterminent ce qui est possible.

## Risques des travaux illégaux
- Amendes, arrêt de chantier et ordre de démolition.
- Difficulté à obtenir un crédit ou une assurance.
- Dévalorisation et problèmes à la revente.

## Régulariser
- Une demande à la mairie, avec un projet et un relevé de l’existant.
- Possible seulement si les travaux respectent les règles d’urbanisme en vigueur, ou si la loi prévoit des dérogations pour les constructions anciennes.
- Peut impliquer des travaux de mise en conformité et des taxes.

## Acheter ou vendre une maison avec des travaux illégaux
- L’acte de vente n’exige plus la présentation du permis d’habiter, mais le problème ne disparaît pas : il passe à l’acheteur.
- Avant d’acheter, comparez le plan approuvé par la mairie avec la maison réelle (voir [vérifications avant l’achat](/fr/guides/verifications-avant-achat-immobilier)).
- Le vendeur doit informer l’acheteur ; le contrat peut prévoir la régularisation ou un ajustement du prix.

## Voir aussi
[Permis d’habiter](/fr/guides/permis-d-habiter-au-portugal) et [acheter un terrain rustique](/fr/guides/acheter-un-terrain-rustique-au-portugal).

## Quand consulter une avocate
Avant d’acheter ou de vendre une maison avec des modifications non autorisées, ou dès réception d’une notification de la mairie. Voir le domaine [Droit immobilier](/fr/services/droit-immobilier).$t$, $t$[{"q": "Puis-je vendre une maison avec une annexe illégale ?", "a": "Oui, mais vous devez en informer l’acheteur, et l’annexe peut faire l’objet d’une amende ou d’un ordre de démolition. Il est souvent préférable de régulariser avant de vendre, ou de prévoir dans le contrat qui s’en charge."}, {"q": "La mairie peut-elle ordonner la démolition d’une construction ancienne ?", "a": "Oui, si les travaux sont illégaux et ne peuvent pas être régularisés. Avant cela, la mairie doit laisser la possibilité de régulariser, lorsque les travaux respectent les règles d’urbanisme."}]$t$::jsonb),
  ($t$licenca-de-utilizacao$t$, 'fr', $t$permis-d-habiter-au-portugal$t$, $t$Permis d’habiter$t$, $t$Permis d’habiter au Portugal : à quoi il sert et ce qui a changé$t$, $t$Ce qu’est le permis d’habiter (licença de utilização), quand il est exigé, bâtiments d’avant 1951, ce que le Simplex Urbanístico a changé pour les ventes et les risques.$t$, $t$Guide · Droit immobilier$t$, $t$Permis d’habiter : ce que c’est et ce qui a changé$t$, $t$Le permis d’habiter (licença de utilização), aujourd’hui appelé autorisation d’utilisation (autorização de utilização), confirme qu’un bien a été construit conformément au projet approuvé et peut être utilisé pour l’usage indiqué : logement, commerce ou location saisonnière. Depuis mars 2024, avec la réforme Simplex Urbanístico, il n’est plus nécessaire de le présenter lors de l’acte de vente. Mais il reste important : sans lui, la banque peut refuser le crédit et la revente devient plus difficile.$t$, $t$## À quoi il sert
- Il prouve que la construction correspond au projet approuvé par la mairie.
- Il fixe l’usage autorisé : logement, commerce, services, tourisme.
- Les banques, les assureurs et l’enregistrement d’une [location saisonnière](/fr/guides/location-courte-duree-albufeira) le demandent.

## Bâtiments anciens
Les bâtiments construits avant 1951, date à laquelle il est devenu obligatoire, peuvent ne pas en avoir. La mairie délivre alors un certificat qui le confirme.

## Ce que le Simplex Urbanístico a changé
- Depuis mars 2024, l’acte de vente n’exige plus la présentation du permis d’habiter ni de la fiche technique du logement.
- Le compromis de vente continue de mentionner le permis (voir [CPCV](/fr/guides/cpcv-compromis-de-vente)).
- Ne pas devoir le présenter ne régularise rien : si la maison n’a pas de permis ou comporte des travaux illégaux, le problème passe à l’acheteur.
- Le droit de l’urbanisme continue d’être révisé ; vérifiez les règles en vigueur à la date de l’achat.

## Avant d’acheter
- Demandez le permis à la mairie ou vérifiez qu’il existe, et que l’usage est celui souhaité.
- Comparez le plan approuvé avec la maison réelle.
- Voir [vérifications avant l’achat](/fr/guides/verifications-avant-achat-immobilier) et [travaux sans permis](/fr/guides/travaux-sans-permis-au-portugal).

## Quand consulter une avocate
Lorsque la maison n’a pas de permis, un usage différent de celui souhaité ou des modifications non autorisées. Voir le domaine [Droit immobilier](/fr/services/droit-immobilier).$t$, $t$[{"q": "Puis-je acheter une maison au Portugal sans permis d’habiter ?", "a": "Oui : depuis mars 2024, l’acte n’exige plus le permis. Mais sans lui, vous risquez de ne pas obtenir de crédit, et la revente sera plus difficile. Vérifiez la situation auprès de la mairie avant de verser un acompte."}, {"q": "Ma maison est ancienne et n’a pas de permis. Est-elle illégale ?", "a": "Pas nécessairement. Les bâtiments construits avant 1951 n’avaient pas besoin de permis, et la mairie peut délivrer un certificat qui le confirme."}]$t$::jsonb),
  ($t$usucapiao$t$, 'fr', $t$usucapion-au-portugal$t$, $t$Usucapion$t$, $t$Usucapion au Portugal : devenir propriétaire par la possession$t$, $t$Ce qu’est l’usucapion (usucapião) au Portugal, délais de 10 à 20 ans selon la bonne foi et l’enregistrement, preuve de la possession et inscription au registre.$t$, $t$Guide · Droit immobilier$t$, $t$L’usucapion : quand une longue possession donne la propriété$t$, $t$L’usucapion (usucapião), ou prescription acquisitive, permet de devenir propriétaire d’un bien au Portugal par une possession longue, publique et paisible, comme si l’on en était propriétaire. Les délais vont en général de 10 à 20 ans, selon l’existence d’un enregistrement et la bonne foi. Elle est très utilisée en Algarve pour régulariser des terrains et des maisons hérités ou achetés il y a des décennies sans acte. Pour inscrire le bien, l’usucapion est reconnue par justification notariale, à l’état civil foncier ou au tribunal.$t$, $t$## Conditions
- La possession : utiliser le bien comme propriétaire, par exemple en le cultivant, en l’habitant, en payant la taxe foncière (IMI) ou en faisant des travaux.
- Publique : au vu de tous, sans dissimulation.
- Paisible : sans violence.
- Pendant le délai exigé par la loi.

## Délais (immeubles)
- **Avec un titre enregistré :** 10 ans de bonne foi, 15 de mauvaise foi.
- **Avec seule la possession enregistrée :** délais plus courts.
- **Sans enregistrement :** 15 ans de bonne foi, 20 de mauvaise foi.
- La bonne foi existe lorsque le possesseur ignorait porter atteinte au droit d’autrui.

## Comment la faire reconnaître
- **Justification notariale :** un acte dans lequel le possesseur déclare sa possession, confirmée par trois témoins, avec publication et possibilité d’opposition.
- **Procédure de justification au registre foncier.**
- **Action en justice :** en cas d’opposition ou de dossier complexe.
- Le bien est ensuite inscrit au nom du nouveau propriétaire.

## Cas fréquents
- Terrains achetés il y a des décennies par simple écrit, sans acte.
- Maisons de famille dont la succession n’a jamais été partagée.
- Différences de surfaces ou de limites entre voisins.

## Précautions
- Les héritiers et les voisins peuvent s’y opposer.
- Une justification fondée sur de fausses déclarations est une infraction pénale.
- Voir aussi [partage de succession](/fr/guides/partage-de-succession-au-portugal) et [acheter un terrain rustique](/fr/guides/acheter-un-terrain-rustique-au-portugal).

## Quand consulter une avocate
Avant d’engager une justification, pour vérifier le délai, les preuves et le risque d’opposition. Voir le domaine [Droit immobilier](/fr/services/droit-immobilier).$t$, $t$[{"q": "J’ai acheté un terrain il y a 30 ans sans acte. Puis-je l’inscrire au registre ?", "a": "En règle générale, oui, par l’usucapion, si vous avez eu une possession publique et paisible pendant le délai légal. Cela se fait par justification notariale, au registre foncier ou au tribunal."}, {"q": "Un héritier qui habite la maison de famille peut-il l’acquérir par usucapion ?", "a": "C’est difficile : celui qui y vit avec l’accord des autres héritiers ne possède pas en tant que seul propriétaire. Seulement s’il a commencé à agir clairement comme unique propriétaire, au vu des autres, pendant le délai légal."}]$t$::jsonb),
  ($t$comprar-terreno-rustico$t$, 'fr', $t$acheter-un-terrain-rustique-au-portugal$t$, $t$Acheter un terrain rustique$t$, $t$Acheter un terrain rustique au Portugal : peut-on construire ?$t$, $t$Ce qu’il faut vérifier avant d’acheter un terrain rustique au Portugal : constructibilité, plan municipal, RAN et REN, préemption des voisins, IMT et registre.$t$, $t$Guide · Droit immobilier$t$, $t$Acheter un terrain rustique : ce qu’il faut vérifier$t$, $t$Au Portugal, un terrain rustique (terreno rústico) est en principe destiné à l’agriculture ou à la forêt, et l’acheter ne donne pas le droit de construire. La constructibilité dépend du plan d’urbanisme municipal et des contraintes du terrain, comme la réserve agricole ou la réserve écologique nationales. Avant d’acheter, demandez un certificat d’urbanisme (pedido de informação prévia) à la mairie. Attention aussi au droit de préemption des voisins, qui peuvent reprendre le terrain au même prix.$t$, $t$## Peut-on construire ?
- Consultez le plan d’urbanisme municipal (PDM) et ses cartes de zonage et de contraintes.
- Vérifiez si le terrain est en réserve agricole nationale (RAN), en réserve écologique nationale (REN) ou en zone protégée.
- Déposez une demande d’information préalable à la mairie : c’est le moyen le plus sûr de savoir ce qui est constructible.
- Une ruine ou une ancienne construction ne garantit pas le droit de reconstruire ou d’agrandir.

## Droit de préemption
- Les propriétaires des terrains contigus peuvent bénéficier d’un droit de préemption lors de la vente, lorsque la parcelle est inférieure à l’unité minimale de culture.
- S’ils n’ont pas été informés, ils peuvent demander au tribunal de reprendre le terrain au même prix.

## Documents et limites
- Extrait du registre foncier et fiche fiscale : vérifiez le propriétaire, la surface et les charges.
- Les écarts de surface sont fréquents : envisagez un relevé topographique.
- Vérifiez les limites au cadastre ou au BUPi, là où il existe.
- Accès : le terrain donne-t-il sur une voie publique ? Voir [servitude de passage](/fr/guides/servitude-de-passage-au-portugal).

## Impôts
Les droits de mutation (IMT) sur les terrains rustiques sont de 5 %, plus le droit de timbre. Voir [frais d’achat](/fr/guides/frais-d-achat-immobilier-portugal).

## Terrains sans acte
Les terrains hérités ou achetés sans acte peuvent devoir être régularisés. Voir [usucapion](/fr/guides/usucapion-au-portugal).

## Quand consulter une avocate
Avant de signer le compromis, surtout si vous voulez construire. Voir [acheter une maison en Algarve](/fr/guides/acheter-une-maison-en-algarve) et le domaine [Droit immobilier](/fr/services/droit-immobilier).$t$, $t$[{"q": "Puis-je construire une maison sur un terrain rustique au Portugal ?", "a": "Cela dépend du plan d’urbanisme municipal et des contraintes du terrain. Beaucoup de terrains rustiques ne sont pas constructibles. Demandez une information préalable à la mairie avant d’acheter."}, {"q": "Un voisin peut-il reprendre le terrain que j’ai acheté ?", "a": "Oui, s’il bénéficie d’un droit de préemption et n’a pas été informé de la vente. C’est pourquoi le vendeur doit informer les propriétaires voisins avant l’acte."}]$t$::jsonb),
  ($t$servidao-de-passagem$t$, 'fr', $t$servitude-de-passage-au-portugal$t$, $t$Servitude de passage$t$, $t$Servitude de passage au Portugal : traverser le terrain du voisin$t$, $t$Comment fonctionne la servitude de passage au Portugal : terrain enclavé, création par accord, usage prolongé ou tribunal, indemnité, obstruction et extinction.$t$, $t$Guide · Droit immobilier$t$, $t$Servitude de passage : quand peut-on traverser le terrain du voisin ?$t$, $t$La servitude de passage (servidão de passagem) est le droit de traverser le terrain d’autrui pour accéder au sien. Le propriétaire d’un terrain sans accès à la voie publique, dit enclavé, peut exiger des voisins un passage, moyennant indemnité. La servitude peut naître d’un accord, d’un usage prolongé, de la façon dont les terrains ont été divisés ou d’une décision du tribunal. Bloquer un passage existant peut donner lieu à une action en justice.$t$, $t$## Terrain enclavé
- Un terrain sans accès à la voie publique, ou avec un accès insuffisant, peut exiger un passage sur les terrains voisins.
- Le passage doit se faire là où il cause le moins de préjudice.
- Le propriétaire du terrain traversé a droit à une indemnité.

## Comment naît une servitude
- **Contrat :** par acte authentique ou acte authentifié, avec inscription au registre.
- **Usage prolongé :** utilisation apparente et continue pendant le délai légal (voir [usucapion](/fr/guides/usucapion-au-portugal)).
- **Division de terrains :** lorsqu’un terrain a été divisé et qu’une partie servait l’autre.
- **Décision de justice :** en l’absence d’accord.

## Droits et obligations
- Le titulaire peut faire les travaux nécessaires à l’usage, comme revêtir le chemin.
- Le propriétaire du terrain traversé ne peut ni empêcher ni gêner le passage.
- La servitude ne peut pas être étendue au-delà de ce qui a été constitué.

## Extinction
- Par le non-usage pendant 20 ans.
- Par l’inutilité, par exemple si le terrain a obtenu un autre accès, déclarée par le tribunal.
- Par accord ou lorsque le même propriétaire réunit les deux terrains.

## Conflits
Portails fermés, murs ou modifications du chemin sont des causes fréquentes de litige. Voir [conflits de voisinage](/fr/guides/conflits-de-voisinage-au-portugal).

## Quand consulter une avocate
Avant d’acheter un terrain sans accès direct à la voie publique, ou lorsqu’un passage est bloqué. Voir [acheter un terrain rustique](/fr/guides/acheter-un-terrain-rustique-au-portugal) et le domaine [Droit immobilier](/fr/services/droit-immobilier).$t$, $t$[{"q": "Mon voisin a fermé un chemin que j’utilise depuis 30 ans. Que faire ?", "a": "Si une servitude s’est constituée, par exemple par usage prolongé, vous pouvez exiger la réouverture du chemin, au besoin en justice. Rassemblez les preuves de l’usage au fil des années."}, {"q": "Mon terrain n’a pas d’accès à la route. Ai-je droit à un passage ?", "a": "Oui, si le terrain est enclavé. Vous pouvez exiger un passage sur les terrains voisins, là où il cause le moins de préjudice, en indemnisant le propriétaire du terrain traversé."}]$t$::jsonb)
) as t (pt_slug, lang, slug, nav_label, title, meta_description, eyebrow, h1, intro, body, faq)
join public.site_pages pt on pt.slug = t.pt_slug and pt.lang = 'pt' and pt.translation_of is null
where not exists (select 1 from public.site_pages x where x.translation_of = pt.id and x.lang = t.lang)
  and not exists (select 1 from public.site_pages x where x.lang = t.lang and x.slug = t.slug);
