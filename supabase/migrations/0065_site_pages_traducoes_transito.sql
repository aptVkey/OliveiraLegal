-- Traduções EN e FR (rascunho) dos 11 guias de trânsito e carta de condução (0064).
-- Cada tradução fica ligada à página portuguesa (translation_of) e herda o tipo, o tema e subtema, a cidade e a ordem.
-- Revistas e publicadas pela sócia em Backoffice → Páginas do site. Não altera traduções que já existam.
insert into public.site_pages (slug, kind, topic, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, status, sort, lang, translation_of)
select t.slug, pt.kind, pt.topic, pt.city, t.nav_label, t.title, t.meta_description, t.eyebrow, t.h1, t.intro, t.body, t.faq, 'rascunho', pt.sort, t.lang, pt.id
from (values
  ($t$multa-de-transito-o-que-fazer$t$, 'en', $t$traffic-fine-in-portugal-what-to-do$t$, $t$Traffic fine: what to do$t$, $t$Received a Traffic Fine in Portugal: What to Do and by When$t$, $t$What to do when you get a traffic fine in Portugal: reading the notice, the 15 working-day deadline, paying, depositing, contesting, naming the driver and points.$t$, $t$Guide · Traffic and Driving Licences$t$, $t$Received a traffic fine in Portugal: what to do$t$, $t$A traffic fine in Portugal is an administrative offence (contraordenação), usually decided by the National Road Safety Authority (ANSR). Once notified, you usually have 15 working days to choose: pay the minimum fine, pay a deposit and contest, or file a defence. If you were not driving, you must identify the driver within the same period. For serious and very serious offences, more is at stake than the fine: a driving ban and licence points.$t$, $t$## 1. Read the notice carefully
- The offence, date, place and the article of law.
- Whether it is minor, serious or very serious: this decides whether there is a driving ban and loss of points.
- The amount of the fine and the deadline to respond.

## 2. Your options, within the deadline
- **Pay the minimum fine:** closes the matter as to the fine but, as a rule, amounts to accepting the offence (see [pay or contest](/en/guides/pay-or-contest-traffic-fine-portugal)).
- **Pay a deposit and file a defence:** keeps the defence open.
- **File a written defence:** with arguments and evidence (see [how to contest a fine](/en/guides/how-to-contest-a-traffic-fine-portugal)).
- **Identify the driver**, if it was not you (see [identifying the driver](/en/guides/identifying-the-driver-portugal)).

## 3. What may come next
- The ANSR decision, which may impose a fine and a [driving ban](/en/guides/driving-ban-portugal).
- Loss of licence points (see [driving licence points](/en/guides/driving-licence-points-portugal)).
- An appeal to court, if you disagree with the decision (see [appealing in court](/en/guides/appealing-a-traffic-fine-in-court-portugal)).

## Common cases
- [Speeding fines from speed cameras](/en/guides/speeding-fine-portugal).
- [Fines for foreigners, rental cars and foreign licences](/en/guides/traffic-fines-for-foreigners-portugal).
- Alcohol above 1.2 g/l is a crime, not a fine (see [drink-driving](/en/guides/drink-driving-portugal)).

## When to speak to a lawyer
For serious and very serious offences, or when you already have few points on your licence. See [do I need a lawyer for a fine?](/en/guides/traffic-fine-lawyer-portugal) and the [Criminal Law](/en/services/criminal-law) practice area.$t$, $t$[{"q": "How long do I have to respond to a traffic fine in Portugal?", "a": "As a rule, 15 working days from notification, to pay, pay a deposit, file a defence or identify the driver. The deadline is shown on the notice itself."}, {"q": "What happens if I do nothing?", "a": "The case goes ahead without your defence and the ANSR decides, possibly imposing the fine, costs and, for serious and very serious offences, a driving ban and loss of points."}]$t$::jsonb),
  ($t$multa-pagar-ou-contestar$t$, 'en', $t$pay-or-contest-traffic-fine-portugal$t$, $t$Pay or contest the fine$t$, $t$Pay or Contest a Traffic Fine in Portugal: Deposit and Consequences$t$, $t$Paying the minimum, paying a deposit or contesting a traffic fine in Portugal: what each option means, deadlines, costs and the effect on a driving ban.$t$, $t$Guide · Traffic and Driving Licences$t$, $t$Pay or contest the traffic fine?$t$, $t$Paying the minimum fine within the deadline is the quickest and cheapest way to close a minor offence in Portugal. But, as a rule, voluntary payment amounts to accepting the offence. If you want to contest, you should pay a deposit for the amount, which keeps the defence open, and file the defence within the deadline. For serious and very serious offences, the decision matters more for the driving ban and points than for the fine.$t$, $t$## Voluntary payment
- You pay the minimum fine, with no costs, if within the deadline.
- As a rule, you accept the offence and cannot later ask for the money back.
- For serious and very serious offences, you may still, within certain limits, dispute the seriousness and the additional penalty (the driving ban). Check before paying.

## Deposit
- You deposit the amount of the fine without accepting it as payment.
- You keep the right to file a defence within the deadline.
- If you file no defence, the deposit becomes payment.

## Defence without paying
You can file a defence without paying or depositing. If the defence is not accepted, the fine may be set above the minimum and costs are added.

## How to decide
- **Minor offence, no doubt about the facts:** paying is usually sensible.
- **Serious or very serious offence:** first weigh the risk of a ban and loss of points (see [driving ban](/en/guides/driving-ban-portugal) and [driving licence points](/en/guides/driving-licence-points-portugal)).
- **Errors in the notice, doubts about the evidence or the driver:** contesting may pay off (see [how to contest](/en/guides/how-to-contest-a-traffic-fine-portugal)).

## Deadlines
As a rule, 15 working days from notification. Paying after the deadline adds costs.$t$, $t$[{"q": "If I pay the fine, do I lose the right to contest it?", "a": "As a rule, yes, as to the offence. If you want to contest, pay a deposit instead of the fine. For serious and very serious offences, the law allows you, within certain limits, still to dispute the additional penalty."}, {"q": "Can contesting a fine cost more?", "a": "It can: if the defence is not accepted, the fine may be set above the minimum and costs are added. That is why contesting is worth it when there are concrete arguments."}]$t$::jsonb),
  ($t$contestar-multa-de-transito$t$, 'en', $t$how-to-contest-a-traffic-fine-portugal$t$, $t$Contesting a fine$t$, $t$How to Contest a Traffic Fine in Portugal: Written Defence$t$, $t$How to file a defence against a traffic fine in Portugal: deadline, what to write, evidence, arguments that tend to work and what happens after the defence.$t$, $t$Guide · Traffic and Driving Licences$t$, $t$How to contest a traffic fine in Portugal$t$, $t$The defence is filed in writing, usually within 15 working days, with the body named in the notice. It should give your version of the facts, attach evidence and, where relevant, point out errors in the report. Generic arguments rarely work. The ones that carry weight are concrete: who was driving, errors in identifying the vehicle or place, missing signage, problems with the speed camera or an emergency.$t$, $t$## What to include
- The case reference (report number) and the person charged.
- Your version of the facts, clear and in order.
- Evidence: photos, documents, witnesses, GPS records, receipts, proof you were elsewhere.
- What you ask for: dismissal, a lower classification or waiver or suspension of the driving ban.

## Arguments that tend to carry weight
- **You were not driving:** identify the driver within the deadline (see [identifying the driver](/en/guides/identifying-the-driver-portugal)).
- **Errors in the report:** number plate, place, date or description that do not match.
- **Signage:** a missing, covered or contradictory sign.
- **Speed camera:** a device without valid verification or a misapplied margin of error (see [speeding fine](/en/guides/speeding-fine-portugal)).
- **Circumstances:** a medical emergency or another situation explaining the conduct.
- **Limitation:** if too much time has passed (see [limitation period for fines](/en/guides/traffic-fine-limitation-period-portugal)).

## After the defence
- The authority decides: dismisses the case, keeps the fine or imposes a fine and a driving ban.
- If you disagree, you can appeal to court (see [appealing in court](/en/guides/appealing-a-traffic-fine-in-court-portugal)).

## Points of care
- Pay a deposit if you want to defend without the risk of higher costs (see [pay or contest](/en/guides/pay-or-contest-traffic-fine-portugal)).
- Keep proof that you filed the defence.

## When to speak to a lawyer
For serious and very serious offences, where the defence can avoid or reduce a driving ban. See the [Criminal Law](/en/services/criminal-law) practice area.$t$, $t$[{"q": "Can I contest a fine without a lawyer?", "a": "Yes. A written defence does not require a lawyer. But for serious and very serious offences, a well-argued defence can make the difference between losing your licence for months or not."}, {"q": "How long does a reply to the defence take?", "a": "It varies widely. A decision can take months. Meanwhile, keep the documents and watch for notifications."}]$t$::jsonb),
  ($t$multa-de-velocidade-radar$t$, 'en', $t$speeding-fine-portugal$t$, $t$Speeding fine$t$, $t$Speeding Fine in Portugal: Speed Cameras, Bans and Contesting$t$, $t$Speeding fines in Portugal: fixed and mobile cameras, minor, serious and very serious levels, margin of error, driving ban, licence points and your defence.$t$, $t$Guide · Traffic and Driving Licences$t$, $t$Speeding fines from speed cameras in Portugal$t$, $t$Speeding is the most common traffic offence in Portugal. How serious it is depends on how far the limit was exceeded and on the type of road: it can be minor, serious or very serious, and only the last two bring a driving ban and loss of points. Speed cameras must be approved and verified, and a margin of error is deducted from the measured speed. When there are doubts about the device or the driver, the fine can be contested.$t$, $t$## Seriousness
- The level depends on how many km/h over the limit and whether the road is inside or outside built-up areas, or a motorway.
- **Minor:** fine only.
- **Serious or very serious:** fine, driving ban and loss of 2 or 4 points (see [driving licence points](/en/guides/driving-licence-points-portugal)).

## The speed camera
- Devices must be approved and have valid metrological verification.
- A margin of error is deducted from the measured speed before the excess is calculated.
- You can ask for the photo and the camera’s verification data in the case.

## Fixed and average-speed cameras
For cameras where the driver is not stopped, the notice is posted to the vehicle owner, who must identify the driver (see [identifying the driver](/en/guides/identifying-the-driver-portugal)).

## How to respond
- Minor offence, no doubts: paying the minimum is often the sensible choice.
- Serious or very serious offence: consider a defence before paying (see [pay or contest](/en/guides/pay-or-contest-traffic-fine-portugal)).
- Arguments: camera verification, margin of error, identification of the vehicle or driver, signage of the limit (see [how to contest](/en/guides/how-to-contest-a-traffic-fine-portugal)).

## Driving ban
For serious offences, the ban can in some cases be suspended. See [driving ban](/en/guides/driving-ban-portugal).$t$, $t$[{"q": "Can I see the speed camera photo?", "a": "Yes. In the case, you can ask for the photo, the measurement data and information on the device’s verification."}, {"q": "The speeding fine came addressed to my company. Who pays?", "a": "The company, as owner, must identify who was driving within the deadline. If it does not, the company itself may be held responsible."}]$t$::jsonb),
  ($t$identificar-o-condutor$t$, 'en', $t$identifying-the-driver-portugal$t$, $t$Identifying the driver$t$, $t$Fine Sent to the Car Owner in Portugal: Identifying the Driver$t$, $t$What to do when a fine reaches the owner but someone else was driving: family car, company car, rental car, the 15 working-day deadline and consequences.$t$, $t$Guide · Traffic and Driving Licences$t$, $t$Identifying the driver: when the fine is addressed to someone else$t$, $t$When an offence is recorded without the driver being stopped, for example by a speed camera, the notice goes to the vehicle owner or the lessee. If you were not driving, you must identify the driver, usually within 15 working days. If you do not, the owner may be held responsible for the offence, including the driving ban and points.$t$, $t$## Who must identify the driver
- The vehicle owner.
- The company, for company cars.
- The rental or leasing company, which normally identifies the customer (see [fines and rental cars](/en/guides/traffic-fines-for-foreigners-portugal)).

## How to identify
- Using the form or channel shown on the notice.
- With the driver’s name, address and driving licence number.
- Within the deadline shown, usually 15 working days.

## If you do not identify
- The owner may be treated as responsible for the offence.
- For serious and very serious offences, that can mean a driving ban and loss of points for someone who was not even at the wheel.
- Companies that do not identify the driver may also face fines of their own.

## Points of care
- Falsely naming someone else as driver can be a crime.
- If you do not know who was driving, say so in your reply and explain why.

## Next
The identified driver is notified and gets their own deadlines to pay or contest. See [traffic fine: what to do](/en/guides/traffic-fine-in-portugal-what-to-do).$t$, $t$[{"q": "The fine came to me, but my son was driving. What should I do?", "a": "Identify your son as the driver within the deadline on the notice, with his name, address and licence number. He will be notified and get his own deadlines."}, {"q": "Does a company have to say who was driving its car?", "a": "Yes. If it does not identify the driver, the company may be held responsible for the offence and face fines of its own."}]$t$::jsonb),
  ($t$inibicao-de-conduzir$t$, 'en', $t$driving-ban-portugal$t$, $t$Driving ban$t$, $t$Driving Ban in Portugal: Length, Suspension and Serving It$t$, $t$What a driving ban is in Portugal: serious and very serious offences, length, when it can be suspended, handing in the licence and driving while banned.$t$, $t$Guide · Traffic and Driving Licences$t$, $t$Driving ban: how long it lasts and whether it can be avoided$t$, $t$A driving ban (inibição de conduzir) is the additional penalty for serious and very serious traffic offences in Portugal: for a period, the driver may not drive. For serious offences it ranges from 1 month to 1 year; for very serious ones, from 2 months to 2 years. In some cases, especially for serious offences and drivers with no recent offences, the ban can be suspended. Driving while banned is a crime.$t$, $t$## Length
- **Serious offence:** 1 month to 1 year.
- **Very serious offence:** 2 months to 2 years.
- The actual length depends on the seriousness, the fault and the driver’s record.

## Suspension
- The ban can be suspended in some cases, subject to conditions such as a good-conduct bond or attending training.
- It is easier for serious offences and for drivers with no recent offences.
- Some offences, such as certain alcohol offences, have stricter rules.
- The request for suspension should be made in the defence (see [how to contest](/en/guides/how-to-contest-a-traffic-fine-portugal)).

## Serving the ban
- The licence is handed in within the deadline set in the decision.
- The ban starts counting from when it is handed in.
- Failing to hand in the licence can have its own consequences.

## Driving while banned
It is the crime of disobedience and may lead to a new ban and loss of points.

## Points
The ban comes on top of the loss of points. See [driving licence points](/en/guides/driving-licence-points-portugal).

## When to speak to a lawyer
When you need your licence for work or already have few points. The defence and a request for suspension can make the difference. See [do I need a lawyer for a fine?](/en/guides/traffic-fine-lawyer-portugal).$t$, $t$[{"q": "I need my car for work. Can I avoid the ban?", "a": "You can ask for the ban to be suspended in your defence, especially for serious offences and if you have no recent offences. Your work need should be proven."}, {"q": "When does the ban start?", "a": "From the day you hand in your licence, within the deadline set in the decision."}]$t$::jsonb),
  ($t$carta-por-pontos$t$, 'en', $t$driving-licence-points-portugal$t$, $t$Driving licence points$t$, $t$Driving Licence Points in Portugal: Losing, Regaining and Revocation$t$, $t$How Portugal’s points-based driving licence works: 12 starting points, points lost per offence, training, exam, revocation and how to regain points.$t$, $t$Guide · Traffic and Driving Licences$t$, $t$Driving licence points: how they work and how to avoid revocation$t$, $t$Every Portuguese driving licence starts with 12 points. Serious offences take away 2 points, very serious ones 4 and road crimes 6, with specific rules for alcohol. With few points left, the driver must attend training and then retake the theory exam. At zero, the licence is revoked and a new one can only be obtained after two years. Three years without serious offences add 3 points.$t$, $t$## Losing points
- **Serious offence:** 2 points.
- **Very serious offence:** 4 points.
- **Road crime:** 6 points.
- **Alcohol:** 3 points for a serious offence and 5 for a very serious one (see [drink-driving](/en/guides/drink-driving-portugal)).
- Points are only deducted once the decision is final.

## Few points left
- **5 or 4 points:** compulsory road-safety training.
- **3 or fewer:** retake the theory exam.
- Failing to attend or failing the exam can lead to revocation.

## Revocation
- At zero points, the licence is revoked.
- A new licence can only be obtained after two years, going through the licensing process again.

## Regaining points
- Three years without serious or very serious offences or road crimes: 3 more points, up to 15.
- Voluntary training at renewal can add 1 more point.

## Checking your points
Points can be checked online on the official driving licence portal.

## Protecting your points
Every serious offence successfully contested avoids losing points. See [how to contest](/en/guides/how-to-contest-a-traffic-fine-portugal) and [appealing in court](/en/guides/appealing-a-traffic-fine-in-court-portugal).

## Foreign licences
For foreign licence holders, see [fines for foreigners and foreign licences](/en/guides/traffic-fines-for-foreigners-portugal).$t$, $t$[{"q": "How many points does a Portuguese driving licence have?", "a": "12 points to start with. It can reach 15 with the bonus for three years without serious offences, and 16 with voluntary training."}, {"q": "My licence was revoked for lack of points. When can I drive again?", "a": "After revocation, you can only obtain a new licence after two years, going through the licensing process again."}]$t$::jsonb),
  ($t$recurso-multa-tribunal$t$, 'en', $t$appealing-a-traffic-fine-in-court-portugal$t$, $t$Appealing a fine in court$t$, $t$Appealing a Traffic Fine in Court in Portugal$t$, $t$How to challenge a traffic fine decision in court in Portugal: deadline, where to file, what can change, the hearing and the effect on a driving ban.$t$, $t$Guide · Traffic and Driving Licences$t$, $t$Appealing a traffic fine in court$t$, $t$If the administrative authority upholds the fine or imposes a driving ban, you can challenge the decision in court. The appeal is usually filed with the authority that decided, which sends it to the court, within a short deadline stated in the decision. The judge can acquit, reduce the fine or the ban, or uphold the decision. While the appeal is pending, the decision is usually not enforced.$t$, $t$## When it makes sense
- When there are strong arguments the authority did not accept.
- When the driving ban has serious consequences, for example for work.
- When there are procedural errors or limitation applies (see [limitation period for fines](/en/guides/traffic-fine-limitation-period-portugal)).

## How it is done
- In writing, with the grounds and evidence.
- Filed with the authority that made the decision, within the deadline stated in the decision.
- The authority sends the case to court.

## In court
- The judge may decide on the file or hold a hearing with witnesses.
- The judge can acquit, change the fine or the ban, or uphold the decision.
- A further appeal is possible only in limited cases.

## Costs
There are court costs if you lose. Weighing the fine, the risk of a ban and the points helps you decide.

## See also
[How to contest a fine](/en/guides/how-to-contest-a-traffic-fine-portugal), [driving ban](/en/guides/driving-ban-portugal) and [how criminal proceedings work](/en/guides/criminal-proceedings-in-portugal), for cases that are crimes.$t$, $t$[{"q": "How long do I have to appeal a fine decision?", "a": "The deadline is short and stated in the decision itself. Count it from notification and do not leave it to the last day."}, {"q": "Can I keep driving while the appeal is pending?", "a": "As a rule, yes: the court appeal suspends enforcement of the decision until the court decides."}]$t$::jsonb),
  ($t$prescricao-de-multas-de-transito$t$, 'en', $t$traffic-fine-limitation-period-portugal$t$, $t$Limitation period for fines$t$, $t$Limitation Period for Traffic Fines in Portugal$t$, $t$When traffic fines in Portugal become time-barred: limitation of the case and the fine, what interrupts or suspends it and how to raise it.$t$, $t$Guide · Traffic and Driving Licences$t$, $t$Limitation period for traffic fines$t$, $t$A Portuguese road-traffic offence case cannot drag on forever: as a rule, it becomes time-barred two years after the offence, with interruptions and suspensions provided by law, such as notifying the person charged or the decision. A fine already imposed also becomes time-barred if not collected in time. Limitation must be checked case by case and raised in the defence or appeal.$t$, $t$## Periods
- **The case:** as a rule, two years from the offence, with interruptions and suspensions.
- **A fine and additional penalty already decided:** become time-barred if not enforced within the legal period.

## What interrupts or suspends it
- Notifying the person charged and other steps in the case.
- The administrative authority’s decision.
- An appeal to court.
- Even with interruptions, there is a maximum overall limit.

## How to raise it
- In the written defence or the appeal, with the case dates (see [how to contest](/en/guides/how-to-contest-a-traffic-fine-portugal)).
- The authority or court must declare limitation when it applies.

## Be careful
A payment closes the matter: you cannot ask for a refund later by raising limitation.

## See also
[Appealing in court](/en/guides/appealing-a-traffic-fine-in-court-portugal) and, for other debts, [limitation periods](/en/guides/limitation-periods-portugal).$t$, $t$[{"q": "Can a fine from three years ago still be collected?", "a": "It depends on the case dates. As a rule, the case becomes time-barred two years after the offence, but there are interruptions and suspensions. Check the notice and the dates before paying."}, {"q": "Is limitation applied automatically?", "a": "It should be declared by the authority or the court, but it is wise to raise it expressly in your defence or appeal."}]$t$::jsonb),
  ($t$multas-estrangeiros-e-carta-estrangeira$t$, 'en', $t$traffic-fines-for-foreigners-portugal$t$, $t$Fines for foreigners$t$, $t$Traffic Fines for Foreigners, Rental Cars and Foreign Licences$t$, $t$Traffic fines in Portugal for tourists and foreign residents: paying at the roadside, rental cars, fines sent to other EU countries and exchanging a foreign licence.$t$, $t$Guide · Traffic and Driving Licences$t$, $t$Fines for foreigners, rental cars and foreign licences in Portugal$t$, $t$Tourists and foreign residents are subject to the same traffic rules in Portugal. Non-residents stopped on the road may have to pay the fine or a deposit on the spot. With rental cars, the rental company identifies the customer and the fine follows them, even after they have returned home. Anyone who becomes resident in Portugal with a foreign licence must meet deadlines to keep driving or to exchange it.$t$, $t$## Roadside checks
- Non-resident drivers may have to pay the fine or a deposit on the spot.
- If they do not, documents or the vehicle may be held until payment.
- A deposit does not prevent a defence.

## Rental cars
- The rental company identifies the customer as the driver.
- The company may charge an administrative fee for this, as set out in the contract.
- The notice is sent to the customer’s address, including abroad (see [identifying the driver](/en/guides/identifying-the-driver-portugal)).

## Fines sent to other countries
Within the European Union, authorities exchange vehicle data to notify and collect certain offences, such as speeding or alcohol.

## Residents with a foreign licence
- **EU licences:** recognised in Portugal; your address should be registered with the IMT (the transport authority).
- **Other countries:** the rules depend on the country and its agreements with Portugal. There are deadlines to keep driving and to apply for an exchange. Check with the IMT as soon as you become resident.
- Driving on a licence no longer valid in Portugal is the same as driving without a licence.

## See also
[Accident in a rental or foreign car](/en/guides/accident-in-rental-or-foreign-car-portugal) and [drink-driving](/en/guides/drink-driving-portugal). We advise in Portuguese, English and French.$t$, $t$[{"q": "I received a fine at home months after a holiday in the Algarve. Is it genuine?", "a": "It may be. The rental company identifies the customer and the notice can arrive months later. Check the offence details and the deadline, and respond within it."}, {"q": "I live in the Algarve with a non-EU licence. Can I keep driving?", "a": "For a period and under certain conditions, yes, but there are deadlines to apply for an exchange. The rules vary by country. Check with the IMT as soon as you become resident."}]$t$::jsonb),
  ($t$advogado-multas-de-transito$t$, 'en', $t$traffic-fine-lawyer-portugal$t$, $t$Do I need a lawyer for a fine?$t$, $t$Do I Need a Lawyer to Contest a Traffic Fine in Portugal?$t$, $t$When a lawyer pays off for a traffic fine in Portugal: serious and very serious offences, driving bans, few points left, court appeals and professional drivers.$t$, $t$Guide · Traffic and Driving Licences$t$, $t$Do I need a lawyer to contest a traffic fine?$t$, $t$For most minor fines in Portugal, no: paying the minimum or filing a simple defence is usually enough. A lawyer pays off when your licence is at stake: serious and very serious offences with a driving ban and loss of points, drivers with few points left, professional drivers and court appeals. In those cases, the defence can avoid or reduce months without driving.$t$, $t$## When it pays off
- Serious and very serious offences, with the risk of a [driving ban](/en/guides/driving-ban-portugal).
- Drivers with few points, close to training, the exam or revocation (see [driving licence points](/en/guides/driving-licence-points-portugal)).
- Professional drivers and anyone who needs their car for work.
- [Court appeals](/en/guides/appealing-a-traffic-fine-in-court-portugal).
- Cases that are crimes, such as alcohol above 1.2 g/l (see [drink-driving](/en/guides/drink-driving-portugal)).

## What a lawyer does
- Reviews the notice, deadlines and evidence, including the speed camera.
- Decides between paying, depositing or contesting (see [pay or contest](/en/guides/pay-or-contest-traffic-fine-portugal)).
- Prepares the defence and the request to suspend the ban.
- Checks limitation and procedural errors.
- Represents you in court.

## Fees
These depend on the seriousness and on whether there is a court appeal. After the first consultation, we send a clear fee proposal before starting.

## When to contact us
As soon as you receive the notice: the 15 working-day deadline is short. We advise in Portuguese, English and French, in person in Albufeira or by video call. See [traffic fine: what to do](/en/guides/traffic-fine-in-portugal-what-to-do) and the [Criminal Law](/en/services/criminal-law) practice area.$t$, $t$[{"q": "Is it worth paying a lawyer over a fine?", "a": "For a minor fine, usually not. When months of driving ban or losing your licence are at stake, a defence usually pays off."}, {"q": "Do you help foreigners with fines in Portugal?", "a": "Yes. We assist tourists and foreign residents, in Portuguese, English and French, including from abroad through a power of attorney."}]$t$::jsonb),
  ($t$multa-de-transito-o-que-fazer$t$, 'fr', $t$amende-routiere-au-portugal-que-faire$t$, $t$Amende routière : que faire$t$, $t$Amende routière au Portugal : que faire et dans quel délai$t$, $t$Que faire après une amende routière au Portugal : lire l’avis, le délai de 15 jours ouvrables, payer, consigner, contester, désigner le conducteur et les points.$t$, $t$Guide · Circulation et permis de conduire$t$, $t$Amende routière au Portugal : que faire$t$, $t$Au Portugal, une infraction routière est une contravention administrative (contraordenação), généralement traitée par l’Autorité nationale de sécurité routière (ANSR). Après la notification, vous disposez en règle générale de 15 jours ouvrables pour choisir : payer l’amende minimale, consigner le montant et contester, ou présenter une défense. Si vous ne conduisiez pas, vous devez désigner le conducteur dans le même délai. Pour les infractions graves et très graves, l’enjeu dépasse l’amende : suspension du permis et perte de points.$t$, $t$## 1. Lire attentivement l’avis
- L’infraction, la date, le lieu et l’article de loi.
- Si elle est légère, grave ou très grave : cela détermine la suspension du permis et la perte de points.
- Le montant de l’amende et le délai pour répondre.

## 2. Vos options, dans le délai
- **Payer l’amende minimale :** règle la question de l’amende mais, en principe, revient à reconnaître l’infraction (voir [payer ou contester](/fr/guides/payer-ou-contester-une-amende-au-portugal)).
- **Consigner le montant et présenter une défense :** la défense reste possible.
- **Présenter une défense écrite :** avec arguments et preuves (voir [comment contester une amende](/fr/guides/contester-une-amende-routiere-au-portugal)).
- **Désigner le conducteur**, si ce n’était pas vous (voir [désigner le conducteur](/fr/guides/designer-le-conducteur-au-portugal)).

## 3. La suite possible
- La décision de l’ANSR, qui peut infliger l’amende et une [suspension du permis](/fr/guides/suspension-du-permis-au-portugal).
- La perte de points (voir [permis à points](/fr/guides/permis-a-points-au-portugal)).
- Un recours devant le tribunal, si vous contestez la décision (voir [recours devant le tribunal](/fr/guides/recours-amende-tribunal-au-portugal)).

## Cas fréquents
- [Excès de vitesse et radars](/fr/guides/exces-de-vitesse-radar-au-portugal).
- [Amendes pour étrangers, voitures de location et permis étrangers](/fr/guides/amendes-routieres-pour-etrangers-au-portugal).
- Au-delà de 1,2 g/l, l’alcool au volant est un délit et non une amende (voir [alcool au volant](/fr/guides/alcool-au-volant-au-portugal)).

## Quand consulter un avocat
Pour les infractions graves et très graves, ou quand il vous reste peu de points. Voir [faut-il un avocat pour une amende ?](/fr/guides/avocat-amendes-routieres-au-portugal) et le domaine [Droit pénal](/fr/services/droit-penal).$t$, $t$[{"q": "De combien de temps je dispose pour répondre à une amende au Portugal ?", "a": "En règle générale, 15 jours ouvrables à compter de la notification, pour payer, consigner, présenter une défense ou désigner le conducteur. Le délai figure sur l’avis."}, {"q": "Que se passe-t-il si je ne fais rien ?", "a": "La procédure continue sans votre défense et l’ANSR décide, avec l’amende, les frais et, pour les infractions graves et très graves, une suspension du permis et une perte de points."}]$t$::jsonb),
  ($t$multa-pagar-ou-contestar$t$, 'fr', $t$payer-ou-contester-une-amende-au-portugal$t$, $t$Payer ou contester l’amende$t$, $t$Payer ou contester une amende routière au Portugal$t$, $t$Payer le minimum, consigner ou contester une amende routière au Portugal : ce que signifie chaque option, délais, frais et effet sur la suspension du permis.$t$, $t$Guide · Circulation et permis de conduire$t$, $t$Payer ou contester l’amende routière ?$t$, $t$Payer l’amende minimale dans le délai est la façon la plus rapide et la moins chère de clore une infraction légère au Portugal. Mais, en principe, le paiement volontaire revient à reconnaître l’infraction. Pour contester, mieux vaut consigner le montant, ce qui garde la défense ouverte, et présenter la défense dans le délai. Pour les infractions graves et très graves, la décision compte davantage pour la suspension du permis et les points que pour l’amende.$t$, $t$## Paiement volontaire
- Vous payez l’amende minimale, sans frais, si c’est dans le délai.
- En principe, vous reconnaissez l’infraction et ne pouvez pas récupérer la somme ensuite.
- Pour les infractions graves et très graves, vous pouvez encore, dans certaines limites, contester la gravité et la sanction accessoire (la suspension du permis). Vérifiez avant de payer.

## Consignation
- Vous déposez le montant de l’amende sans l’accepter comme paiement.
- Vous gardez le droit de présenter une défense dans le délai.
- Sans défense, la consignation vaut paiement.

## Défense sans payer
Vous pouvez présenter une défense sans payer ni consigner. Si elle n’est pas retenue, l’amende peut être fixée au-dessus du minimum et des frais s’ajoutent.

## Comment décider
- **Infraction légère, faits incontestables :** payer est en général raisonnable.
- **Infraction grave ou très grave :** évaluez d’abord le risque de suspension et de perte de points (voir [suspension du permis](/fr/guides/suspension-du-permis-au-portugal) et [permis à points](/fr/guides/permis-a-points-au-portugal)).
- **Erreurs dans l’avis, doutes sur les preuves ou le conducteur :** contester peut valoir la peine (voir [comment contester](/fr/guides/contester-une-amende-routiere-au-portugal)).

## Délais
En règle générale, 15 jours ouvrables à compter de la notification. Payer après le délai ajoute des frais.$t$, $t$[{"q": "Si je paie l’amende, je perds le droit de la contester ?", "a": "En principe oui, quant à l’infraction. Pour contester, consignez le montant au lieu de payer. Pour les infractions graves et très graves, la loi permet encore, dans certaines limites, de contester la sanction accessoire."}, {"q": "Contester une amende peut-il coûter plus cher ?", "a": "Oui : si la défense n’est pas retenue, l’amende peut dépasser le minimum et des frais s’ajoutent. Contester vaut donc la peine quand il y a des arguments concrets."}]$t$::jsonb),
  ($t$contestar-multa-de-transito$t$, 'fr', $t$contester-une-amende-routiere-au-portugal$t$, $t$Contester une amende$t$, $t$Contester une amende routière au Portugal : la défense écrite$t$, $t$Comment présenter une défense contre une amende routière au Portugal : délai, contenu, preuves, arguments qui fonctionnent et suite de la procédure.$t$, $t$Guide · Circulation et permis de conduire$t$, $t$Comment contester une amende routière au Portugal$t$, $t$La défense se présente par écrit, généralement dans les 15 jours ouvrables, auprès de l’organisme indiqué sur l’avis. Elle doit exposer votre version des faits, joindre des preuves et, le cas échéant, relever les erreurs du procès-verbal. Les arguments génériques fonctionnent rarement. Ceux qui pèsent sont concrets : qui conduisait, une erreur d’identification du véhicule ou du lieu, une signalisation absente, un problème de radar ou une urgence.$t$, $t$## Ce qu’il faut indiquer
- La référence de la procédure (numéro du procès-verbal) et la personne mise en cause.
- Votre version des faits, claire et ordonnée.
- Les preuves : photos, documents, témoins, traces GPS, reçus, preuve que vous étiez ailleurs.
- Votre demande : classement, requalification en infraction moins grave, dispense ou sursis de la suspension.

## Arguments qui ont du poids
- **Vous ne conduisiez pas :** désignez le conducteur dans le délai (voir [désigner le conducteur](/fr/guides/designer-le-conducteur-au-portugal)).
- **Erreurs dans le procès-verbal :** immatriculation, lieu, date ou description qui ne correspondent pas.
- **Signalisation :** panneau absent, masqué ou contradictoire.
- **Radar :** appareil sans vérification valide ou marge d’erreur mal appliquée (voir [excès de vitesse](/fr/guides/exces-de-vitesse-radar-au-portugal)).
- **Circonstances :** urgence médicale ou autre situation qui explique le comportement.
- **Prescription :** si trop de temps s’est écoulé (voir [prescription des amendes](/fr/guides/prescription-des-amendes-routieres-au-portugal)).

## Après la défense
- L’autorité décide : classe l’affaire, maintient l’amende ou inflige amende et suspension du permis.
- En cas de désaccord, vous pouvez saisir le tribunal (voir [recours devant le tribunal](/fr/guides/recours-amende-tribunal-au-portugal)).

## Points d’attention
- Consignez le montant pour vous défendre sans risque de frais plus élevés (voir [payer ou contester](/fr/guides/payer-ou-contester-une-amende-au-portugal)).
- Conservez la preuve du dépôt de la défense.

## Quand consulter un avocat
Pour les infractions graves et très graves, où la défense peut éviter ou réduire une suspension du permis. Voir le domaine [Droit pénal](/fr/services/droit-penal).$t$, $t$[{"q": "Puis-je contester une amende sans avocat ?", "a": "Oui. La défense écrite n’exige pas d’avocat. Mais pour les infractions graves et très graves, une défense bien argumentée peut faire la différence entre des mois sans permis ou pas."}, {"q": "Combien de temps faut-il pour une réponse ?", "a": "Cela varie beaucoup. La décision peut prendre des mois. En attendant, conservez les documents et surveillez les notifications."}]$t$::jsonb),
  ($t$multa-de-velocidade-radar$t$, 'fr', $t$exces-de-vitesse-radar-au-portugal$t$, $t$Excès de vitesse$t$, $t$Excès de vitesse au Portugal : radars, suspension et contestation$t$, $t$Amendes pour excès de vitesse au Portugal : radars fixes et mobiles, infractions légères, graves et très graves, marge d’erreur, suspension, points et défense.$t$, $t$Guide · Circulation et permis de conduire$t$, $t$Excès de vitesse et radars au Portugal$t$, $t$L’excès de vitesse est l’infraction routière la plus fréquente au Portugal. Sa gravité dépend du dépassement de la limite et du type de route : elle peut être légère, grave ou très grave, et seules les deux dernières entraînent suspension du permis et perte de points. Les radars doivent être homologués et vérifiés, et une marge d’erreur est déduite de la vitesse mesurée. En cas de doute sur l’appareil ou le conducteur, l’amende peut être contestée.$t$, $t$## Gravité
- Le niveau dépend du nombre de km/h au-dessus de la limite et du type de route : agglomération, hors agglomération ou autoroute.
- **Légère :** amende seulement.
- **Grave ou très grave :** amende, suspension du permis et perte de 2 ou 4 points (voir [permis à points](/fr/guides/permis-a-points-au-portugal)).

## Le radar
- Les appareils doivent être homologués et avoir une vérification métrologique valide.
- Une marge d’erreur est déduite de la vitesse mesurée avant de calculer l’excès.
- Vous pouvez demander la photo et les données de vérification du radar dans la procédure.

## Radars fixes et radars tronçons
Quand le conducteur n’est pas arrêté, l’avis est envoyé au propriétaire du véhicule, qui doit désigner le conducteur (voir [désigner le conducteur](/fr/guides/designer-le-conducteur-au-portugal)).

## Comment réagir
- Infraction légère, sans doute : payer le minimum est souvent raisonnable.
- Infraction grave ou très grave : envisagez une défense avant de payer (voir [payer ou contester](/fr/guides/payer-ou-contester-une-amende-au-portugal)).
- Arguments : vérification du radar, marge d’erreur, identification du véhicule ou du conducteur, signalisation de la limite (voir [comment contester](/fr/guides/contester-une-amende-routiere-au-portugal)).

## Suspension du permis
Pour les infractions graves, la suspension peut dans certains cas être assortie d’un sursis. Voir [suspension du permis](/fr/guides/suspension-du-permis-au-portugal).$t$, $t$[{"q": "Puis-je voir la photo du radar ?", "a": "Oui. Dans la procédure, vous pouvez demander la photo, les données de mesure et les informations sur la vérification de l’appareil."}, {"q": "L’amende pour excès de vitesse est adressée à ma société. Qui paie ?", "a": "La société, en tant que propriétaire, doit désigner le conducteur dans le délai. À défaut, elle peut être tenue pour responsable."}]$t$::jsonb),
  ($t$identificar-o-condutor$t$, 'fr', $t$designer-le-conducteur-au-portugal$t$, $t$Désigner le conducteur$t$, $t$Amende adressée au propriétaire au Portugal : désigner le conducteur$t$, $t$Que faire quand l’amende arrive au propriétaire mais qu’un autre conduisait : voiture familiale, de société ou de location, délai de 15 jours ouvrables et conséquences.$t$, $t$Guide · Circulation et permis de conduire$t$, $t$Désigner le conducteur : quand l’amende est adressée à quelqu’un d’autre$t$, $t$Quand une infraction est constatée sans que le conducteur soit arrêté, par exemple par un radar, l’avis est envoyé au propriétaire du véhicule ou au locataire. Si vous ne conduisiez pas, vous devez désigner le conducteur, en général dans les 15 jours ouvrables. À défaut, le propriétaire peut être tenu responsable de l’infraction, y compris de la suspension du permis et des points.$t$, $t$## Qui doit désigner le conducteur
- Le propriétaire du véhicule.
- La société, pour les voitures de société.
- Le loueur ou la société de leasing, qui désigne normalement le client (voir [amendes et voitures de location](/fr/guides/amendes-routieres-pour-etrangers-au-portugal)).

## Comment désigner
- Par le formulaire ou le canal indiqué sur l’avis.
- Avec le nom, l’adresse et le numéro de permis du conducteur.
- Dans le délai indiqué, en général 15 jours ouvrables.

## À défaut de désignation
- Le propriétaire peut être considéré comme responsable de l’infraction.
- Pour les infractions graves et très graves, cela peut signifier une suspension du permis et une perte de points pour quelqu’un qui n’était pas au volant.
- Les sociétés qui ne désignent pas le conducteur peuvent aussi encourir leur propre amende.

## Points d’attention
- Désigner faussement une autre personne peut constituer un délit.
- Si vous ne savez pas qui conduisait, dites-le dans votre réponse et expliquez pourquoi.

## La suite
Le conducteur désigné est notifié et dispose de ses propres délais pour payer ou contester. Voir [amende routière : que faire](/fr/guides/amende-routiere-au-portugal-que-faire).$t$, $t$[{"q": "L’amende m’est adressée, mais c’est mon fils qui conduisait. Que faire ?", "a": "Désignez votre fils comme conducteur dans le délai indiqué sur l’avis, avec son nom, son adresse et son numéro de permis. Il sera notifié et aura ses propres délais."}, {"q": "Une société doit-elle dire qui conduisait sa voiture ?", "a": "Oui. À défaut de désignation, la société peut être tenue responsable de l’infraction et encourir sa propre amende."}]$t$::jsonb),
  ($t$inibicao-de-conduzir$t$, 'fr', $t$suspension-du-permis-au-portugal$t$, $t$Suspension du permis$t$, $t$Suspension du permis au Portugal : durée, sursis et exécution$t$, $t$La suspension du permis au Portugal : infractions graves et très graves, durée, quand un sursis est possible, remise du permis et conduite pendant la suspension.$t$, $t$Guide · Circulation et permis de conduire$t$, $t$Suspension du permis : durée et moyens de l’éviter$t$, $t$L’interdiction de conduire (inibição de conduzir) est la sanction accessoire des infractions routières graves et très graves au Portugal : pendant une période, le conducteur ne peut pas conduire. Pour les infractions graves, elle va de 1 mois à 1 an ; pour les très graves, de 2 mois à 2 ans. Dans certains cas, surtout pour les infractions graves et les conducteurs sans infraction récente, elle peut être assortie d’un sursis. Conduire pendant la suspension est un délit.$t$, $t$## Durée
- **Infraction grave :** 1 mois à 1 an.
- **Infraction très grave :** 2 mois à 2 ans.
- La durée concrète dépend de la gravité, de la faute et des antécédents du conducteur.

## Sursis
- La suspension peut être assortie d’un sursis dans certains cas, sous conditions comme une caution de bonne conduite ou une formation.
- C’est plus facile pour les infractions graves et pour les conducteurs sans infraction récente.
- Certaines infractions, comme certaines infractions liées à l’alcool, obéissent à des règles plus strictes.
- La demande de sursis doit figurer dans la défense (voir [comment contester](/fr/guides/contester-une-amende-routiere-au-portugal)).

## Exécution
- Le permis est remis dans le délai fixé par la décision.
- La suspension court à partir de la remise.
- Ne pas remettre le permis peut avoir ses propres conséquences.

## Conduire pendant la suspension
C’est un délit de désobéissance, qui peut entraîner une nouvelle interdiction et une perte de points.

## Points
La suspension s’ajoute à la perte de points. Voir [permis à points](/fr/guides/permis-a-points-au-portugal).

## Quand consulter un avocat
Quand vous avez besoin du permis pour travailler ou qu’il vous reste peu de points. La défense et la demande de sursis peuvent faire la différence. Voir [faut-il un avocat pour une amende ?](/fr/guides/avocat-amendes-routieres-au-portugal).$t$, $t$[{"q": "J’ai besoin de ma voiture pour travailler. Puis-je éviter la suspension ?", "a": "Vous pouvez demander un sursis dans votre défense, surtout pour les infractions graves et sans infraction récente. Le besoin professionnel doit être prouvé."}, {"q": "Quand la suspension commence-t-elle ?", "a": "Le jour où vous remettez votre permis, dans le délai fixé par la décision."}]$t$::jsonb),
  ($t$carta-por-pontos$t$, 'fr', $t$permis-a-points-au-portugal$t$, $t$Permis à points$t$, $t$Permis à points au Portugal : perte, récupération et retrait$t$, $t$Le permis à points au Portugal : 12 points au départ, points perdus par infraction, formation, examen, retrait du permis et comment récupérer des points.$t$, $t$Guide · Circulation et permis de conduire$t$, $t$Permis à points : fonctionnement et comment éviter le retrait$t$, $t$Tout permis portugais commence avec 12 points. Les infractions graves retirent 2 points, les très graves 4 et les délits routiers 6, avec des règles propres à l’alcool. Avec peu de points, le conducteur doit suivre une formation puis repasser l’examen théorique. À zéro, le permis est retiré et un nouveau ne peut être obtenu qu’après deux ans. Trois ans sans infraction grave rapportent 3 points.$t$, $t$## Perte de points
- **Infraction grave :** 2 points.
- **Infraction très grave :** 4 points.
- **Délit routier :** 6 points.
- **Alcool :** 3 points pour une infraction grave et 5 pour une très grave (voir [alcool au volant](/fr/guides/alcool-au-volant-au-portugal)).
- Les points ne sont retirés qu’une fois la décision définitive.

## Peu de points
- **5 ou 4 points :** formation obligatoire à la sécurité routière.
- **3 points ou moins :** repasser l’examen théorique.
- Ne pas suivre la formation ou échouer à l’examen peut entraîner le retrait.

## Retrait du permis
- À zéro point, le permis est retiré.
- Un nouveau permis ne peut être obtenu qu’après deux ans, en repassant le processus d’obtention.

## Récupérer des points
- Trois ans sans infraction grave ou très grave ni délit routier : 3 points de plus, jusqu’à 15.
- Une formation volontaire au renouvellement peut ajouter 1 point.

## Consulter ses points
Les points se consultent en ligne sur le portail officiel du permis de conduire.

## Protéger ses points
Chaque infraction grave contestée avec succès évite une perte de points. Voir [comment contester](/fr/guides/contester-une-amende-routiere-au-portugal) et [recours devant le tribunal](/fr/guides/recours-amende-tribunal-au-portugal).

## Permis étrangers
Pour les titulaires d’un permis étranger, voir [amendes pour étrangers et permis étrangers](/fr/guides/amendes-routieres-pour-etrangers-au-portugal).$t$, $t$[{"q": "Combien de points a un permis portugais ?", "a": "12 points au départ. Il peut atteindre 15 avec le bonus de trois ans sans infraction grave, et 16 avec une formation volontaire."}, {"q": "Mon permis a été retiré faute de points. Quand puis-je reconduire ?", "a": "Après le retrait, un nouveau permis ne peut être obtenu qu’après deux ans, en repassant le processus d’obtention."}]$t$::jsonb),
  ($t$recurso-multa-tribunal$t$, 'fr', $t$recours-amende-tribunal-au-portugal$t$, $t$Recours devant le tribunal$t$, $t$Recours contre une amende routière devant le tribunal au Portugal$t$, $t$Contester devant le tribunal une décision d’amende routière au Portugal : délai, où le déposer, ce qui peut changer, l’audience et l’effet sur la suspension du permis.$t$, $t$Guide · Circulation et permis de conduire$t$, $t$Recours contre une amende routière devant le tribunal$t$, $t$Si l’autorité administrative maintient l’amende ou inflige une suspension du permis, vous pouvez contester la décision devant le tribunal. Le recours est généralement déposé auprès de l’autorité qui a décidé, qui le transmet au tribunal, dans un délai court indiqué dans la décision. Le juge peut acquitter, réduire l’amende ou la suspension, ou confirmer la décision. Pendant le recours, la décision n’est en principe pas exécutée.$t$, $t$## Quand c’est utile
- Quand il y a des arguments solides que l’autorité n’a pas retenus.
- Quand la suspension du permis a des conséquences lourdes, par exemple pour le travail.
- Quand il y a des vices de procédure ou une prescription (voir [prescription des amendes](/fr/guides/prescription-des-amendes-routieres-au-portugal)).

## Comment procéder
- Par écrit, avec les motifs et les preuves.
- Auprès de l’autorité qui a rendu la décision, dans le délai qui y est indiqué.
- L’autorité transmet le dossier au tribunal.

## Au tribunal
- Le juge peut statuer sur dossier ou tenir une audience avec témoins.
- Il peut acquitter, modifier l’amende ou la suspension, ou confirmer la décision.
- Un nouveau recours n’est possible que dans des cas limités.

## Frais
Des frais de justice s’appliquent en cas d’échec. Mettre en balance l’amende, le risque de suspension et les points aide à décider.

## Voir aussi
[Comment contester une amende](/fr/guides/contester-une-amende-routiere-au-portugal), [suspension du permis](/fr/guides/suspension-du-permis-au-portugal) et [la procédure pénale](/fr/guides/procedure-penale-au-portugal), pour les cas qui sont des délits.$t$, $t$[{"q": "De combien de temps je dispose pour former un recours ?", "a": "Le délai est court et indiqué dans la décision elle-même. Comptez-le à partir de la notification et n’attendez pas le dernier jour."}, {"q": "Puis-je continuer à conduire pendant le recours ?", "a": "En principe oui : le recours devant le tribunal suspend l’exécution de la décision jusqu’au jugement."}]$t$::jsonb),
  ($t$prescricao-de-multas-de-transito$t$, 'fr', $t$prescription-des-amendes-routieres-au-portugal$t$, $t$Prescription des amendes$t$, $t$Prescription des amendes routières au Portugal$t$, $t$Quand les amendes routières se prescrivent au Portugal : prescription de la procédure et de l’amende, ce qui l’interrompt ou la suspend et comment l’invoquer.$t$, $t$Guide · Circulation et permis de conduire$t$, $t$Prescription des amendes routières$t$, $t$Une procédure pour infraction routière au Portugal ne peut pas durer indéfiniment : en règle générale, elle se prescrit deux ans après l’infraction, avec les interruptions et suspensions prévues par la loi, comme la notification de la personne mise en cause ou la décision. Une amende déjà infligée se prescrit aussi si elle n’est pas recouvrée à temps. La prescription s’apprécie au cas par cas et doit être invoquée dans la défense ou le recours.$t$, $t$## Délais
- **La procédure :** en règle générale, deux ans à compter de l’infraction, avec interruptions et suspensions.
- **L’amende et la sanction accessoire déjà prononcées :** se prescrivent si elles ne sont pas exécutées dans le délai légal.

## Ce qui l’interrompt ou la suspend
- La notification de la personne mise en cause et d’autres actes de la procédure.
- La décision de l’autorité administrative.
- Le recours devant le tribunal.
- Même avec des interruptions, il existe un délai maximal global.

## Comment l’invoquer
- Dans la défense écrite ou le recours, avec les dates de la procédure (voir [comment contester](/fr/guides/contester-une-amende-routiere-au-portugal)).
- L’autorité ou le tribunal doit déclarer la prescription lorsqu’elle est acquise.

## Attention
Un paiement clôt l’affaire : on ne peut pas demander le remboursement ensuite en invoquant la prescription.

## Voir aussi
[Recours devant le tribunal](/fr/guides/recours-amende-tribunal-au-portugal) et, pour les autres dettes, [délais de prescription](/fr/guides/delais-de-prescription-au-portugal).$t$, $t$[{"q": "Une amende d’il y a trois ans peut-elle encore être réclamée ?", "a": "Cela dépend des dates de la procédure. En règle générale, la procédure se prescrit deux ans après l’infraction, mais il existe des interruptions et suspensions. Vérifiez l’avis et les dates avant de payer."}, {"q": "La prescription est-elle appliquée automatiquement ?", "a": "Elle doit être déclarée par l’autorité ou le tribunal, mais il est prudent de l’invoquer expressément dans la défense ou le recours."}]$t$::jsonb),
  ($t$multas-estrangeiros-e-carta-estrangeira$t$, 'fr', $t$amendes-routieres-pour-etrangers-au-portugal$t$, $t$Amendes pour étrangers$t$, $t$Amendes routières pour étrangers, location et permis étrangers$t$, $t$Amendes routières au Portugal pour touristes et résidents étrangers : paiement sur place, voitures de location, amendes envoyées dans l’UE et échange du permis.$t$, $t$Guide · Circulation et permis de conduire$t$, $t$Amendes pour étrangers, voitures de location et permis étrangers au Portugal$t$, $t$Les touristes et les résidents étrangers sont soumis aux mêmes règles de circulation au Portugal. Les non-résidents contrôlés sur la route peuvent devoir payer l’amende ou une consignation sur place. Pour les voitures de location, le loueur désigne le client et l’amende le suit, même après son retour chez lui. Qui devient résident au Portugal avec un permis étranger doit respecter des délais pour continuer à conduire ou pour l’échanger.$t$, $t$## Contrôles sur la route
- Les conducteurs non résidents peuvent devoir payer l’amende ou une consignation sur place.
- À défaut, les documents ou le véhicule peuvent être retenus jusqu’au paiement.
- La consignation n’empêche pas la défense.

## Voitures de location
- Le loueur désigne le client comme conducteur.
- Il peut facturer des frais de gestion, selon le contrat.
- L’avis est envoyé à l’adresse du client, y compris à l’étranger (voir [désigner le conducteur](/fr/guides/designer-le-conducteur-au-portugal)).

## Amendes envoyées dans d’autres pays
Dans l’Union européenne, les autorités échangent les données des véhicules pour notifier et recouvrer certaines infractions, comme l’excès de vitesse ou l’alcool.

## Résidents avec un permis étranger
- **Permis de l’UE :** reconnus au Portugal ; l’adresse doit être enregistrée auprès de l’IMT (l’autorité des transports).
- **Autres pays :** les règles dépendent du pays et de ses accords avec le Portugal. Il y a des délais pour continuer à conduire et demander l’échange. Renseignez-vous auprès de l’IMT dès que vous devenez résident.
- Conduire avec un permis qui n’est plus valable au Portugal équivaut à conduire sans permis.

## Voir aussi
[Accident avec une voiture de location ou étrangère](/fr/guides/accident-voiture-de-location-ou-etrangere-au-portugal) et [alcool au volant](/fr/guides/alcool-au-volant-au-portugal). Nous conseillons en portugais, en anglais et en français.$t$, $t$[{"q": "J’ai reçu une amende chez moi des mois après des vacances en Algarve. Est-elle authentique ?", "a": "C’est possible. Le loueur désigne le client et l’avis peut arriver des mois plus tard. Vérifiez les détails de l’infraction et le délai, et répondez dans ce délai."}, {"q": "Je vis en Algarve avec un permis hors UE. Puis-je continuer à conduire ?", "a": "Pendant une période et sous conditions, oui, mais il y a des délais pour demander l’échange. Les règles varient selon le pays. Renseignez-vous auprès de l’IMT dès que vous devenez résident."}]$t$::jsonb),
  ($t$advogado-multas-de-transito$t$, 'fr', $t$avocat-amendes-routieres-au-portugal$t$, $t$Faut-il un avocat pour une amende ?$t$, $t$Faut-il un avocat pour contester une amende routière au Portugal ?$t$, $t$Quand un avocat est utile pour une amende routière au Portugal : infractions graves, suspension du permis, peu de points, recours et conducteurs professionnels.$t$, $t$Guide · Circulation et permis de conduire$t$, $t$Faut-il un avocat pour contester une amende routière ?$t$, $t$Pour la plupart des amendes légères au Portugal, non : payer le minimum ou présenter une défense simple suffit en général. Un avocat est utile quand votre permis est en jeu : infractions graves et très graves avec suspension et perte de points, conducteurs avec peu de points, conducteurs professionnels et recours devant le tribunal. Dans ces cas, la défense peut éviter ou réduire des mois sans conduire.$t$, $t$## Quand c’est utile
- Infractions graves et très graves, avec risque de [suspension du permis](/fr/guides/suspension-du-permis-au-portugal).
- Conducteurs avec peu de points, proches de la formation, de l’examen ou du retrait (voir [permis à points](/fr/guides/permis-a-points-au-portugal)).
- Conducteurs professionnels et toute personne qui a besoin de sa voiture pour travailler.
- [Recours devant le tribunal](/fr/guides/recours-amende-tribunal-au-portugal).
- Les cas qui sont des délits, comme l’alcool au-delà de 1,2 g/l (voir [alcool au volant](/fr/guides/alcool-au-volant-au-portugal)).

## Ce que fait l’avocat
- Analyse l’avis, les délais et les preuves, y compris le radar.
- Choisit entre payer, consigner ou contester (voir [payer ou contester](/fr/guides/payer-ou-contester-une-amende-au-portugal)).
- Rédige la défense et la demande de sursis de la suspension.
- Vérifie la prescription et les vices de procédure.
- Vous représente devant le tribunal.

## Honoraires
Ils dépendent de la gravité et de l’existence d’un recours. Après la première consultation, nous envoyons une proposition d’honoraires claire avant de commencer.

## Quand nous contacter
Dès réception de l’avis : le délai de 15 jours ouvrables est court. Nous conseillons en portugais, en anglais et en français, au cabinet à Albufeira ou par visioconférence. Voir [amende routière : que faire](/fr/guides/amende-routiere-au-portugal-que-faire) et le domaine [Droit pénal](/fr/services/droit-penal).$t$, $t$[{"q": "Cela vaut-il la peine de payer un avocat pour une amende ?", "a": "Pour une amende légère, en général non. Quand des mois de suspension ou la perte du permis sont en jeu, une défense est en général rentable."}, {"q": "Aidez-vous les étrangers pour des amendes au Portugal ?", "a": "Oui. Nous assistons touristes et résidents étrangers, en portugais, en anglais et en français, y compris depuis l’étranger grâce à une procuration."}]$t$::jsonb)
) as t (pt_slug, lang, slug, nav_label, title, meta_description, eyebrow, h1, intro, body, faq)
join public.site_pages pt on pt.slug = t.pt_slug and pt.lang = 'pt' and pt.translation_of is null
where not exists (select 1 from public.site_pages x where x.translation_of = pt.id and x.lang = t.lang)
  and not exists (select 1 from public.site_pages x where x.lang = t.lang and x.slug = t.slug);
