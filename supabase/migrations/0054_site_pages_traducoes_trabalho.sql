-- Traduções EN e FR (rascunho) dos 16 guias de Direito do Trabalho (0053).
-- Cada tradução fica ligada à página portuguesa (translation_of) e herda o tipo, o tema, a cidade e a ordem.
-- Revistas e publicadas pela sócia em Backoffice → Páginas do site. Não altera traduções que já existam.
insert into public.site_pages (slug, kind, topic, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, status, sort, lang, translation_of)
select t.slug, pt.kind, pt.topic, pt.city, t.nav_label, t.title, t.meta_description, t.eyebrow, t.h1, t.intro, t.body, t.faq, 'rascunho', pt.sort, t.lang, pt.id
from (values
  ($t$fui-despedido-o-que-fazer$t$, 'en', $t$dismissed-in-portugal-what-to-do$t$, $t$Dismissed: what to do$t$, $t$Dismissed in Portugal: What to Do, Deadlines and Your Rights$t$, $t$What to do after being dismissed in Portugal: documents to keep, the 60-day deadline to challenge, compensation, final pay and unemployment benefit.$t$, $t$Guide · Employment Law$t$, $t$Dismissed in Portugal: what to do and by when$t$, $t$After a dismissal in Portugal, there is one deadline you must not miss: as a rule, the employee has 60 days to challenge the dismissal in court, counted from the notice or from the end of the contract. Before signing anything, it is worth understanding what type of dismissal it was, whether it followed the procedure the law requires and what you are owed: compensation, holidays, allowances and other final pay. This guide sets out the steps and links to the detailed answers.$t$, $t$## 1. Keep everything you received
- The dismissal letter or notice, the contract, payslips and messages exchanged with the company.
- If the dismissal was only verbal, note the date, who told you and who was present.

## 2. Do not sign without reading
A “termination agreement” or a statement that “nothing further is owed” can mean losing rights. Before signing, check what you are accepting.

## 3. Understand the type of dismissal
- **For just cause**, after a disciplinary procedure.
- **Collective, for redundancy of the post or for unsuitability**, with a right to compensation.
- **End of a fixed-term contract**, which also gives a right to compensation (see [fixed-term contracts](/en/guides/fixed-term-contract-portugal)).
- **During the probation period**, as a rule without compensation (see [probation period](/en/guides/probation-period-portugal)).

## 4. Deadlines
- Challenging the dismissal: as a rule, 60 days. See [unfair dismissal](/en/guides/unfair-dismissal-portugal).
- Claiming unpaid pay: one year from the day after the contract ends.

## 5. What you are owed
Compensation, where the law provides for it, and the final pay: untaken holidays, pro rata holidays and allowances, training hours and any unpaid salary. See [severance pay](/en/guides/severance-pay-portugal) and [final pay](/en/guides/final-pay-end-of-contract-portugal).

## 6. Unemployment benefit
Dismissal, the end of a fixed-term contract at the company’s initiative and [resigning with just cause](/en/guides/resigning-with-just-cause-portugal) count as involuntary unemployment. The company must issue the unemployment status declaration, and the claim is made to Social Security within 90 days.

## When to speak to a lawyer
As soon as you receive the notice, and always before signing an agreement. See [do I need an employment lawyer?](/en/guides/employment-lawyer-portugal) and the [Employment Law](/en/services/employment-law) practice area.$t$, $t$[{"q": "How long do I have to challenge a dismissal in Portugal?", "a": "As a rule, 60 days from the notice of dismissal or, if later, from the end of the contract. For dismissals notified in writing, the claim starts with a form filed at the court."}, {"q": "Am I entitled to unemployment benefit if I am dismissed?", "a": "As a rule, yes, provided you have the minimum contribution record required by Social Security. The claim must be made within 90 days of becoming unemployed."}]$t$::jsonb),
  ($t$despedimento-ilicito$t$, 'en', $t$unfair-dismissal-portugal$t$, $t$Unfair dismissal$t$, $t$Unfair Dismissal in Portugal: How to Challenge It and What You Get$t$, $t$When a dismissal is unlawful in Portugal, how to challenge it within 60 days, reinstatement or 15 to 45 days’ pay per year, and back pay.$t$, $t$Guide · Employment Law$t$, $t$Unfair dismissal: how to challenge it and what you can receive$t$, $t$A dismissal is unlawful in Portugal when there are no valid grounds or when the company did not follow the procedure required by law. In that case, the employee can challenge it in court, as a rule within 60 days. If the court rules in their favour, they are entitled to the pay lost since the dismissal and can choose between returning to their job or receiving compensation.$t$, $t$## When a dismissal is unlawful
- There is no just cause, or the reason given does not exist or is not sufficient.
- There was no disciplinary procedure, or it had serious flaws, such as no statement of charges or no hearing of the employee.
- It was a verbal dismissal, with no procedure at all.
- It was based on discriminatory, political, ideological, ethnic or religious grounds.
- For pregnant employees, those who have recently given birth or are breastfeeding, and those on parental leave, the law requires the prior opinion of the authority responsible for equality at work.

## How to challenge it
- **Individual dismissal notified in writing:** the claim starts with a specific form filed at the employment court within 60 days. The company is then called to justify the dismissal.
- **Other cases, such as verbal or collective dismissal:** these follow their own type of claim, with specific deadlines. Act quickly.

## What you can receive
- **Back pay:** the pay lost from the dismissal until the decision, with some deductions, such as earnings from another job in the meantime.
- **Reinstatement:** returning to the same job, without losing seniority.
- **Or compensation instead of reinstatement:** between 15 and 45 days of base pay and seniority allowances for each year of service, with a minimum of three months. The amount depends on how serious the unlawfulness was and on the pay.
- Compensation for non-financial damage, where there is any.

## And unemployment benefit?
You can claim it while the case is ongoing. If you later receive back pay, part of the benefit will have to be repaid to Social Security.

## See also
[Dismissed: what to do](/en/guides/dismissed-in-portugal-what-to-do), [severance pay](/en/guides/severance-pay-portugal) and [do I need an employment lawyer?](/en/guides/employment-lawyer-portugal).$t$, $t$[{"q": "I was dismissed verbally. Is that valid?", "a": "No. A dismissal without a written procedure is unlawful. Keep evidence of the date and circumstances and seek advice quickly."}, {"q": "If I win the case, do I have to go back to the company?", "a": "No. You can choose reinstatement or compensation of 15 to 45 days’ pay for each year of service, with a minimum of three months."}]$t$::jsonb),
  ($t$indemnizacao-por-despedimento$t$, 'en', $t$severance-pay-portugal$t$, $t$Severance pay$t$, $t$Severance Pay in Portugal: How Compensation Is Calculated$t$, $t$How severance pay is calculated in Portugal: collective dismissal, redundancy, end of a fixed-term contract and compensation for unfair dismissal.$t$, $t$Guide · Employment Law$t$, $t$Severance pay: how much you are owed$t$, $t$Not every dismissal in Portugal gives a right to compensation. Collective dismissal, redundancy of the post, unsuitability and the end of a fixed-term contract at the company’s initiative do. Since May 2023, compensation is 14 days of base pay and seniority allowances per year of service for collective dismissal or redundancy, and 24 days at the end of a fixed-term contract. For older contracts, the calculation combines different rules for different periods.$t$, $t$## Compensation and damages are not the same
- **Compensation:** due when the contract ends for the company’s reasons or because the fixed term expires, with no one at fault.
- **Damages (indemnização):** due when the dismissal is unlawful, or when the employee resigns with just cause. Between 15 and 45 days per year, with a minimum of three months (see [unfair dismissal](/en/guides/unfair-dismissal-portugal) and [resigning with just cause](/en/guides/resigning-with-just-cause-portugal)).

## How much compensation
- **Collective dismissal, redundancy or unsuitability:** 14 days of base pay and seniority allowances per full year of service, counted from May 2023.
- **End of a fixed-term contract:** 24 days per full year, also from May 2023 (see [fixed-term contracts](/en/guides/fixed-term-contract-portugal)).
- Part years count proportionally.

## Older contracts
The law changed in 2012, 2013 and 2023, and each period has its own rule. A contract that began before November 2012 is calculated in parts: the older years are worth more days per year than the recent ones. There are also caps on the total compensation and on the pay taken into account.

## What does not give a right to compensation
- Dismissal for just cause, if lawful.
- Termination during the [probation period](/en/guides/probation-period-portugal).
- Resignation by the employee (see [resignation and notice](/en/guides/resignation-notice-period-portugal)).

## Do not forget the final pay
On top of compensation, you always receive holidays, allowances and other amounts owed. See [final pay](/en/guides/final-pay-end-of-contract-portugal).

## Termination by agreement
When company and employee agree to end the contract, the amount is negotiated. Before signing, check whether the agreement allows you to receive unemployment benefit.$t$, $t$[{"q": "How much do I get per year of service in a collective dismissal?", "a": "Since May 2023, 14 days of base pay and seniority allowances for each full year. Earlier years count under the rules in force in each period, which were, as a rule, more favourable for the older years."}, {"q": "Does the end of a fixed-term contract give a right to compensation?", "a": "Yes, when the contract ends at the company’s initiative: 24 days per full year of service, counted from May 2023. If the employee chooses not to renew, there is no compensation."}]$t$::jsonb),
  ($t$rescisao-com-justa-causa$t$, 'en', $t$resigning-with-just-cause-portugal$t$, $t$Resigning with just cause$t$, $t$Resigning with Just Cause in Portugal: Unpaid Wages and More$t$, $t$When an employee in Portugal can terminate with just cause: unpaid wages, harassment, breach of rights, the 30-day deadline, compensation and unemployment benefit.$t$, $t$Guide · Employment Law$t$, $t$Resigning with just cause: leaving with a right to compensation$t$, $t$An employee in Portugal can end the contract immediately, without notice, when the company seriously fails in its obligations. The most common cases are unpaid wages, harassment and breach of rights. Notice is given in writing within 30 days of becoming aware of the facts. If just cause is recognised, the employee is entitled to compensation and to unemployment benefit.$t$, $t$## Grounds
- Failure to pay wages on time. When wages have been unpaid for 60 days, the law presumes the failure is culpable.
- Culpable breach of the employee’s legal or contractual guarantees, such as cutting pay or changing duties without agreement.
- An abusive disciplinary sanction.
- Lack of health and safety conditions at work.
- Offences against physical or moral integrity, freedom, honour or dignity, including [harassment](/en/guides/workplace-harassment-portugal).

## How it is done
- A letter to the company, preferably registered with proof of receipt, describing the specific facts that justify the termination.
- Deadline: 30 days from becoming aware of the facts. Only the facts stated in the letter can later be relied on in court.
- No notice period is required.

## What you can receive
- Compensation of 15 to 45 days of base pay and seniority allowances per year of service, with a minimum of three months, set by the court if the company does not pay.
- The [final pay](/en/guides/final-pay-end-of-contract-portugal), including unpaid wages.
- Unemployment benefit: resigning with just cause counts as involuntary unemployment. Social Security may ask for proof of the grounds, such as a statement from the labour inspectorate (ACT) on unpaid wages.

## Be careful
If the court concludes there was no just cause, the termination counts as a resignation without notice and the employee may have to compensate the company. That is why the letter must be well grounded (see [resignation and notice](/en/guides/resignation-notice-period-portugal)).

## When to speak to a lawyer
Before sending the letter: how the facts are described decides the outcome. See the [Employment Law](/en/services/employment-law) practice area.$t$, $t$[{"q": "How many months of unpaid wages before I can resign with just cause?", "a": "You can terminate as soon as there is a culpable failure to pay. When wages have been unpaid for 60 days, the law presumes the failure is culpable, which makes it easier to prove."}, {"q": "Am I entitled to unemployment benefit if I resign with just cause?", "a": "Yes. Resigning with just cause counts as involuntary unemployment, provided you meet the contribution requirement and can prove the grounds."}]$t$::jsonb),
  ($t$demissao-aviso-previo$t$, 'en', $t$resignation-notice-period-portugal$t$, $t$Resignation and notice$t$, $t$Resigning in Portugal: Notice Period, Letter and Final Pay$t$, $t$How to resign in Portugal: 30 or 60 days’ notice (15 or 30 on a fixed-term contract), the resignation letter, what happens without notice and final pay.$t$, $t$Guide · Employment Law$t$, $t$Resignation: notice period and how to leave$t$, $t$An employee in Portugal can resign at any time, without giving a reason, as long as they give notice. On a permanent contract, notice is 30 days with up to two years’ service and 60 days after that. On a fixed-term contract, it is 30 days if the contract lasts six months or more and 15 days if less. Those who resign receive their final pay, but have no right to compensation and, as a rule, no unemployment benefit.$t$, $t$## Notice period
- **Permanent contract:** 30 days with up to two years’ service; 60 days with more than two years. The collective agreement or the individual contract may extend notice to up to six months for management or highly responsible roles.
- **Fixed-term contract:** 30 days if the contract lasts six months or more; 15 days if less.
- During the [probation period](/en/guides/probation-period-portugal), as a rule, no notice is required.

## The resignation letter
- In writing, stating the date from which you stop working.
- Handed in person, with a copy signed by the company, or sent by registered letter with proof of receipt.
- You can withdraw the resignation, in writing, up to the seventh day after it reaches the company, unless your signature was certified in person.

## What if you do not give notice?
The employee must pay the company compensation equal to the base pay and seniority allowances for the missing notice period. The company can deduct this from the final pay and may also claim other damage it can prove.

## What you receive
The [final pay](/en/guides/final-pay-end-of-contract-portugal): untaken holidays, pro rata holidays and allowances, and training hours not provided. There is no compensation for length of service.

## If the company is at fault
If you are leaving because the company does not pay your wages or breaches your rights, do not hand in a simple resignation: you may be entitled to leave with compensation and unemployment benefit. See [resigning with just cause](/en/guides/resigning-with-just-cause-portugal).$t$, $t$[{"q": "Can I leave before the end of my notice period if the company agrees?", "a": "Yes. If the company agrees to waive notice, get it in writing, so that no compensation is deducted from your final pay."}, {"q": "Are people who resign entitled to unemployment benefit?", "a": "As a rule, no, because the unemployment is voluntary. The exception is resigning with just cause, for example because of unpaid wages."}]$t$::jsonb),
  ($t$contas-finais-fim-do-contrato$t$, 'en', $t$final-pay-end-of-contract-portugal$t$, $t$Final pay at the end of a contract$t$, $t$Final Pay When Your Contract Ends in Portugal: What Is Owed$t$, $t$What you receive when an employment contract ends in Portugal: untaken holidays, pro rata holidays, holiday and Christmas allowances, training and the deadline to claim.$t$, $t$Guide · Employment Law$t$, $t$Final pay: what you receive when the contract ends$t$, $t$When an employment contract ends in Portugal, whether by dismissal, resignation or the end of a fixed term, the company must pay the final settlement. It includes holidays accrued and not taken, pro rata holidays, holiday allowance and Christmas allowance for the year of departure, and training hours not provided. The employee has one year, from the day after the contract ends, to claim anything unpaid.$t$, $t$## What the final pay includes
- **Salary** for the days worked in the last month.
- **Holidays accrued and not taken** on 1 January of that year, and the corresponding holiday allowance.
- **Pro rata amounts for the year of departure:** holidays, holiday allowance and Christmas allowance, in proportion to the time worked that year.
- **Training hours** not provided: employees are entitled to 40 hours of training a year, and missing hours are paid at the end of the contract, within certain limits.
- **Overtime, night work or other amounts** owed (see [overtime pay](/en/guides/overtime-pay-portugal)).
- **Compensation**, where the law provides for it (see [severance pay](/en/guides/severance-pay-portugal)).

## A simple example
Someone leaving on 30 June, with no holidays left from the previous year, receives half the holidays, half the holiday allowance and half the Christmas allowance for that year, plus June’s salary. See [holidays and allowances](/en/guides/holidays-and-holiday-pay-portugal).

## Documents the company must provide
- A work certificate, with the dates and the duties performed.
- The unemployment status declaration, when the unemployment is involuntary.

## Deadline to claim
Employment claims expire one year after the day following the end of the contract. You can claim in writing, complain to the labour inspectorate (ACT) or go to court.

## Be careful with receipts in full settlement
Signing a statement that you have “nothing more to receive” can make later claims harder. Check the amounts before signing.$t$, $t$[{"q": "Can the company pay the final settlement later?", "a": "The final pay should be paid when the contract ends. If it is not, the employee can claim in writing, complain to the ACT or go to court, within one year."}, {"q": "If I did not take my holidays, do I lose them when I leave?", "a": "No. Holidays accrued and not taken are paid at the end of the contract, with the corresponding allowance, plus the pro rata amounts for the year of departure."}]$t$::jsonb),
  ($t$ferias-subsidio-de-ferias-e-natal$t$, 'en', $t$holidays-and-holiday-pay-portugal$t$, $t$Holidays and allowances$t$, $t$Holidays, Holiday Allowance and Christmas Allowance in Portugal$t$, $t$How many days of annual leave you get in Portugal, the rules in your first year and on short contracts, holiday allowance and when the Christmas allowance is paid.$t$, $t$Guide · Employment Law$t$, $t$Holidays, holiday allowance and Christmas allowance$t$, $t$Employees in Portugal are entitled to 22 working days of paid holiday a year, which accrue on 1 January and relate to work in the previous year. They also receive a holiday allowance and a Christmas allowance, each equal to one month’s pay. In the year you start, the rules are different: you are entitled to two working days for each full month, up to 20 days, which you can take after six months.$t$, $t$## Holidays
- 22 working days a year, taken in the year they accrue.
- **In the year you start:** 2 working days for each full month of the contract, up to 20 days, taken after six full months of work.
- **Contracts of less than six months:** 2 working days for each full month, taken before the contract ends.
- Holidays are scheduled by agreement. Without agreement, the company schedules them between 1 May and 31 October, unless the collective agreement provides otherwise.
- They cannot be exchanged for money, except at the end of the contract.

## Holiday allowance
- Equal to base pay plus other payments linked to the specific way the work is done, such as shift allowance.
- As a rule, it is paid before the holidays start, or proportionally when holidays are taken in parts.

## Christmas allowance
- Equal to one month’s pay, paid by 15 December.
- In the year you start, the year the contract ends and if the contract is suspended, it is proportional to the time worked.

## Monthly instalments
Paying the allowances in twelfths, spread across the 12 months, is only possible by agreement or if the collective agreement allows it.

## At the end of the contract
Untaken holidays and pro rata amounts are paid in the [final pay](/en/guides/final-pay-end-of-contract-portugal).

## Seasonal work
Those who work only in the high season are also entitled to pro rata holidays and allowances. See [seasonal work in the Algarve](/en/guides/seasonal-work-algarve).$t$, $t$[{"q": "I started work in March. How many days of holiday do I get this year?", "a": "Two working days for each full month, up to 20 days, which you can take from September, after six months. The following year, on 1 January, the full 22 working days accrue."}, {"q": "Can the company make me take holidays on dates I do not want?", "a": "Without agreement, the company can schedule holidays between 1 May and 31 October, unless the collective agreement says otherwise. Outside that period, only by agreement."}]$t$::jsonb),
  ($t$horas-extra$t$, 'en', $t$overtime-pay-portugal$t$, $t$Overtime pay$t$, $t$Overtime Pay in Portugal: Rates, Limits and Rest Days$t$, $t$How overtime is paid in Portugal: supplements from 25% to 100%, the rules above 100 hours a year, annual limits, hour banks and how to claim.$t$, $t$Guide · Employment Law$t$, $t$Overtime: how much it is worth and the limits$t$, $t$Work outside normal hours is overtime in Portugal and must be paid with a supplement. Up to 100 hours a year, the supplement is 25% for the first hour and 37.5% for the following hours on a working day, and 50% on a rest day or public holiday. Above 100 hours a year, the supplements rise to 50%, 75% and 100%. The law sets limits: as a rule, 175 hours a year in companies with fewer than 50 employees and 150 in the others.$t$, $t$## How much is paid
- **Up to 100 hours a year, working day:** plus 25% for the first hour or part of an hour and plus 37.5% for the following hours.
- **Up to 100 hours a year, weekly rest day or public holiday:** plus 50% per hour.
- **Above 100 hours a year, working day:** plus 50% for the first hour and plus 75% for the following hours.
- **Above 100 hours a year, weekly rest day or public holiday:** plus 100% per hour.
- The collective agreement may set different rates.

## Limits
- 175 hours a year in micro and small companies and 150 hours in medium and large companies, unless the collective agreement provides otherwise.
- As a rule, up to 2 hours on a normal working day.
- Overtime must be expressly requested in advance by the company, or done in a way the company cannot ignore.

## Compensatory rest
Those who work on their mandatory weekly rest day are entitled to a paid day off within the following three working days.

## Hour banks and flexible hours
Under certain arrangements, such as an hour bank set out in the collective agreement or approved by the group of employees, extra hours are offset with time off or paid under the rules of that arrangement, not as overtime.

## How to prove and claim
- The company must keep a record of working time, which the employee can access.
- Keep your own evidence: rotas, messages and clock-in records.
- You can complain to the labour inspectorate (ACT) or claim in court, up to one year after the contract ends (see [final pay](/en/guides/final-pay-end-of-contract-portugal)).

## Hotels and restaurants
These are sectors with long hours in the high season. See [seasonal work in the Algarve](/en/guides/seasonal-work-algarve).$t$, $t$[{"q": "Can the company refuse to pay overtime it did not request?", "a": "It can, if the work was not requested by the company. But if the company knew and accepted that the employee stayed beyond working hours, those hours count as overtime."}, {"q": "Can I refuse to work overtime?", "a": "As a rule, employees must work overtime unless they ask to be excused for valid reasons. There are exceptions, for example for pregnant employees and those with young children, under certain conditions."}]$t$::jsonb),
  ($t$contrato-a-termo$t$, 'en', $t$fixed-term-contract-portugal$t$, $t$Fixed-term contracts$t$, $t$Fixed-Term Contracts in Portugal: Length, Renewals and Compensation$t$, $t$Rules for fixed-term contracts in Portugal: permitted reasons, maximum length, renewals, notice of non-renewal, compensation and when the contract becomes permanent.$t$, $t$Guide · Employment Law$t$, $t$Fixed-term contracts: rules, renewals and when they become permanent$t$, $t$A fixed-term contract in Portugal is only valid for the company’s temporary needs, such as replacing an absent employee, an exceptional increase in activity or seasonal work, and the reason must be stated specifically in the contract. A fixed-term contract with a set end date lasts at most two years, with up to three renewals; one with an uncertain end date, up to four years. If these rules are not met, the contract is treated as permanent.$t$, $t$## Permitted reasons
- Replacing an absent or unavailable employee.
- Seasonal activity or activity with an irregular annual cycle, such as the tourist high season (see [seasonal work in the Algarve](/en/guides/seasonal-work-algarve)).
- An exceptional increase in activity.
- Carrying out a specific, non-lasting task or project.
- Starting up a company or establishment, under certain conditions, and hiring the very long-term unemployed.

## Form
The contract must be in writing and state the end date and the reason, with the specific facts that justify it. A generic phrase such as “increase in work” is not enough.

## Length and renewals
- **Set end date:** up to two years, including renewals. It can be renewed up to three times, and the renewals together cannot exceed the initial length.
- **Uncertain end date:** lasts as long as the reason does, up to four years.
- If these limits are exceeded, the contract becomes permanent.

## End of the contract
- On a contract with a set end date, the company must give written notice of non-renewal 15 days in advance; the employee, 8 days. Without notice, the contract renews automatically, if renewal is allowed.
- If the company ends the contract, the employee is entitled to compensation of 24 days of base pay and seniority allowances per full year, since May 2023 (see [severance pay](/en/guides/severance-pay-portugal)).
- The employee also receives the [final pay](/en/guides/final-pay-end-of-contract-portugal).

## When the contract becomes permanent
- No written contract, no reason or no specific justification.
- A false reason, or one that does not correspond to a temporary need.
- Exceeding the maximum length or number of renewals.
- Continuing to work after the contract ends without a new agreement, in certain situations.

## Probation period
Fixed-term contracts also have a probation period, which is shorter (see [probation period](/en/guides/probation-period-portugal)).$t$, $t$[{"q": "How many times can a fixed-term contract be renewed?", "a": "Up to three times, with a maximum total length of two years. The renewals together cannot be longer than the initial contract."}, {"q": "Am I entitled to compensation when my fixed-term contract ends?", "a": "Yes, if the company decides not to renew: 24 days of base pay and seniority allowances per full year, since May 2023. If the employee chooses not to renew, there is no compensation."}]$t$::jsonb),
  ($t$trabalho-sazonal-algarve$t$, 'en', $t$seasonal-work-algarve$t$, $t$Seasonal work in the Algarve$t$, $t$Seasonal Work in the Algarve: Contracts, Hours and Rights$t$, $t$Rights of high-season workers in the Algarve: fixed-term and very short contracts, working hours, overtime, holidays, the end of the season and unemployment benefit.$t$, $t$Guide · Employment Law$t$, $t$Seasonal work in the Algarve: what the law says$t$, $t$In the Algarve, hotels, restaurants and tourism businesses hire many workers just for the high season. Seasonal work is a valid reason for a fixed-term contract, but seasonal workers have the same rights as everyone else: a written contract, a weekly rest day, overtime pay, pro rata holidays and allowances and, at the end of the season, compensation and access to unemployment benefit if they meet the conditions.$t$, $t$## Which contract
- **Fixed-term contract for seasonal activity:** in writing, with the reason explained (see [fixed-term contracts](/en/guides/fixed-term-contract-portugal)).
- **Very short-term contract:** for seasonal farm work or tourist events, up to 35 days, not in writing but notified to Social Security. These contracts with the same company cannot exceed 70 working days a year in total. Beyond that limit, the contract is treated as lasting six months.
- Working without a contract and without contributions does not remove your rights: the employment relationship can be recognised by the labour inspectorate (ACT) or the court.

## Collective agreement
Hotels and restaurants in the Algarve are, as a rule, covered by sector collective agreements, which may set minimum wages by job category, allowances and working-time rules that are more favourable than the law. Ask the company which one applies and check the pay tables.

## Hours and rest
- Normal hours: as a rule, up to 8 hours a day and 40 a week, unless there is a flexible-hours or hour-bank arrangement.
- At least one weekly rest day, and a daily rest break.
- Work beyond normal hours is [overtime](/en/guides/overtime-pay-portugal), paid with a supplement.

## End of the season
- Compensation of 24 days per year of service, proportional to the length of the contract, if the company decides not to renew.
- [Final pay](/en/guides/final-pay-end-of-contract-portugal): pro rata holidays, holiday allowance and Christmas allowance (see [holidays and allowances](/en/guides/holidays-and-holiday-pay-portugal)).
- The unemployment status declaration, to claim unemployment benefit, if you have enough contributions.

## Foreign workers
They have the same rights, whatever their nationality. The company is responsible for checking that the worker is authorised to work in Portugal.

## For employers
Hiring correctly for the high season avoids problems at the end of it. See [hiring an employee](/en/guides/hiring-an-employee-in-portugal).$t$, $t$[{"q": "I worked the whole season without a written contract. Do I have rights?", "a": "Yes. An employment relationship does not depend on a signed document. You can complain to the ACT or claim unpaid wages, holidays and allowances in court, up to one year after the work ends."}, {"q": "Am I entitled to unemployment benefit at the end of the season?", "a": "If the contract ended at the company’s initiative and you meet the contribution requirement set by Social Security, yes. The claim must be made within 90 days."}]$t$::jsonb),
  ($t$periodo-experimental$t$, 'en', $t$probation-period-portugal$t$, $t$Probation period$t$, $t$Probation Period in Portugal: Length, Notice and Your Rights$t$, $t$How long the probation period lasts in Portugal (90, 180 or 240 days; 15 or 30 on fixed-term contracts), notice, reductions for previous work and your rights.$t$, $t$Guide · Employment Law$t$, $t$Probation period: how long it lasts and what can happen$t$, $t$During the probation period in Portugal, both company and employee can end the contract without just cause and without compensation. On permanent contracts, it usually lasts 90 days, 180 days for technically complex or highly responsible roles and 240 days for management roles. On fixed-term contracts, it lasts 30 days if the contract is six months or longer and 15 days if shorter. After 60 days of probation, whoever ends the contract must give notice.$t$, $t$## Length
- **Permanent contract:** 90 days for most employees; 180 days for technically complex or highly responsible roles, or those requiring special qualifications, and for the long-term unemployed; 240 days for management or senior roles.
- **Fixed-term contract:** 30 days if the contract lasts six months or more; 15 days if less, or for uncertain-term contracts expected not to exceed that limit.
- The collective agreement or the written contract can shorten the probation period, but not extend it.

## Reduction or exclusion
The probation period is reduced or excluded when the employee has already done the same job before, for example on a fixed-term contract or in a professional internship with a positive assessment, depending on how long that previous work lasted.

## Notice to end the contract
- Up to 60 days of probation: no notice.
- More than 60 days: 7 days’ notice.
- More than 120 days: 15 days’ notice.
- Without notice, pay corresponding to the missing notice is due.

## Limits
The freedom to end the contract is not absolute: it cannot be discriminatory or abusive, for example on grounds of pregnancy. For the long-term unemployed, the company must notify the labour inspectorate (ACT) of the termination.

## What you receive
Even during probation, the employee receives pay for the days worked and pro rata holidays and allowances. See [final pay](/en/guides/final-pay-end-of-contract-portugal).

## See also
[Fixed-term contracts](/en/guides/fixed-term-contract-portugal) and [dismissed: what to do](/en/guides/dismissed-in-portugal-what-to-do).$t$, $t$[{"q": "Can the company dismiss me during probation without giving a reason?", "a": "Yes, as a rule, without just cause or compensation. But it cannot do so for discriminatory reasons, and after 60 days of probation it must give notice."}, {"q": "Does an internship I did at the same company count towards probation?", "a": "It can. A professional internship with a positive assessment, in the same role, reduces or excludes the probation period, depending on its length."}]$t$::jsonb),
  ($t$assedio-no-trabalho$t$, 'en', $t$workplace-harassment-portugal$t$, $t$Harassment at work$t$, $t$Workplace Harassment in Portugal: What It Is and How to Act$t$, $t$What moral or sexual harassment at work is under Portuguese law, what evidence to gather, complaints to the ACT, compensation, resigning with just cause and protection.$t$, $t$Guide · Employment Law$t$, $t$Harassment at work: what it is and how to respond$t$, $t$Harassment is unwanted conduct, repeated or not, that aims to or has the effect of disturbing or embarrassing a person, affecting their dignity or creating an intimidating, hostile, degrading, humiliating or destabilising environment. It is prohibited in Portugal and can be moral or sexual. The victim is entitled to compensation, can complain to the labour inspectorate (ACT) and can resign with just cause. The law protects those who report it and witnesses against retaliation.$t$, $t$## Examples
- Humiliation, shouting and constant criticism in front of colleagues.
- Isolation: withholding work, removing duties, excluding from meetings.
- Assigning impossible, pointless tasks or tasks far below one’s role.
- Pressure to make the employee resign.
- Unwanted comments, invitations or contact of a sexual nature.

## Gathering evidence
- Record dates, facts, words used and who was present.
- Keep e-mails, messages and documents.
- Identify witnesses.
- Medical or psychological reports help prove the effects on health.

## What you can do
- **Report internally**, under the code of conduct that companies with seven or more employees must have.
- **Complain to the ACT**, which can inspect and impose fines.
- **[Resign with just cause](/en/guides/resigning-with-just-cause-portugal)**, with a right to compensation and unemployment benefit.
- **Go to court**, to claim compensation for financial and non-financial damage.
- When the facts are a crime, such as threats, coercion or sexual harassment, a criminal complaint is also possible.

## Protection for those who report
An employee who reports harassment and the witnesses cannot be disciplined because of it, unless they acted in bad faith. A sanction applied within one year of the report is presumed to be abusive.

## When to speak to a lawyer
Before leaving the company or sending formal communications: strategy and evidence decide the outcome. See the [Employment Law](/en/services/employment-law) practice area.$t$, $t$[{"q": "Can a single incident be harassment?", "a": "It can. The law does not require repetition: serious conduct that affects the employee’s dignity or creates a hostile environment may be enough. In practice, most cases involve repeated conduct."}, {"q": "If I complain, can the company dismiss me?", "a": "Not because of the complaint. The law protects those who report and witnesses, and a sanction applied within one year of the report is presumed to be abusive."}]$t$::jsonb),
  ($t$acidente-de-trabalho$t$, 'en', $t$workplace-accident-portugal$t$, $t$Accidents at work$t$, $t$Accidents at Work in Portugal: What to Do, Insurance and Claims$t$, $t$What to do after an accident at work in Portugal: reporting it, compulsory insurance, commuting accidents, incapacity, compensation and the employment court.$t$, $t$Guide · Employment Law$t$, $t$Accidents at work: steps, insurance and compensation$t$, $t$Every company in Portugal must have workplace accident insurance. After an accident, the employee should report it to the company, as a rule within 48 hours, and the company reports it to the insurer. The insurer pays for treatment and compensation for the period of incapacity. If there is disagreement, for example about the degree of incapacity, the case is heard by the employment court, with the involvement of the Public Prosecutor.$t$, $t$## What counts as an accident at work
- An accident at the place and during the time of work that causes injury, illness or death.
- Also an accident on the way between home and work, under certain conditions.
- And other cases, such as accidents on business trips or during training.

## What to do
- Get medical care and keep the medical documents.
- Report the accident to the company, verbally or in writing, as a rule within 48 hours.
- Identify witnesses.
- The company reports the accident to the insurer, which then oversees treatment.

## What the insurer pays
- Medical care, medicines, transport and rehabilitation.
- **Temporary incapacity:** compensation calculated on pay, as a rule 70% for the first 12 months and 75% after that, for total incapacity.
- **Permanent incapacity:** a pension or a lump sum, depending on the degree.
- In case of death, pensions for family members and funeral expenses.

## When there is disagreement
- The case begins at the employment court, with a conciliation phase led by the Public Prosecutor, who can represent the employee.
- If no agreement is reached, a contentious phase follows, with medical examinations and a decision by the judge.
- Deadline: the right to bring a claim expires one year after the formally notified medical discharge.

## If the company had no insurance
The company is directly liable. If it does not pay, the Workplace Accidents Fund may cover the benefits.

## Job protection
An injured employee cannot be dismissed because of the accident, and the company should adapt their duties where there is partial incapacity. See [unfair dismissal](/en/guides/unfair-dismissal-portugal).$t$, $t$[{"q": "Does an accident on the way to work count as an accident at work?", "a": "It can, if it happens on the normal route between home and the workplace, without unjustified detours or stops."}, {"q": "How long do I have to claim compensation for an accident at work?", "a": "The right to bring a claim expires one year after the medical discharge formally notified to the employee. It is best not to wait until the end of that period."}]$t$::jsonb),
  ($t$contratar-trabalhador-obrigacoes$t$, 'en', $t$hiring-an-employee-in-portugal$t$, $t$Hiring an employee$t$, $t$Hiring an Employee in Portugal: Employer Obligations$t$, $t$What a company must do when hiring in Portugal: contract, notifying Social Security, accident insurance, information for the employee and foreign workers.$t$, $t$Guide · Employment Law$t$, $t$Hiring an employee: the company’s obligations$t$, $t$Before the employee starts, the company must notify Social Security of the hiring and have workplace accident insurance. It must also inform the employee in writing of the essential terms of the contract, apply the sector’s collective agreement where there is one, organise health and safety at work and keep a record of working time. The most common mistakes, such as poorly justified fixed-term contracts, prove costly later.$t$, $t$## Before the first day
- **Notify Social Security of the hiring**, before the contract starts, as a rule within the 24 hours beforehand.
- **Workplace accident insurance** covering the new employee (see [accidents at work](/en/guides/workplace-accident-portugal)).
- **A written contract**, mandatory for fixed-term contracts and in other cases, and always advisable.

## Information for the employee
The company must provide in writing, among other points, the identity of the parties, the place of work, the job category and duties, pay, working hours, length of holidays, the probation period, notice periods and the applicable collective agreement.

## Choosing the right contract
- A permanent contract, which is the rule.
- A [fixed-term contract](/en/guides/fixed-term-contract-portugal), only for temporary needs and with the specific reason in writing.
- A very short-term contract, for seasonal peaks (see [seasonal work in the Algarve](/en/guides/seasonal-work-algarve)).

## During the contract
- Pay at least the national minimum wage, or the collective agreement rate if higher.
- Keep a record of working time and pay [overtime](/en/guides/overtime-pay-portugal).
- Occupational health and safety services and occupational medical examinations.
- 40 hours of training a year per employee.
- A code of conduct against harassment, in companies with seven or more employees.

## Foreign workers
Check that the worker holds a permit that allows them to work in Portugal and keep a copy. Employing someone without authorisation can lead to fines and criminal liability.

## When things go wrong
If you need to discipline or dismiss someone, follow the procedure. See [disciplinary procedure](/en/guides/disciplinary-procedure-portugal).$t$, $t$[{"q": "Can I hire someone on a fixed-term contract just to try them out?", "a": "No. That is what the probation period is for. A fixed-term contract requires a specific temporary need, stated in the contract; without it, the contract is treated as permanent."}, {"q": "What happens if I do not notify Social Security of the hiring?", "a": "It is an administrative offence, and the law presumes the employee started work at the beginning of the previous calendar year, which can mean paying back contributions."}]$t$::jsonb),
  ($t$processo-disciplinar$t$, 'en', $t$disciplinary-procedure-portugal$t$, $t$Disciplinary procedure$t$, $t$Disciplinary Procedure in Portugal: Deadlines and Dismissal$t$, $t$How disciplinary procedures work in Portugal: 60 days to start, statement of charges, 10 working days to reply, the decision, sanctions and dismissal for just cause.$t$, $t$Guide · Employment Law$t$, $t$Disciplinary procedure: how it works and the deadlines$t$, $t$To impose a sanction or dismiss for just cause in Portugal, the company must follow a disciplinary procedure with strict deadlines. It has 60 days from learning of the misconduct to start it, and the misconduct becomes time-barred one year after it occurred. In a dismissal, the company sends a statement of charges, the employee has 10 working days to reply and the decision must be taken within 30 days. A procedural flaw can make the dismissal unlawful.$t$, $t$## Possible sanctions
- Reprimand and recorded reprimand.
- A fine and loss of holiday days, within legal limits.
- Suspension from work with loss of pay and seniority.
- Dismissal without compensation, in cases of just cause.

The sanction must be proportionate to the seriousness of the misconduct and the employee’s fault.

## Deadlines
- **60 days** to start the procedure, from when the company or the manager with disciplinary authority learned of the misconduct.
- **One year** for the misconduct to become time-barred, unless the facts are also a crime.
- **10 working days** for the employee to reply to the statement of charges and request evidence.
- **30 days** for the decision, after the last step of the inquiry; after that, the right to apply the sanction lapses.

## Dismissal for just cause
- **Statement of charges (nota de culpa):** a detailed description of the facts, with the intention to dismiss.
- **The employee’s reply** and the gathering of evidence, such as hearing witnesses.
- **A reasoned written decision**, notified to the employee.
- The company may suspend the employee as a precaution during the procedure, while continuing to pay them.

## Micro-companies
In companies with fewer than ten employees, some formalities are simplified, but the statement of charges, the employee’s defence and a reasoned decision remain mandatory.

## For employees
If you receive a statement of charges, reply within the deadline and set out your evidence: it is your defence. If you are dismissed, see [unfair dismissal](/en/guides/unfair-dismissal-portugal).

## When to speak to a lawyer
Before sending the statement of charges, for the company, or as soon as you receive it, for the employee. See the [Employment Law](/en/services/employment-law) practice area.$t$, $t$[{"q": "The company found out about misconduct three months ago. Can it still start a disciplinary procedure?", "a": "As a rule, no. The procedure must begin within 60 days of the company, or the manager with disciplinary authority, learning of the misconduct."}, {"q": "How long do I have to reply to a statement of charges?", "a": "10 working days. In your reply, you can give your version of the facts, attach documents and name witnesses."}]$t$::jsonb),
  ($t$advogado-de-trabalho$t$, 'en', $t$employment-lawyer-portugal$t$, $t$Do I need an employment lawyer?$t$, $t$Do I Need an Employment Lawyer in Portugal? When It Pays$t$, $t$When an employment lawyer pays off in Portugal: dismissal, resignation, unpaid pay, accidents, harassment and, for companies, contracts and disciplinary procedures.$t$, $t$Guide · Employment Law$t$, $t$Do I need an employment lawyer?$t$, $t$Not always. A complaint to the labour inspectorate (ACT) can resolve unpaid wages or record-keeping failures, and the Public Prosecutor can represent employees in certain claims. A lawyer pays off when there are short deadlines and decisions that are hard to undo: a dismissal, resigning with just cause, an exit agreement, a disciplinary procedure or compensation for an accident or harassment.$t$, $t$## For employees
- Assessing a dismissal and challenging it within 60 days (see [unfair dismissal](/en/guides/unfair-dismissal-portugal)).
- Reviewing a termination agreement before signing.
- Preparing a [resignation with just cause](/en/guides/resigning-with-just-cause-portugal), where the letter decides the outcome.
- Calculating and claiming [final pay](/en/guides/final-pay-end-of-contract-portugal), overtime and compensation.
- Cases of [harassment](/en/guides/workplace-harassment-portugal) and [accidents at work](/en/guides/workplace-accident-portugal).

## For companies
- Choosing and drafting contracts (see [hiring an employee](/en/guides/hiring-an-employee-in-portugal)).
- Running [disciplinary procedures](/en/guides/disciplinary-procedure-portugal) without procedural flaws.
- Negotiating exits by agreement and preparing redundancies.
- Responding to ACT inspections and court claims.

## Fees
These depend on the work involved and on whether there are court proceedings. After the first consultation, we send a clear fee proposal before starting.

## When to contact us
As soon as you receive a communication from the company or the employee, and always before signing. We see clients in person in Albufeira or by video call, in Portuguese, English and French. See the [Employment Law](/en/services/employment-law) practice area and the guide [dismissed: what to do](/en/guides/dismissed-in-portugal-what-to-do).$t$, $t$[{"q": "Can I complain to the ACT without a lawyer?", "a": "Yes. Complaining to the ACT is free and does not require a lawyer. The ACT can inspect the company and impose fines, but it does not award compensation: that is claimed in court."}, {"q": "Do you act for both companies and employees?", "a": "Yes, provided there is no conflict of interest: we never represent both parties in the same matter."}]$t$::jsonb),
  ($t$fui-despedido-o-que-fazer$t$, 'fr', $t$licencie-au-portugal-que-faire$t$, $t$Licencié : que faire$t$, $t$Licencié au Portugal : que faire, délais et droits du salarié$t$, $t$Que faire après un licenciement au Portugal : documents à garder, délai de 60 jours pour contester, indemnité, solde de tout compte et allocation chômage.$t$, $t$Guide · Droit du travail$t$, $t$Licencié au Portugal : que faire et dans quels délais$t$, $t$Après un licenciement au Portugal, il y a un délai à ne pas manquer : en règle générale, le salarié dispose de 60 jours pour contester le licenciement devant le tribunal, à compter de la notification ou de la fin du contrat. Avant de signer quoi que ce soit, il faut comprendre de quel type de licenciement il s’agit, s’il a respecté la procédure légale et ce qui vous est dû : indemnité, congés, primes et autres sommes de fin de contrat. Ce guide présente les étapes et renvoie aux réponses détaillées.$t$, $t$## 1. Gardez tout ce que vous avez reçu
- La lettre ou la notification de licenciement, le contrat, les bulletins de salaire et les messages échangés avec l’entreprise.
- Si le licenciement a été seulement verbal, notez la date, qui vous l’a annoncé et qui était présent.

## 2. Ne signez rien sans lire
Un « accord de rupture » ou une déclaration indiquant que « plus rien n’est dû » peut vous faire perdre des droits. Avant de signer, vérifiez ce que vous acceptez.

## 3. Identifiez le type de licenciement
- **Pour juste cause**, après une procédure disciplinaire.
- **Collectif, pour suppression de poste ou pour inadaptation**, avec droit à une indemnité.
- **Fin d’un contrat à durée déterminée**, qui donne aussi droit à une indemnité (voir [contrat à durée déterminée](/fr/guides/contrat-a-duree-determinee-au-portugal)).
- **Pendant la période d’essai**, en principe sans indemnité (voir [période d’essai](/fr/guides/periode-d-essai-au-portugal)).

## 4. Délais
- Contester le licenciement : en règle générale, 60 jours. Voir [licenciement abusif](/fr/guides/licenciement-abusif-au-portugal).
- Réclamer les sommes dues : un an à compter du lendemain de la fin du contrat.

## 5. Ce qui vous est dû
L’indemnité, lorsque la loi la prévoit, et le solde de tout compte : congés non pris, congés et primes au prorata, heures de formation et salaires impayés. Voir [indemnité de licenciement](/fr/guides/indemnite-de-licenciement-au-portugal) et [solde de tout compte](/fr/guides/solde-de-tout-compte-au-portugal).

## 6. Allocation chômage
Le licenciement, la fin d’un CDD à l’initiative de l’entreprise et la [rupture pour juste cause](/fr/guides/rupture-pour-juste-cause-au-portugal) comptent comme chômage involontaire. L’entreprise doit remettre l’attestation de situation de chômage, et la demande se fait auprès de la Sécurité sociale dans un délai de 90 jours.

## Quand consulter une avocate
Dès réception de la notification, et toujours avant de signer un accord. Voir [faut-il un avocat en droit du travail ?](/fr/guides/avocat-droit-du-travail-au-portugal) et le domaine [Droit du travail](/fr/services/droit-du-travail).$t$, $t$[{"q": "De combien de temps je dispose pour contester un licenciement au Portugal ?", "a": "En règle générale, 60 jours à compter de la notification du licenciement ou, si elle est postérieure, de la fin du contrat. Pour les licenciements notifiés par écrit, l’action commence par un formulaire déposé au tribunal."}, {"q": "Ai-je droit à l’allocation chômage si je suis licencié ?", "a": "En règle générale, oui, si vous avez la durée minimale de cotisations exigée par la Sécurité sociale. La demande doit être faite dans les 90 jours suivant la perte d’emploi."}]$t$::jsonb),
  ($t$despedimento-ilicito$t$, 'fr', $t$licenciement-abusif-au-portugal$t$, $t$Licenciement abusif$t$, $t$Licenciement abusif au Portugal : contester et être indemnisé$t$, $t$Quand un licenciement est illicite au Portugal, comment le contester en 60 jours, réintégration ou indemnité de 15 à 45 jours par an et rappel de salaires.$t$, $t$Guide · Droit du travail$t$, $t$Licenciement abusif : comment le contester et ce que vous pouvez obtenir$t$, $t$Au Portugal, un licenciement est illicite lorsqu’il n’a pas de motif valable ou que l’entreprise n’a pas respecté la procédure prévue par la loi. Le salarié peut alors le contester devant le tribunal, en règle générale dans un délai de 60 jours. Si le tribunal lui donne raison, il a droit aux salaires perdus depuis le licenciement et peut choisir entre sa réintégration et une indemnité.$t$, $t$## Quand un licenciement est illicite
- Il n’y a pas de juste cause, ou le motif invoqué n’existe pas ou est insuffisant.
- Il n’y a pas eu de procédure disciplinaire, ou elle comporte des vices graves, comme l’absence de note d’accusation ou d’audition du salarié.
- C’est un licenciement verbal, sans aucune procédure.
- Il repose sur des motifs discriminatoires, politiques, idéologiques, ethniques ou religieux.
- Pour les salariées enceintes, accouchées ou allaitantes et les salariés en congé parental, la loi exige l’avis préalable de l’organisme chargé de l’égalité au travail.

## Comment le contester
- **Licenciement individuel notifié par écrit :** l’action commence par un formulaire spécifique déposé au tribunal du travail dans les 60 jours. L’entreprise doit ensuite justifier le licenciement.
- **Autres cas, comme le licenciement verbal ou collectif :** ils suivent une action propre, avec des délais spécifiques. Agissez rapidement.

## Ce que vous pouvez obtenir
- **Rappel de salaires :** les salaires perdus entre le licenciement et la décision, avec certaines déductions, comme ce que vous avez gagné dans un autre emploi entre-temps.
- **Réintégration :** retrouver votre poste, sans perte d’ancienneté.
- **Ou une indemnité à la place de la réintégration :** entre 15 et 45 jours de salaire de base et de primes d’ancienneté par année d’ancienneté, avec un minimum de trois mois. Le montant dépend de la gravité de l’illicéité et du salaire.
- Une indemnisation du préjudice moral, le cas échéant.

## Et l’allocation chômage ?
Vous pouvez la demander pendant la procédure. Si vous percevez ensuite un rappel de salaires, une partie de l’allocation devra être remboursée à la Sécurité sociale.

## Voir aussi
[Licencié : que faire](/fr/guides/licencie-au-portugal-que-faire), [indemnité de licenciement](/fr/guides/indemnite-de-licenciement-au-portugal) et [faut-il un avocat en droit du travail ?](/fr/guides/avocat-droit-du-travail-au-portugal).$t$, $t$[{"q": "J’ai été licencié verbalement. Est-ce valable ?", "a": "Non. Un licenciement sans procédure écrite est illicite. Gardez des preuves de la date et des circonstances et demandez conseil rapidement."}, {"q": "Si je gagne, dois-je retourner dans l’entreprise ?", "a": "Non. Vous pouvez choisir la réintégration ou une indemnité de 15 à 45 jours de salaire par année d’ancienneté, avec un minimum de trois mois."}]$t$::jsonb),
  ($t$indemnizacao-por-despedimento$t$, 'fr', $t$indemnite-de-licenciement-au-portugal$t$, $t$Indemnité de licenciement$t$, $t$Indemnité de licenciement au Portugal : comment la calculer$t$, $t$Comment se calcule l’indemnité de licenciement au Portugal : licenciement collectif, suppression de poste, fin de CDD et licenciement abusif.$t$, $t$Guide · Droit du travail$t$, $t$Indemnité de licenciement : combien vous est dû$t$, $t$Au Portugal, tous les licenciements ne donnent pas droit à une indemnité. Y ouvrent droit le licenciement collectif, la suppression de poste, l’inadaptation et la fin d’un CDD à l’initiative de l’entreprise. Depuis mai 2023, l’indemnité est de 14 jours de salaire de base et de primes d’ancienneté par année d’ancienneté en cas de licenciement collectif ou de suppression de poste, et de 24 jours à la fin d’un CDD. Pour les contrats anciens, le calcul combine des règles différentes selon les périodes.$t$, $t$## Indemnité légale et dommages et intérêts
- **Indemnité (compensação) :** due lorsque le contrat prend fin pour des raisons liées à l’entreprise ou à l’arrivée du terme, sans faute de quiconque.
- **Dommages et intérêts (indemnização) :** dus lorsque le licenciement est illicite, ou lorsque le salarié rompt le contrat pour juste cause. Entre 15 et 45 jours par an, avec un minimum de trois mois (voir [licenciement abusif](/fr/guides/licenciement-abusif-au-portugal) et [rupture pour juste cause](/fr/guides/rupture-pour-juste-cause-au-portugal)).

## Montant de l’indemnité
- **Licenciement collectif, suppression de poste ou inadaptation :** 14 jours de salaire de base et de primes d’ancienneté par année complète, comptés depuis mai 2023.
- **Fin d’un CDD :** 24 jours par année complète, également depuis mai 2023 (voir [contrat à durée déterminée](/fr/guides/contrat-a-duree-determinee-au-portugal)).
- Les fractions d’année comptent au prorata.

## Contrats anciens
La loi a changé en 2012, en 2013 et en 2023, et chaque période a sa propre règle. Un contrat commencé avant novembre 2012 se calcule par tranches : les années les plus anciennes valent plus de jours par an que les récentes. Il existe aussi des plafonds pour le montant total et pour le salaire pris en compte.

## Ce qui ne donne pas droit à une indemnité
- Le licenciement pour juste cause, s’il est licite.
- La rupture pendant la [période d’essai](/fr/guides/periode-d-essai-au-portugal).
- La démission du salarié (voir [démission et préavis](/fr/guides/demission-preavis-au-portugal)).

## N’oubliez pas le solde de tout compte
En plus de l’indemnité, vous percevez toujours les congés, les primes et les autres sommes dues. Voir [solde de tout compte](/fr/guides/solde-de-tout-compte-au-portugal).

## Rupture d’un commun accord
Lorsque l’entreprise et le salarié conviennent de mettre fin au contrat, le montant se négocie. Avant de signer, vérifiez si l’accord permet de percevoir l’allocation chômage.$t$, $t$[{"q": "Combien je reçois par année d’ancienneté en cas de licenciement collectif ?", "a": "Depuis mai 2023, 14 jours de salaire de base et de primes d’ancienneté par année complète. Les années antérieures se calculent selon les règles en vigueur à chaque période, en principe plus favorables pour les années anciennes."}, {"q": "La fin d’un CDD donne-t-elle droit à une indemnité ?", "a": "Oui, lorsque le contrat prend fin à l’initiative de l’entreprise : 24 jours par année complète d’ancienneté, depuis mai 2023. Si c’est le salarié qui ne souhaite pas renouveler, il n’y a pas d’indemnité."}]$t$::jsonb),
  ($t$rescisao-com-justa-causa$t$, 'fr', $t$rupture-pour-juste-cause-au-portugal$t$, $t$Rupture pour juste cause$t$, $t$Rupture pour juste cause par le salarié au Portugal$t$, $t$Quand le salarié peut rompre son contrat pour juste cause au Portugal : salaires impayés, harcèlement, délai de 30 jours, indemnité et allocation chômage.$t$, $t$Guide · Droit du travail$t$, $t$Rupture pour juste cause : partir avec droit à indemnité$t$, $t$Au Portugal, le salarié peut mettre fin au contrat immédiatement, sans préavis, lorsque l’entreprise manque gravement à ses obligations. Les cas les plus fréquents sont les salaires impayés, le harcèlement et la violation de ses droits. La rupture se notifie par écrit, dans les 30 jours suivant la connaissance des faits. Si la juste cause est reconnue, le salarié a droit à une indemnité et à l’allocation chômage.$t$, $t$## Motifs
- Le non-paiement ponctuel du salaire. Lorsque les salaires sont impayés depuis 60 jours, la loi présume que le manquement est fautif.
- La violation fautive des garanties légales ou conventionnelles du salarié, comme baisser le salaire ou modifier les fonctions sans accord.
- Une sanction disciplinaire abusive.
- L’absence de conditions de santé et de sécurité au travail.
- Les atteintes à l’intégrité physique ou morale, à la liberté, à l’honneur ou à la dignité, y compris le [harcèlement](/fr/guides/harcelement-au-travail-au-portugal).

## Comment procéder
- Une lettre à l’entreprise, de préférence recommandée avec accusé de réception, décrivant les faits précis qui justifient la rupture.
- Délai : 30 jours à compter de la connaissance des faits. Seuls les faits indiqués dans la lettre pourront être invoqués devant le tribunal.
- Aucun préavis n’est nécessaire.

## Ce que vous pouvez obtenir
- Une indemnité de 15 à 45 jours de salaire de base et de primes d’ancienneté par année d’ancienneté, avec un minimum de trois mois, fixée par le tribunal si l’entreprise ne la paie pas.
- Le [solde de tout compte](/fr/guides/solde-de-tout-compte-au-portugal), y compris les salaires impayés.
- L’allocation chômage : la rupture pour juste cause compte comme chômage involontaire. La Sécurité sociale peut demander la preuve des motifs, comme une attestation de l’inspection du travail (ACT) sur les salaires impayés.

## Attention
Si le tribunal conclut qu’il n’y avait pas de juste cause, la rupture vaut démission sans préavis et le salarié peut devoir indemniser l’entreprise. La lettre doit donc être solidement motivée (voir [démission et préavis](/fr/guides/demission-preavis-au-portugal)).

## Quand consulter une avocate
Avant d’envoyer la lettre : la façon de décrire les faits décide de l’issue. Voir le domaine [Droit du travail](/fr/services/droit-du-travail).$t$, $t$[{"q": "Après combien de mois de salaires impayés puis-je rompre pour juste cause ?", "a": "Vous pouvez rompre dès qu’il y a un défaut de paiement fautif. Lorsque les salaires sont impayés depuis 60 jours, la loi présume que le manquement est fautif, ce qui facilite la preuve."}, {"q": "Ai-je droit à l’allocation chômage si je romps pour juste cause ?", "a": "Oui. La rupture pour juste cause à l’initiative du salarié compte comme chômage involontaire, à condition de remplir la condition de cotisations et de prouver les motifs."}]$t$::jsonb),
  ($t$demissao-aviso-previo$t$, 'fr', $t$demission-preavis-au-portugal$t$, $t$Démission et préavis$t$, $t$Démission au Portugal : préavis, lettre et solde de tout compte$t$, $t$Comment démissionner au Portugal : préavis de 30 ou 60 jours (15 ou 30 en CDD), lettre de démission, ce qui se passe sans préavis et solde de tout compte.$t$, $t$Guide · Droit du travail$t$, $t$Démission : préavis et comment quitter l’entreprise$t$, $t$Au Portugal, le salarié peut démissionner à tout moment, sans motif, à condition de respecter le préavis. En CDI, le préavis est de 30 jours jusqu’à deux ans d’ancienneté et de 60 jours au-delà. En CDD, il est de 30 jours si le contrat dure six mois ou plus et de 15 jours s’il est plus court. Celui qui démissionne perçoit le solde de tout compte, mais n’a pas droit à une indemnité ni, en règle générale, à l’allocation chômage.$t$, $t$## Préavis
- **CDI :** 30 jours jusqu’à deux ans d’ancienneté ; 60 jours au-delà. La convention collective ou le contrat individuel peuvent porter le préavis jusqu’à six mois pour les postes de direction ou à forte responsabilité.
- **CDD :** 30 jours si le contrat dure six mois ou plus ; 15 jours s’il est plus court.
- Pendant la [période d’essai](/fr/guides/periode-d-essai-au-portugal), il n’y a en principe pas de préavis.

## La lettre de démission
- Par écrit, en indiquant la date à partir de laquelle vous cessez de travailler.
- Remise en main propre, avec une copie signée par l’entreprise, ou envoyée en recommandé avec accusé de réception.
- Vous pouvez revenir sur votre démission, par écrit, jusqu’au septième jour suivant sa réception par l’entreprise, sauf si votre signature a été certifiée en personne.

## Et sans préavis ?
Le salarié doit verser à l’entreprise une indemnité égale au salaire de base et aux primes d’ancienneté correspondant au préavis non effectué. L’entreprise peut déduire ce montant du solde de tout compte et peut aussi réclamer d’autres préjudices qu’elle prouve.

## Ce que vous percevez
Le [solde de tout compte](/fr/guides/solde-de-tout-compte-au-portugal) : congés non pris, congés et primes au prorata, heures de formation non dispensées. Il n’y a pas d’indemnité d’ancienneté.

## Si l’entreprise est en faute
Si vous partez parce que l’entreprise ne paie pas les salaires ou viole vos droits, ne présentez pas une simple démission : vous pouvez avoir droit à partir avec une indemnité et l’allocation chômage. Voir [rupture pour juste cause](/fr/guides/rupture-pour-juste-cause-au-portugal).$t$, $t$[{"q": "Puis-je partir avant la fin du préavis si l’entreprise accepte ?", "a": "Oui. Si l’entreprise accepte de vous dispenser du préavis, faites-le confirmer par écrit, pour qu’aucune indemnité ne soit déduite du solde de tout compte."}, {"q": "Celui qui démissionne a-t-il droit à l’allocation chômage ?", "a": "En règle générale, non, car le chômage est volontaire. L’exception est la rupture pour juste cause, par exemple pour salaires impayés."}]$t$::jsonb),
  ($t$contas-finais-fim-do-contrato$t$, 'fr', $t$solde-de-tout-compte-au-portugal$t$, $t$Solde de tout compte$t$, $t$Solde de tout compte au Portugal : ce que l’employeur doit payer$t$, $t$Ce que vous percevez à la fin d’un contrat de travail au Portugal : congés non pris, prorata de congés, primes de vacances et de Noël, formation et délai pour réclamer.$t$, $t$Guide · Droit du travail$t$, $t$Solde de tout compte : ce que vous percevez à la fin du contrat$t$, $t$Lorsque le contrat de travail prend fin au Portugal, par licenciement, démission ou arrivée du terme, l’entreprise doit verser le solde de tout compte. Il comprend les congés acquis et non pris, le prorata de congés, de prime de vacances et de prime de Noël de l’année du départ, et les heures de formation non dispensées. Le salarié dispose d’un an, à compter du lendemain de la fin du contrat, pour réclamer ce qui n’a pas été payé.$t$, $t$## Ce que comprend le solde de tout compte
- **Le salaire** des jours travaillés le dernier mois.
- **Les congés acquis et non pris** au 1er janvier de l’année, avec la prime de vacances correspondante.
- **Le prorata de l’année du départ :** congés, prime de vacances et prime de Noël, au prorata du temps travaillé cette année-là.
- **Les heures de formation** non dispensées : le salarié a droit à 40 heures de formation par an, et les heures manquantes sont payées à la fin du contrat, dans certaines limites.
- **Les heures supplémentaires, le travail de nuit ou d’autres sommes** dues (voir [heures supplémentaires](/fr/guides/heures-supplementaires-au-portugal)).
- **L’indemnité**, lorsque la loi la prévoit (voir [indemnité de licenciement](/fr/guides/indemnite-de-licenciement-au-portugal)).

## Un exemple simple
Celui qui part le 30 juin, sans congés restants de l’année précédente, perçoit la moitié des congés, de la prime de vacances et de la prime de Noël de l’année, en plus du salaire de juin. Voir [congés et primes](/fr/guides/conges-payes-et-primes-au-portugal).

## Documents à remettre par l’entreprise
- Un certificat de travail, avec les dates et les fonctions exercées.
- L’attestation de situation de chômage, lorsque le chômage est involontaire.

## Délai pour réclamer
Les créances salariales se prescrivent un an après le lendemain de la fin du contrat. Vous pouvez réclamer par écrit, saisir l’inspection du travail (ACT) ou le tribunal.

## Attention aux reçus pour solde de tout compte
Signer une déclaration indiquant que vous n’avez « plus rien à recevoir » peut compliquer des réclamations ultérieures. Vérifiez les montants avant de signer.$t$, $t$[{"q": "L’entreprise peut-elle payer le solde de tout compte plus tard ?", "a": "Le solde de tout compte doit être payé à la fin du contrat. Sinon, le salarié peut réclamer par écrit, saisir l’ACT ou le tribunal, dans un délai d’un an."}, {"q": "Si je n’ai pas pris mes congés, je les perds en partant ?", "a": "Non. Les congés acquis et non pris sont payés à la fin du contrat, avec la prime correspondante, en plus du prorata de l’année du départ."}]$t$::jsonb),
  ($t$ferias-subsidio-de-ferias-e-natal$t$, 'fr', $t$conges-payes-et-primes-au-portugal$t$, $t$Congés et primes$t$, $t$Congés payés, prime de vacances et prime de Noël au Portugal$t$, $t$Combien de jours de congés au Portugal, règles la première année et pour les contrats courts, calcul de la prime de vacances et date de versement de la prime de Noël.$t$, $t$Guide · Droit du travail$t$, $t$Congés payés, prime de vacances et prime de Noël$t$, $t$Au Portugal, le salarié a droit à 22 jours ouvrés de congés payés par an, acquis le 1er janvier au titre du travail de l’année précédente. Il perçoit aussi une prime de vacances et une prime de Noël, chacune égale à un mois de salaire. L’année de l’embauche, les règles sont différentes : il a droit à deux jours ouvrés par mois complet, jusqu’à 20 jours, qu’il peut prendre au bout de six mois.$t$, $t$## Congés
- 22 jours ouvrés par an, pris dans l’année où ils sont acquis.
- **L’année de l’embauche :** 2 jours ouvrés par mois complet, jusqu’à 20 jours, pris après six mois complets de travail.
- **Contrats de moins de six mois :** 2 jours ouvrés par mois complet, pris avant la fin du contrat.
- Les dates se fixent d’un commun accord. À défaut, l’entreprise les fixe entre le 1er mai et le 31 octobre, sauf règles différentes de la convention collective.
- Les congés ne peuvent pas être échangés contre de l’argent, sauf à la fin du contrat.

## Prime de vacances
- Égale au salaire de base et aux autres éléments liés au mode d’exécution du travail, comme la prime d’équipe.
- Elle est en principe versée avant le début des congés, ou au prorata lorsque les congés sont pris en plusieurs fois.

## Prime de Noël
- Égale à un mois de salaire, versée au plus tard le 15 décembre.
- L’année de l’embauche, l’année de fin du contrat et en cas de suspension du contrat, elle est proportionnelle au temps de service.

## Versement mensuel
Le paiement des primes en douzièmes, réparti sur les 12 mois, n’est possible que d’un commun accord ou si la convention collective le permet.

## À la fin du contrat
Les congés non pris et les prorata sont payés dans le [solde de tout compte](/fr/guides/solde-de-tout-compte-au-portugal).

## Travail saisonnier
Ceux qui travaillent seulement en haute saison ont aussi droit aux congés et primes au prorata. Voir [travail saisonnier en Algarve](/fr/guides/travail-saisonnier-en-algarve).$t$, $t$[{"q": "J’ai commencé en mars. Combien de jours de congés ai-je cette année ?", "a": "Deux jours ouvrés par mois complet, jusqu’à 20 jours, que vous pouvez prendre à partir de septembre, au bout de six mois. L’année suivante, le 1er janvier, vous acquérez les 22 jours ouvrés."}, {"q": "L’entreprise peut-elle m’imposer des dates de congés ?", "a": "À défaut d’accord, l’entreprise peut fixer les congés entre le 1er mai et le 31 octobre, sauf disposition contraire de la convention collective. En dehors de cette période, seulement d’un commun accord."}]$t$::jsonb),
  ($t$horas-extra$t$, 'fr', $t$heures-supplementaires-au-portugal$t$, $t$Heures supplémentaires$t$, $t$Heures supplémentaires au Portugal : majorations et limites$t$, $t$Comment sont payées les heures supplémentaires au Portugal : majorations de 25 % à 100 %, règles au-delà de 100 heures par an, plafonds, banque d’heures et réclamation.$t$, $t$Guide · Droit du travail$t$, $t$Heures supplémentaires : combien elles valent et quelles limites$t$, $t$Au Portugal, le travail effectué en dehors de l’horaire normal est du travail supplémentaire et doit être payé avec une majoration. Jusqu’à 100 heures par an, la majoration est de 25 % pour la première heure et de 37,5 % pour les suivantes un jour ouvrable, et de 50 % un jour de repos ou férié. Au-delà de 100 heures par an, elle passe à 50 %, 75 % et 100 %. La loi fixe des plafonds : en règle générale, 175 heures par an dans les entreprises de moins de 50 salariés et 150 dans les autres.$t$, $t$## Majorations
- **Jusqu’à 100 heures par an, jour ouvrable :** plus 25 % pour la première heure ou fraction et plus 37,5 % pour les suivantes.
- **Jusqu’à 100 heures par an, repos hebdomadaire ou jour férié :** plus 50 % par heure.
- **Au-delà de 100 heures par an, jour ouvrable :** plus 50 % pour la première heure et plus 75 % pour les suivantes.
- **Au-delà de 100 heures par an, repos hebdomadaire ou jour férié :** plus 100 % par heure.
- La convention collective peut prévoir d’autres taux.

## Plafonds
- 175 heures par an dans les micro et petites entreprises et 150 heures dans les moyennes et grandes, sauf disposition de la convention collective.
- En règle générale, jusqu’à 2 heures par jour normal de travail.
- Les heures supplémentaires doivent être demandées préalablement et expressément par l’entreprise, ou effectuées d’une façon qu’elle ne peut ignorer.

## Repos compensateur
Celui qui travaille le jour de repos hebdomadaire obligatoire a droit à un jour de repos payé dans l’un des trois jours ouvrables suivants.

## Banque d’heures et aménagement du temps de travail
Dans certains régimes, comme la banque d’heures prévue par la convention collective ou approuvée par le groupe de salariés, les heures en plus sont compensées par du temps libre ou payées selon les règles de ce régime, et non comme heures supplémentaires.

## Prouver et réclamer
- L’entreprise doit tenir un registre du temps de travail, auquel le salarié peut avoir accès.
- Gardez vos propres preuves : plannings, messages et relevés d’entrée et de sortie.
- Vous pouvez saisir l’inspection du travail (ACT) ou le tribunal, jusqu’à un an après la fin du contrat (voir [solde de tout compte](/fr/guides/solde-de-tout-compte-au-portugal)).

## Hôtellerie et restauration
Ce sont des secteurs aux horaires longs en haute saison. Voir [travail saisonnier en Algarve](/fr/guides/travail-saisonnier-en-algarve).$t$, $t$[{"q": "L’entreprise peut-elle refuser de payer des heures qu’elle n’a pas demandées ?", "a": "Oui, si le travail n’a pas été demandé par l’entreprise. Mais si elle savait et acceptait que le salarié reste au-delà de l’horaire, ces heures comptent comme heures supplémentaires."}, {"q": "Puis-je refuser de faire des heures supplémentaires ?", "a": "En règle générale, le salarié doit les effectuer, sauf s’il demande une dispense pour des motifs valables. Il existe des exceptions, par exemple pour les salariées enceintes et les parents de jeunes enfants, sous certaines conditions."}]$t$::jsonb),
  ($t$contrato-a-termo$t$, 'fr', $t$contrat-a-duree-determinee-au-portugal$t$, $t$Contrat à durée déterminée$t$, $t$CDD au Portugal : durée, renouvellements et indemnité$t$, $t$Règles du contrat à durée déterminée au Portugal : motifs admis, durée maximale, renouvellements, préavis de non-renouvellement, indemnité et requalification en CDI.$t$, $t$Guide · Droit du travail$t$, $t$Contrat à durée déterminée : règles, renouvellements et requalification$t$, $t$Au Portugal, le CDD n’est valable que pour des besoins temporaires de l’entreprise, comme remplacer un salarié absent, faire face à un surcroît exceptionnel d’activité ou une activité saisonnière, et le motif doit être précisé concrètement dans le contrat. Le CDD à terme précis dure au maximum deux ans, avec jusqu’à trois renouvellements ; le CDD à terme imprécis, jusqu’à quatre ans. Si ces règles ne sont pas respectées, le contrat est considéré comme un CDI.$t$, $t$## Motifs admis
- Le remplacement d’un salarié absent ou empêché.
- Une activité saisonnière ou au cycle annuel irrégulier, comme la haute saison touristique (voir [travail saisonnier en Algarve](/fr/guides/travail-saisonnier-en-algarve)).
- Un surcroît exceptionnel d’activité.
- L’exécution d’une tâche ou d’un chantier déterminé et non durable.
- Le démarrage d’une entreprise ou d’un établissement, sous conditions, et l’embauche de chômeurs de très longue durée.

## Forme
Le contrat doit être écrit et indiquer le terme et le motif, avec les faits concrets qui le justifient. Une formule générale comme « surcroît de travail » ne suffit pas.

## Durée et renouvellements
- **Terme précis :** jusqu’à deux ans, renouvellements compris. Il peut être renouvelé jusqu’à trois fois, et la durée totale des renouvellements ne peut pas dépasser la durée initiale.
- **Terme imprécis :** dure tant que dure le motif, jusqu’à quatre ans.
- Au-delà de ces limites, le contrat devient un CDI.

## Fin du contrat
- En CDD à terme précis, l’entreprise doit notifier le non-renouvellement par écrit 15 jours à l’avance ; le salarié, 8 jours. À défaut, le contrat se renouvelle automatiquement, si le renouvellement est permis.
- Si l’entreprise met fin au contrat, le salarié a droit à une indemnité de 24 jours de salaire de base et de primes d’ancienneté par année complète, depuis mai 2023 (voir [indemnité de licenciement](/fr/guides/indemnite-de-licenciement-au-portugal)).
- Il perçoit aussi le [solde de tout compte](/fr/guides/solde-de-tout-compte-au-portugal).

## Quand le contrat devient un CDI
- Absence de contrat écrit, de motif ou de justification concrète.
- Motif faux ou ne correspondant pas à un besoin temporaire.
- Dépassement de la durée maximale ou du nombre de renouvellements.
- Poursuite du travail après la fin du contrat sans nouvel accord, dans certaines situations.

## Période d’essai
Le CDD comporte aussi une période d’essai, plus courte (voir [période d’essai](/fr/guides/periode-d-essai-au-portugal)).$t$, $t$[{"q": "Combien de fois un CDD peut-il être renouvelé ?", "a": "Jusqu’à trois fois, avec une durée totale maximale de deux ans. La durée cumulée des renouvellements ne peut pas dépasser celle du contrat initial."}, {"q": "Ai-je droit à une indemnité à la fin de mon CDD ?", "a": "Oui, si c’est l’entreprise qui ne renouvelle pas : 24 jours de salaire de base et de primes d’ancienneté par année complète, depuis mai 2023. Si c’est le salarié qui ne souhaite pas renouveler, il n’y a pas d’indemnité."}]$t$::jsonb),
  ($t$trabalho-sazonal-algarve$t$, 'fr', $t$travail-saisonnier-en-algarve$t$, $t$Travail saisonnier en Algarve$t$, $t$Travail saisonnier en Algarve : contrat, horaires et droits$t$, $t$Droits des travailleurs de haute saison en Algarve : CDD et contrats très courts, horaires, heures supplémentaires, congés, fin de saison et allocation chômage.$t$, $t$Guide · Droit du travail$t$, $t$Travail saisonnier en Algarve : ce que dit la loi$t$, $t$En Algarve, l’hôtellerie, la restauration et le tourisme embauchent de nombreux travailleurs pour la seule haute saison. Le travail saisonnier est un motif valable de CDD, mais les saisonniers ont les mêmes droits que les autres : contrat écrit, repos hebdomadaire, paiement des heures supplémentaires, congés et primes au prorata et, en fin de saison, indemnité et accès à l’allocation chômage s’ils remplissent les conditions.$t$, $t$## Quel contrat
- **CDD pour activité saisonnière :** écrit, avec le motif expliqué (voir [contrat à durée déterminée](/fr/guides/contrat-a-duree-determinee-au-portugal)).
- **Contrat de très courte durée :** pour une activité agricole saisonnière ou des événements touristiques, jusqu’à 35 jours, sans écrit mais avec déclaration à la Sécurité sociale. Le total de ces contrats avec la même entreprise ne peut pas dépasser 70 jours de travail par an. Au-delà, le contrat est réputé conclu pour six mois.
- Travailler sans contrat ni cotisations ne supprime pas vos droits : la relation de travail peut être reconnue par l’inspection du travail (ACT) ou le tribunal.

## Convention collective
L’hôtellerie et la restauration en Algarve relèvent en principe de conventions collectives du secteur, qui peuvent prévoir des salaires minimaux par catégorie, des primes et des règles d’horaires plus favorables que la loi. Demandez à l’entreprise laquelle s’applique et vérifiez les grilles.

## Horaires et repos
- Horaire normal : en règle générale, jusqu’à 8 heures par jour et 40 par semaine, sauf régime d’aménagement ou banque d’heures.
- Au moins un jour de repos hebdomadaire et une pause quotidienne.
- Le travail au-delà de l’horaire relève des [heures supplémentaires](/fr/guides/heures-supplementaires-au-portugal), payées avec majoration.

## Fin de saison
- Une indemnité de 24 jours par année d’ancienneté, au prorata de la durée du contrat, si l’entreprise ne renouvelle pas.
- Le [solde de tout compte](/fr/guides/solde-de-tout-compte-au-portugal) : prorata de congés, de prime de vacances et de prime de Noël (voir [congés et primes](/fr/guides/conges-payes-et-primes-au-portugal)).
- L’attestation de situation de chômage, pour demander l’allocation chômage, si vous avez suffisamment cotisé.

## Travailleurs étrangers
Ils ont les mêmes droits, quelle que soit leur nationalité. L’entreprise doit vérifier que le travailleur est autorisé à travailler au Portugal.

## Pour les employeurs
Bien embaucher en haute saison évite les problèmes en fin de saison. Voir [embaucher un salarié](/fr/guides/embaucher-un-salarie-au-portugal).$t$, $t$[{"q": "J’ai travaillé toute la saison sans contrat écrit. Ai-je des droits ?", "a": "Oui. La relation de travail ne dépend pas d’un document signé. Vous pouvez saisir l’ACT ou réclamer au tribunal les salaires, congés et primes impayés, jusqu’à un an après la fin du travail."}, {"q": "Ai-je droit à l’allocation chômage en fin de saison ?", "a": "Si le contrat a pris fin à l’initiative de l’entreprise et que vous remplissez la condition de cotisations exigée par la Sécurité sociale, oui. La demande se fait dans un délai de 90 jours."}]$t$::jsonb),
  ($t$periodo-experimental$t$, 'fr', $t$periode-d-essai-au-portugal$t$, $t$Période d’essai$t$, $t$Période d’essai au Portugal : durée, préavis et droits$t$, $t$Durée de la période d’essai au Portugal (90, 180 ou 240 jours ; 15 ou 30 en CDD), préavis, réduction pour stage ou contrat antérieur et droits du salarié.$t$, $t$Guide · Droit du travail$t$, $t$Période d’essai : combien de temps et ce qui peut arriver$t$, $t$Pendant la période d’essai au Portugal, l’entreprise comme le salarié peuvent mettre fin au contrat sans juste cause et sans indemnité. En CDI, elle dure en principe 90 jours, 180 jours pour les postes techniquement complexes ou à forte responsabilité et 240 jours pour les postes de direction. En CDD, elle dure 30 jours si le contrat est d’au moins six mois et 15 jours s’il est plus court. Au-delà de 60 jours d’essai, celui qui met fin au contrat doit respecter un préavis.$t$, $t$## Durée
- **CDI :** 90 jours pour la plupart des salariés ; 180 jours pour les postes techniquement complexes, à forte responsabilité ou exigeant une qualification particulière, ainsi que pour les chômeurs de longue durée ; 240 jours pour les postes de direction ou de cadre supérieur.
- **CDD :** 30 jours si le contrat dure six mois ou plus ; 15 jours s’il est plus court, ou en CDD à terme imprécis dont la durée prévue ne dépasse pas cette limite.
- La convention collective ou le contrat écrit peuvent réduire la période d’essai, mais pas l’allonger.

## Réduction ou suppression
La période d’essai est réduite ou supprimée lorsque le salarié a déjà exercé les mêmes fonctions, par exemple en CDD ou lors d’un stage professionnel évalué positivement, selon la durée de ce travail antérieur.

## Préavis pour mettre fin au contrat
- Jusqu’à 60 jours d’essai : sans préavis.
- Plus de 60 jours : 7 jours de préavis.
- Plus de 120 jours : 15 jours de préavis.
- À défaut, le salaire correspondant au préavis manquant est dû.

## Limites
La liberté de rompre n’est pas absolue : la rupture ne peut être ni discriminatoire ni abusive, par exemple pour cause de grossesse. Pour les chômeurs de longue durée, l’entreprise doit informer l’inspection du travail (ACT) de la rupture.

## Ce que vous percevez
Même pendant la période d’essai, le salarié perçoit le salaire des jours travaillés et le prorata de congés et de primes. Voir [solde de tout compte](/fr/guides/solde-de-tout-compte-au-portugal).

## Voir aussi
[Contrat à durée déterminée](/fr/guides/contrat-a-duree-determinee-au-portugal) et [licencié : que faire](/fr/guides/licencie-au-portugal-que-faire).$t$, $t$[{"q": "L’entreprise peut-elle me licencier pendant la période d’essai sans motif ?", "a": "Oui, en principe, sans juste cause ni indemnité. Mais pas pour des motifs discriminatoires, et au-delà de 60 jours d’essai elle doit respecter un préavis."}, {"q": "Le stage que j’ai fait dans la même entreprise compte-t-il pour la période d’essai ?", "a": "Il peut compter. Un stage professionnel évalué positivement, dans les mêmes fonctions, réduit ou supprime la période d’essai, selon sa durée."}]$t$::jsonb),
  ($t$assedio-no-trabalho$t$, 'fr', $t$harcelement-au-travail-au-portugal$t$, $t$Harcèlement au travail$t$, $t$Harcèlement au travail au Portugal : définition et recours$t$, $t$Le harcèlement moral ou sexuel au travail en droit portugais : preuves à réunir, plainte à l’ACT, indemnisation, rupture pour juste cause et protection.$t$, $t$Guide · Droit du travail$t$, $t$Harcèlement au travail : de quoi s’agit-il et comment réagir$t$, $t$Le harcèlement est un comportement non désiré, répété ou non, qui a pour objet ou pour effet de perturber ou de gêner la personne, de porter atteinte à sa dignité ou de créer un environnement intimidant, hostile, dégradant, humiliant ou déstabilisant. Il est interdit au Portugal et peut être moral ou sexuel. La victime a droit à une indemnisation, peut saisir l’inspection du travail (ACT) et peut rompre son contrat pour juste cause. La loi protège ceux qui signalent les faits et les témoins contre les représailles.$t$, $t$## Exemples
- Humiliations, cris et critiques systématiques devant les collègues.
- Mise à l’écart : ne plus donner de travail, retirer des fonctions, exclure des réunions.
- Tâches impossibles, inutiles ou très en dessous des fonctions.
- Pressions pour pousser le salarié à démissionner.
- Remarques, invitations ou contacts à caractère sexuel non désirés.

## Réunir des preuves
- Notez les dates, les faits, les mots employés et les personnes présentes.
- Conservez les e-mails, messages et documents.
- Identifiez les témoins.
- Les certificats médicaux ou psychologiques aident à prouver les effets sur la santé.

## Ce que vous pouvez faire
- **Signaler en interne**, selon le code de conduite que les entreprises de sept salariés ou plus doivent avoir.
- **Saisir l’ACT**, qui peut contrôler l’entreprise et infliger des amendes.
- **[Rompre pour juste cause](/fr/guides/rupture-pour-juste-cause-au-portugal)**, avec droit à une indemnité et à l’allocation chômage.
- **Agir en justice**, pour demander réparation des préjudices matériels et moraux.
- Lorsque les faits constituent une infraction, comme des menaces, de la contrainte ou du harcèlement sexuel, une plainte pénale est aussi possible.

## Protection de ceux qui signalent
Le salarié qui signale les faits et les témoins ne peuvent pas être sanctionnés pour cette raison, sauf mauvaise foi. Une sanction infligée dans l’année qui suit le signalement est présumée abusive.

## Quand consulter une avocate
Avant de quitter l’entreprise ou d’envoyer des courriers formels : la stratégie et les preuves décident de l’issue. Voir le domaine [Droit du travail](/fr/services/droit-du-travail).$t$, $t$[{"q": "Un seul incident peut-il constituer du harcèlement ?", "a": "Oui. La loi n’exige pas de répétition : un comportement grave qui porte atteinte à la dignité du salarié ou crée un environnement hostile peut suffire. En pratique, la plupart des cas concernent des comportements répétés."}, {"q": "Si je porte plainte, l’entreprise peut-elle me licencier ?", "a": "Pas à cause de la plainte. La loi protège ceux qui signalent et les témoins, et une sanction infligée dans l’année qui suit le signalement est présumée abusive."}]$t$::jsonb),
  ($t$acidente-de-trabalho$t$, 'fr', $t$accident-du-travail-au-portugal$t$, $t$Accident du travail$t$, $t$Accident du travail au Portugal : démarches, assurance, indemnités$t$, $t$Que faire après un accident du travail au Portugal : déclaration, assurance obligatoire, accident de trajet, incapacité, indemnités et tribunal du travail.$t$, $t$Guide · Droit du travail$t$, $t$Accident du travail : démarches, assurance et indemnisation$t$, $t$Au Portugal, toutes les entreprises doivent avoir une assurance accidents du travail. Après un accident, le salarié doit le déclarer à l’entreprise, en règle générale dans les 48 heures, et l’entreprise le déclare à l’assureur. L’assureur prend en charge les soins et indemnise la période d’incapacité. En cas de désaccord, par exemple sur le taux d’incapacité, l’affaire est portée devant le tribunal du travail, avec l’intervention du ministère public.$t$, $t$## Ce qu’est un accident du travail
- L’accident survenu sur le lieu et pendant le temps de travail qui cause une lésion, une maladie ou le décès.
- Aussi l’accident sur le trajet entre le domicile et le travail, sous conditions.
- Et d’autres cas, comme les accidents lors de déplacements professionnels ou de formations.

## Que faire
- Recevez les soins nécessaires et conservez les documents médicaux.
- Déclarez l’accident à l’entreprise, oralement ou par écrit, en règle générale dans les 48 heures.
- Identifiez les témoins.
- L’entreprise déclare l’accident à l’assureur, qui suit ensuite le traitement.

## Ce que paie l’assureur
- Les soins médicaux, médicaments, transports et rééducation.
- **Incapacité temporaire :** une indemnité calculée sur le salaire, en principe 70 % pendant les 12 premiers mois et 75 % ensuite, en cas d’incapacité totale.
- **Incapacité permanente :** une rente ou un capital, selon le taux.
- En cas de décès, des rentes aux proches et les frais d’obsèques.

## En cas de désaccord
- La procédure commence au tribunal du travail, par une phase de conciliation dirigée par le ministère public, qui peut représenter le salarié.
- À défaut d’accord, une phase contentieuse suit, avec expertises médicales et décision du juge.
- Délai : le droit d’agir s’éteint un an après la notification officielle de la guérison ou consolidation.

## Si l’entreprise n’était pas assurée
L’entreprise est directement responsable. Si elle ne paie pas, le Fonds des accidents du travail peut prendre en charge les prestations.

## Protection de l’emploi
Le salarié accidenté ne peut pas être licencié à cause de l’accident, et l’entreprise doit adapter ses fonctions en cas d’incapacité partielle. Voir [licenciement abusif](/fr/guides/licenciement-abusif-au-portugal).$t$, $t$[{"q": "Un accident sur le trajet du travail est-il un accident du travail ?", "a": "Il peut l’être, s’il survient sur le trajet habituel entre le domicile et le lieu de travail, sans détour ni interruption injustifiés."}, {"q": "De combien de temps je dispose pour réclamer une indemnisation ?", "a": "Le droit d’agir s’éteint un an après la notification officielle de la guérison ou consolidation au salarié. Mieux vaut ne pas attendre la fin de ce délai."}]$t$::jsonb),
  ($t$contratar-trabalhador-obrigacoes$t$, 'fr', $t$embaucher-un-salarie-au-portugal$t$, $t$Embaucher un salarié$t$, $t$Embaucher un salarié au Portugal : obligations de l’employeur$t$, $t$Embaucher au Portugal : contrat, déclaration à la Sécurité sociale, assurance accidents du travail, information du salarié et travailleurs étrangers.$t$, $t$Guide · Droit du travail$t$, $t$Embaucher un salarié : les obligations de l’entreprise$t$, $t$Avant que le salarié ne commence, l’entreprise doit déclarer l’embauche à la Sécurité sociale et avoir une assurance accidents du travail. Elle doit aussi informer le salarié par écrit des éléments essentiels du contrat, appliquer la convention collective du secteur s’il en existe une, organiser la santé et la sécurité au travail et tenir un registre du temps de travail. Les erreurs les plus fréquentes, comme des CDD mal motivés, coûtent cher par la suite.$t$, $t$## Avant le premier jour
- **Déclaration d’embauche à la Sécurité sociale**, avant le début du contrat, en règle générale dans les 24 heures qui précèdent.
- **Assurance accidents du travail** couvrant le nouveau salarié (voir [accident du travail](/fr/guides/accident-du-travail-au-portugal)).
- **Contrat écrit**, obligatoire pour le CDD et dans d’autres cas, et toujours recommandé.

## Information du salarié
L’entreprise doit indiquer par écrit, entre autres, l’identité des parties, le lieu de travail, la catégorie et les fonctions, la rémunération, l’horaire, la durée des congés, la période d’essai, les préavis et la convention collective applicable.

## Choisir le bon contrat
- Le CDI, qui est la règle.
- Le [CDD](/fr/guides/contrat-a-duree-determinee-au-portugal), seulement pour des besoins temporaires et avec le motif concret écrit.
- Le contrat de très courte durée, pour les pics saisonniers (voir [travail saisonnier en Algarve](/fr/guides/travail-saisonnier-en-algarve)).

## Pendant le contrat
- Payer au moins le salaire minimum national, ou le montant de la convention collective s’il est supérieur.
- Tenir le registre du temps de travail et payer les [heures supplémentaires](/fr/guides/heures-supplementaires-au-portugal).
- Services de santé et sécurité au travail et visites de médecine du travail.
- 40 heures de formation par an et par salarié.
- Un code de conduite contre le harcèlement, dans les entreprises de sept salariés ou plus.

## Travailleurs étrangers
Vérifiez que le travailleur détient un titre l’autorisant à travailler au Portugal et gardez-en une copie. Employer une personne non autorisée peut entraîner des amendes et une responsabilité pénale.

## Quand les choses tournent mal
Pour sanctionner ou licencier, suivez la procédure. Voir [procédure disciplinaire](/fr/guides/procedure-disciplinaire-au-portugal).$t$, $t$[{"q": "Puis-je embaucher en CDD seulement pour tester un salarié ?", "a": "Non. C’est le rôle de la période d’essai. Le CDD exige un besoin temporaire concret, écrit dans le contrat ; sinon, le contrat est considéré comme un CDI."}, {"q": "Que se passe-t-il si je ne déclare pas l’embauche à la Sécurité sociale ?", "a": "C’est une infraction administrative, et la loi présume que le salarié a commencé à travailler au début de l’année civile précédente, ce qui peut entraîner un rappel de cotisations."}]$t$::jsonb),
  ($t$processo-disciplinar$t$, 'fr', $t$procedure-disciplinaire-au-portugal$t$, $t$Procédure disciplinaire$t$, $t$Procédure disciplinaire au Portugal : délais et licenciement$t$, $t$Comment fonctionne la procédure disciplinaire au Portugal : 60 jours pour l’engager, note d’accusation, réponse en 10 jours ouvrés, décision, sanctions et licenciement.$t$, $t$Guide · Droit du travail$t$, $t$Procédure disciplinaire : fonctionnement et délais$t$, $t$Pour sanctionner ou licencier pour juste cause au Portugal, l’entreprise doit suivre une procédure disciplinaire aux délais stricts. Elle dispose de 60 jours, à compter de la connaissance de la faute, pour l’engager, et la faute se prescrit un an après avoir été commise. En cas de licenciement, l’entreprise envoie une note d’accusation, le salarié a 10 jours ouvrés pour répondre et la décision doit être prise dans les 30 jours. Un vice de procédure peut rendre le licenciement illicite.$t$, $t$## Sanctions possibles
- Réprimande et réprimande inscrite au dossier.
- Sanction pécuniaire et perte de jours de congé, dans les limites légales.
- Mise à pied avec perte de salaire et d’ancienneté.
- Licenciement sans indemnité, en cas de juste cause.

La sanction doit être proportionnée à la gravité de la faute et à la culpabilité du salarié.

## Délais
- **60 jours** pour engager la procédure, à compter du moment où l’entreprise ou le supérieur doté du pouvoir disciplinaire a eu connaissance de la faute.
- **Un an** pour que la faute se prescrive, sauf si les faits constituent aussi une infraction pénale.
- **10 jours ouvrés** pour que le salarié réponde à la note d’accusation et demande des mesures d’instruction.
- **30 jours** pour la décision, après la dernière mesure d’instruction ; au-delà, le droit de sanctionner est éteint.

## Licenciement pour juste cause
- **Note d’accusation (nota de culpa) :** description détaillée des faits, avec l’intention de licencier.
- **Réponse du salarié** et mesures d’instruction, comme l’audition de témoins.
- **Décision motivée**, par écrit, notifiée au salarié.
- L’entreprise peut suspendre le salarié à titre conservatoire pendant la procédure, tout en maintenant son salaire.

## Micro-entreprises
Dans les entreprises de moins de dix salariés, certaines formalités sont simplifiées, mais la note d’accusation, la défense du salarié et la décision motivée restent obligatoires.

## Pour le salarié
Si vous recevez une note d’accusation, répondez dans le délai et indiquez vos preuves : c’est votre défense. En cas de licenciement, voir [licenciement abusif](/fr/guides/licenciement-abusif-au-portugal).

## Quand consulter une avocate
Avant d’envoyer la note d’accusation, pour l’entreprise, ou dès sa réception, pour le salarié. Voir le domaine [Droit du travail](/fr/services/droit-du-travail).$t$, $t$[{"q": "L’entreprise a découvert une faute il y a trois mois. Peut-elle encore engager une procédure ?", "a": "En règle générale, non. La procédure doit commencer dans les 60 jours suivant la connaissance de la faute par l’entreprise ou par le supérieur doté du pouvoir disciplinaire."}, {"q": "De combien de temps je dispose pour répondre à une note d’accusation ?", "a": "10 jours ouvrés. Dans votre réponse, vous pouvez présenter votre version des faits, joindre des documents et désigner des témoins."}]$t$::jsonb),
  ($t$advogado-de-trabalho$t$, 'fr', $t$avocat-droit-du-travail-au-portugal$t$, $t$Faut-il un avocat en droit du travail ?$t$, $t$Faut-il un avocat en droit du travail au Portugal ?$t$, $t$Quand un avocat en droit du travail est utile au Portugal : licenciement, rupture, sommes dues, accident, harcèlement, contrats et procédures disciplinaires.$t$, $t$Guide · Droit du travail$t$, $t$Ai-je besoin d’un avocat en droit du travail ?$t$, $t$Pas toujours. Une plainte à l’inspection du travail (ACT) peut régler des salaires impayés ou des manquements au registre, et le ministère public peut représenter les salariés dans certaines actions. L’avocat est utile lorsqu’il y a des délais courts et des décisions difficiles à défaire : un licenciement, une rupture pour juste cause, un accord de départ, une procédure disciplinaire ou une indemnisation pour accident ou harcèlement.$t$, $t$## Pour les salariés
- Analyser un licenciement et le contester dans les 60 jours (voir [licenciement abusif](/fr/guides/licenciement-abusif-au-portugal)).
- Relire un accord de rupture avant de le signer.
- Préparer une [rupture pour juste cause](/fr/guides/rupture-pour-juste-cause-au-portugal), dont la lettre décide de l’issue.
- Calculer et réclamer le [solde de tout compte](/fr/guides/solde-de-tout-compte-au-portugal), les heures supplémentaires et les indemnités.
- Les cas de [harcèlement](/fr/guides/harcelement-au-travail-au-portugal) et d’[accident du travail](/fr/guides/accident-du-travail-au-portugal).

## Pour les entreprises
- Choisir et rédiger les contrats (voir [embaucher un salarié](/fr/guides/embaucher-un-salarie-au-portugal)).
- Mener des [procédures disciplinaires](/fr/guides/procedure-disciplinaire-au-portugal) sans vice de procédure.
- Négocier des départs d’un commun accord et préparer des suppressions de poste.
- Répondre aux contrôles de l’ACT et aux actions en justice.

## Honoraires
Ils dépendent du travail à réaliser et de l’existence ou non d’une procédure judiciaire. Après la première consultation, nous envoyons une proposition d’honoraires claire, avant de commencer.

## Quand nous contacter
Dès réception d’un courrier de l’entreprise ou du salarié, et toujours avant de signer. Nous recevons au cabinet à Albufeira ou par visioconférence, en portugais, en anglais et en français. Voir le domaine [Droit du travail](/fr/services/droit-du-travail) et le guide [licencié : que faire](/fr/guides/licencie-au-portugal-que-faire).$t$, $t$[{"q": "Puis-je saisir l’ACT sans avocat ?", "a": "Oui. La plainte à l’ACT est gratuite et ne nécessite pas d’avocat. L’ACT peut contrôler l’entreprise et infliger des amendes, mais elle n’accorde pas d’indemnités : elles se demandent au tribunal."}, {"q": "Conseillez-vous les entreprises et les salariés ?", "a": "Oui, à condition qu’il n’y ait pas de conflit d’intérêts : nous ne représentons jamais les deux parties dans la même affaire."}]$t$::jsonb)
) as t (pt_slug, lang, slug, nav_label, title, meta_description, eyebrow, h1, intro, body, faq)
join public.site_pages pt on pt.slug = t.pt_slug and pt.lang = 'pt' and pt.translation_of is null
where not exists (select 1 from public.site_pages x where x.translation_of = pt.id and x.lang = t.lang)
  and not exists (select 1 from public.site_pages x where x.lang = t.lang and x.slug = t.slug);
