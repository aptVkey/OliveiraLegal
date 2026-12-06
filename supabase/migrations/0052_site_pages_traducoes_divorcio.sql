-- Traduções EN e FR (rascunho) dos 15 guias de divórcio e filhos (0051).
-- Cada tradução fica ligada à página portuguesa (translation_of) e herda o tipo, o tema e subtema, a cidade e a ordem.
-- Revistas e publicadas pela sócia em Backoffice → Páginas do site. Não altera traduções que já existam.
insert into public.site_pages (slug, kind, topic, city, nav_label, title, meta_description, eyebrow, h1, intro, body, faq, status, sort, lang, translation_of)
select t.slug, pt.kind, pt.topic, pt.city, t.nav_label, t.title, t.meta_description, t.eyebrow, t.h1, t.intro, t.body, t.faq, 'rascunho', pt.sort, t.lang, pt.id
from (values
  ($t$divorcio-em-portugal$t$, 'en', $t$divorce-in-portugal$t$, $t$Divorce in Portugal$t$, $t$Divorce in Portugal: Types, Steps, Timescales and Costs$t$, $t$How divorce works in Portugal: by mutual consent at the Civil Registry Office or without consent in court, children, the home, property, timescales and costs.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Divorce in Portugal: how it works, step by step$t$, $t$There are two routes to divorce in Portugal. If both spouses agree, a divorce by mutual consent is handled at the Civil Registry Office (Conservatória do Registo Civil), which is quicker and cheaper. If one of them does not agree, the other can apply for a divorce without consent in court, for example on the basis of one year of separation. Either way, four matters must be settled: the children, the family home, the couple’s property and, where relevant, maintenance between the spouses.$t$, $t$## The two types of divorce
- **By mutual consent:** both want to divorce and agree on the essential matters. It is requested at the Civil Registry Office (see [divorce by mutual consent](/en/guides/divorce-by-mutual-consent-portugal)).
- **Without the consent of one spouse:** one wants it and the other does not, or does not respond. It is requested in court and the breakdown of the marriage must be proven (see [contested divorce](/en/guides/contested-divorce-portugal)).

There is no need to prove fault. Since 2008, divorce in Portugal no longer looks at who was to blame for the end of the marriage.

## What has to be decided
- **Minor children:** who they live with, contact with the other parent and child maintenance (see [parental responsibilities](/en/guides/child-custody-portugal)).
- **Family home:** who stays in the home (see [who keeps the home in a divorce](/en/guides/family-home-in-divorce-portugal)).
- **Property and debts:** the list of joint assets and, in the same process or later, the [division of property](/en/guides/dividing-property-in-divorce-portugal).
- **Maintenance between former spouses:** only when one needs it and the other can pay (see [spousal maintenance](/en/guides/spousal-maintenance-portugal)).

## Timescales and costs
At the Civil Registry Office, a divorce costs €280 and can be decided within a few weeks; with minor children, the agreement first goes to the Public Prosecutor. In court, the process takes months and, when contested, can take more than a year. See [how much a divorce costs and how long it takes](/en/guides/divorce-cost-portugal).

## Foreign couples and marriages abroad
In the Algarve, many couples have different nationalities, married in another country or own assets outside Portugal. In these cases, it is worth knowing first where the divorce can be requested and which law applies: see [divorce for foreigners in Portugal](/en/guides/divorce-for-foreigners-in-portugal).

## If you are not married
Ending a de facto union (união de facto) does not require a divorce, but raises similar questions. See [ending a de facto union](/en/guides/ending-a-de-facto-union-portugal).

## When to speak to a lawyer
Before signing any agreement and, above all, when there are minor children, a home with a mortgage, companies or disagreement. See [do I need a lawyer to get divorced?](/en/guides/divorce-lawyer-portugal) and the [Family and Inheritance Law](/en/services/family-and-inheritance-law) practice area.$t$, $t$[{"q": "Can I get divorced if my spouse does not want to?", "a": "Yes. A divorce without consent is requested in court and does not depend on the other spouse’s will. The definitive breakdown of the marriage must be proven, for example by one consecutive year of separation."}, {"q": "Do we need to have been separated for some time to divorce by mutual consent?", "a": "No. A divorce by mutual consent can be requested at any time, with no minimum length of marriage or separation."}]$t$::jsonb),
  ($t$divorcio-por-mutuo-consentimento$t$, 'en', $t$divorce-by-mutual-consent-portugal$t$, $t$Divorce by mutual consent$t$, $t$Divorce by Mutual Consent in Portugal: Documents, Time and Cost$t$, $t$How to apply for a divorce by mutual consent at a Portuguese Civil Registry Office: required agreements, documents, minor children, property division and cost.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Divorce by mutual consent at the Civil Registry Office$t$, $t$A divorce by mutual consent can be requested at any Civil Registry Office in Portugal, by both spouses or through a lawyer. It is the quickest and cheapest route: it costs €280, or €625 if it includes the division and registration of the couple’s property. To proceed at the registry, the couple must agree not only on the divorce but also on the children, the family home and maintenance.$t$, $t$## Agreements and documents
- Application signed by both spouses or by their lawyers.
- A list of the joint assets, with their values. If there are no joint assets, this is stated.
- An agreement on parental responsibilities for minor children, if these have not yet been regulated (see [parental responsibilities](/en/guides/child-custody-portugal)).
- An agreement on maintenance for the spouse who needs it, or a statement that neither needs it (see [spousal maintenance](/en/guides/spousal-maintenance-portugal)).
- An agreement on what happens to the family home (see [who keeps the home](/en/guides/family-home-in-divorce-portugal)).
- A certificate of the prenuptial agreement, if the couple made one.

## How the process works
- The application is filed at the registry office or through the civil registry’s online service.
- The registrar checks the agreements. If they do not sufficiently protect the interests of one spouse or of the children, the couple is invited to change them.
- **With minor children:** the parental responsibilities agreement is sent to the Public Prosecutor, who gives an opinion within 30 days. If the Prosecutor disagrees, the couple may amend the agreement; if they do not, the case goes to court.
- At the conference, the spouses confirm their wish to divorce and the registrar grants the divorce, which is recorded on the marriage registration.

## Dividing property in the same process
The couple can divide their joint assets within the divorce process itself, including registering the properties, or leave it for later. See [dividing property in a divorce](/en/guides/dividing-property-in-divorce-portugal).

## If agreement fails on one point
If the couple want to divorce but cannot agree on one of the agreements, the application can be made in court, which decides the points in dispute. If the disagreement is about the divorce itself, the route is a [contested divorce](/en/guides/contested-divorce-portugal).

## If you cannot afford it
People on low incomes can apply to Social Security for legal aid, which may waive the costs. See [how much a divorce costs](/en/guides/divorce-cost-portugal).$t$, $t$[{"q": "How long does a divorce at the Civil Registry Office take?", "a": "Without minor children, it is often decided within a few weeks, depending on the registry’s schedule. With minor children, the Public Prosecutor’s opinion adds up to 30 days."}, {"q": "Do we both have to go to the registry office?", "a": "As a rule, both spouses sign the application and attend the conference. If one spouse lives far away or abroad, check in advance whether they can be represented by an attorney and prepare the power of attorney."}]$t$::jsonb),
  ($t$divorcio-sem-consentimento$t$, 'en', $t$contested-divorce-portugal$t$, $t$Divorce without consent$t$, $t$Contested Divorce in Portugal: Grounds and Court Process$t$, $t$How to divorce in Portugal when your spouse does not agree: grounds (one year of separation, definitive breakdown), the conciliation hearing and timescales.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Divorce without consent: when the other spouse does not agree$t$, $t$When one spouse does not want a divorce, or no agreement is possible, the other can apply for a divorce without consent in court. There is no need to prove fault: it is enough to prove one of the grounds set out in the law, the most common being one consecutive year of separation. A lawyer is mandatory. For residents of Albufeira, the case is heard by the Family and Juvenile Court of Portimão.$t$, $t$## Grounds
- Separation for one consecutive year.
- A change in the other spouse’s mental faculties, lasting more than a year, serious enough to compromise life together.
- Absence of the other spouse, without news, for at least one year.
- Any other facts showing the definitive breakdown of the marriage, regardless of fault. For example, domestic violence, abandonment or a relationship that no longer exists.

Separation can exist even when the couple still live in the same house, but in that case it is harder to prove.

## How the process works
- The lawyer files the claim with the family and juvenile court.
- The judge schedules a conciliation hearing. If the couple reach an agreement, the case becomes a divorce by mutual consent, which shortens the process considerably.
- Without agreement, the other spouse is notified to respond, followed by evidence from documents and witnesses.
- During the process, the judge can set provisional arrangements for the children, the family home and maintenance.

## When the effects begin
As regards property, the effects of the divorce date back to when the claim was filed. If the separation is proven, either spouse can ask for them to date back to when they stopped living together. This matters for the [division of property](/en/guides/dividing-property-in-divorce-portugal).

## Compensation
A spouse who has suffered harm caused by the other may claim compensation under the general rules of civil liability, in separate proceedings.

## How long it takes
It depends heavily on the other spouse’s opposition and the court’s schedule: a few months when agreement is reached at the conciliation hearing, a year or more when contested. See [how much a divorce costs and how long it takes](/en/guides/divorce-cost-portugal).

## When to speak to a lawyer
Before moving out or stopping your contribution to household expenses, because these decisions can have consequences. See [do I need a lawyer to get divorced?](/en/guides/divorce-lawyer-portugal) and the general guide to [divorce in Portugal](/en/guides/divorce-in-portugal).$t$, $t$[{"q": "Can I apply for divorce if we still live in the same house?", "a": "Yes, as long as you prove the definitive breakdown of the marriage. Separation can exist under the same roof, but it is harder to prove, so witnesses and documents are important."}, {"q": "Can my spouse stop the divorce?", "a": "No. They can dispute the facts, but once the ground is proven, the court grants the divorce. Opposition can delay the process, but not prevent it."}]$t$::jsonb),
  ($t$quanto-custa-um-divorcio$t$, 'en', $t$divorce-cost-portugal$t$, $t$How much a divorce costs$t$, $t$How Much Does a Divorce Cost in Portugal and How Long Does It Take$t$, $t$Divorce costs in Portugal: €280 at the Civil Registry Office (€625 with property division), court fees, lawyer’s fees, taxes and usual timescales.$t$, $t$Guide · Family and Inheritance Law$t$, $t$How much does a divorce cost and how long does it take?$t$, $t$A divorce by mutual consent at the Civil Registry Office costs €280, or €625 with the division and registration of the couple’s property, and is usually settled within weeks. A divorce without consent, in court, costs more, with court fees and lawyer’s fees, and takes months, sometimes more than a year. What weighs most on cost and time is how far the couple agree.$t$, $t$## At the Civil Registry Office
- Divorce by mutual consent: €280.
- Divorce with division and registration of the couple’s property: €625.
- Timescale: weeks, if there are no minor children. With minor children, add the Public Prosecutor’s opinion, which has 30 days. See [divorce by mutual consent](/en/guides/divorce-by-mutual-consent-portugal).

## In court
- Each party pays a court fee set by law, and there may be other costs at the end of the case.
- A lawyer is mandatory.
- Timescale: a few months if agreement is reached at the conciliation hearing; a year or more if the divorce, the children or the property are disputed. See [contested divorce](/en/guides/contested-divorce-portugal).

## Lawyer’s fees
These depend on the work involved: a simple agreement with no children or property is very different from a contested divorce with parental responsibilities and property division. After the first consultation, we send a clear fee proposal before starting.

## Taxes on the division of property
Whoever keeps a property worth more than their half pays the difference (tornas) to the other and may have to pay property transfer tax (IMT) and stamp duty on the excess. See [dividing property in a divorce](/en/guides/dividing-property-in-divorce-portugal).

## Legal aid
People on low incomes can ask Social Security to waive fees and costs and to appoint a lawyer. The application is assessed on the household’s income.

## What makes a divorce more expensive
- Disagreement about the children or the home.
- Assets that are hard to value, such as companies, mortgaged properties or assets abroad.
- Delays in dividing the property, which keep assets jointly owned for years.

For an overview of the steps, see [divorce in Portugal](/en/guides/divorce-in-portugal).$t$, $t$[{"q": "Can a divorce be free?", "a": "Yes, if the couple, or the spouse applying, is entitled to legal aid, which is requested from Social Security on the basis of income."}, {"q": "Is it worth dividing the property within the divorce?", "a": "Often, yes: at the Civil Registry Office, a divorce with division and registration of property costs €625 and settles everything in one process. It is only possible when there is agreement on how to divide the assets."}]$t$::jsonb),
  ($t$partilha-de-bens-no-divorcio$t$, 'en', $t$dividing-property-in-divorce-portugal$t$, $t$Dividing property in a divorce$t$, $t$Dividing Property in a Portuguese Divorce: Regimes and Process$t$, $t$How assets are divided on divorce in Portugal: community of acquired property, general community and separation of property, debts, equalisation payments and inventory.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Dividing property in a divorce$t$, $t$On divorce, the couple’s joint assets must be divided. What is joint depends on the matrimonial property regime: under the most common regime, community of acquired property, assets acquired during the marriage are joint, except those received by inheritance or gift. The division can be made by agreement, at the registry office, a notary or with a lawyer, or, without agreement, through inventory proceedings. Each spouse receives half the value of the joint assets, after joint debts are paid.$t$, $t$## Property regimes
- **Community of acquired property (comunhão de adquiridos):** the regime for those who married without a prenuptial agreement. Assets each spouse owned before marrying and those received by inheritance or gift are personal; earnings and assets acquired during the marriage are joint.
- **General community (comunhão geral):** almost all assets are joint, including those from before the marriage. However, on divorce, neither spouse may receive more than they would have received under community of acquired property.
- **Separation of property (separação de bens):** there are no joint assets. Assets bought by both are divided like those of any co-owners. It is mandatory, for example, for those who marry aged 60 or over.

## The date that counts
The effects of the divorce on property date back to when it was requested. If separation is proven, it can be requested that they date back to when the couple stopped living together. What each acquired after that date is not included in the division.

## Debts
- Joint debts are those taken on by both, those taken on by one for the normal expenses of family life and, as a rule, those taken on for the common benefit.
- The division does not bind creditors: the bank can still claim from both until it agrees to another solution (see [who keeps the home](/en/guides/family-home-in-divorce-portugal)).

## Compensation between spouses
If one spouse’s personal money, such as an inheritance, was used to pay for joint assets, they are entitled to compensation in the division. The same applies the other way round, when joint money paid for one spouse’s personal assets.

## How it is done
- **By agreement:** within the divorce process at the registry office, or later at the registry office, a notary or by a document authenticated by a lawyer.
- **Without agreement:** through inventory proceedings, in court or at a notary’s office, where the assets are listed, valued and, if necessary, bid for.
- **Equalisation payments (tornas):** whoever receives assets worth more than their half pays the difference to the other. With properties, IMT and stamp duty may be due on that excess.

## When to speak to a lawyer
Before drawing up the list of assets, which is submitted with the divorce, and whenever there is a mortgaged home, companies, assets abroad or doubts about what is personal and what is joint. See the [Family and Inheritance Law](/en/services/family-and-inheritance-law) practice area.$t$, $t$[{"q": "Is the house I bought before marrying included in the division?", "a": "Under community of acquired property, no: it is a personal asset. But if the mortgage instalments were paid with joint money during the marriage, the other spouse may be entitled to compensation."}, {"q": "Is there a deadline to divide the property after the divorce?", "a": "There is no legal deadline. But until the division is made, the assets still belong to both, which makes it harder to sell, let or borrow against them."}]$t$::jsonb),
  ($t$casa-de-morada-de-familia-no-divorcio$t$, 'en', $t$family-home-in-divorce-portugal$t$, $t$Who keeps the home in a divorce$t$, $t$The Family Home in a Portuguese Divorce: Who Keeps the House$t$, $t$Who keeps the home on divorce in Portugal: jointly owned, owned by one spouse or rented, the mortgage, minor children and allocation of the home by the court.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Who keeps the home in a divorce?$t$, $t$What happens to the family home must be decided in the divorce. Without agreement, the court can let the home to one spouse, even if it belongs only to the other, taking into account each one’s needs and the interests of the children. This decides who lives there, not who owns it: ownership of a jointly owned home is settled in the division of property.$t$, $t$## Three situations
- **Jointly owned home:** until the division, the couple decide who lives there; without agreement, the court decides. In the division, one can keep the home by paying the other the difference, or it is sold and the proceeds divided (see [dividing property in a divorce](/en/guides/dividing-property-in-divorce-portugal)).
- **Home owned by one spouse:** it remains theirs, but the court can let it to the other if they need it more, for example because the children will live with them.
- **Rented home:** the tenancy can pass to the spouse who stays, by agreement or court decision, which is notified to the landlord.

## The mortgage
- The divorce does not change the contract with the bank: both remain borrowers.
- If one spouse keeps the home, they ask the bank to release the other from the loan. The bank assesses whether the one staying can pay alone and may require guarantees.
- Until then, if the instalments are not paid, the bank can claim the debt from either of them.
- Whatever one pays beyond their share after the separation can, as a rule, be settled in the division. Ideally, this should be written into the agreement.

## The children’s interests
The interests of minor children carry great weight. The home often goes to the parent the children will live with, to keep their school and routines (see [parental responsibilities](/en/guides/child-custody-portugal)).

## During the process
In a contested divorce, the judge can decide provisionally who stays in the home while the case is ongoing. In cases of domestic violence, there are urgent measures that remove the aggressor from the home.

## If you are not married
The same rules on the home largely apply when a de facto union ends. See [ending a de facto union](/en/guides/ending-a-de-facto-union-portugal).$t$, $t$[{"q": "Can I change the locks and stop my spouse from entering the house?", "a": "You should not. Until there is an agreement or a court decision, both have the right to use the family home. In cases of domestic violence, there are urgent measures that remove the aggressor."}, {"q": "Who pays the mortgage after the separation?", "a": "Both remain liable to the bank. Between the couple, whatever one pays beyond their share can be settled in the division of property."}]$t$::jsonb),
  ($t$regulacao-responsabilidades-parentais$t$, 'en', $t$child-custody-portugal$t$, $t$Parental responsibilities$t$, $t$Child Custody in Portugal: Parental Responsibilities and Contact$t$, $t$How parental responsibilities are arranged after a separation in Portugal: major decisions, where the child lives, contact, child maintenance, agreement or court.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Parental responsibilities (child custody) in Portugal$t$, $t$When parents separate, married or not, parental responsibilities must be arranged: who the child lives with, how contact with the other parent works, who decides what and how much each pays. This can be done by agreement, at the registry office or in court, or, without agreement, by a court decision. Portuguese law no longer speaks of “custody”: it speaks of residence and parental responsibilities, which, as a rule, both parents continue to exercise.$t$, $t$## Who decides what
- **Matters of particular importance**, such as choice of school, non-urgent medical procedures or moving abroad: both parents decide together. The exception is where this would be contrary to the child’s interests, for example in cases of domestic violence.
- **Everyday matters**, such as daily routines: decided by the parent the child is with at the time.

## Residence and contact
- The child can live with one parent, with regular contact with the other, or alternate between them (see [shared residence](/en/guides/shared-residence-portugal)).
- Contact should be set out precisely: weekends, midweek days, school holidays, Christmas, birthdays and phone or video calls.

## Child maintenance
The agreement sets how much each parent contributes to the child’s upkeep, education and health. See [child maintenance](/en/guides/child-maintenance-portugal).

## Agreement or court
- **Married parents divorcing by mutual consent:** the agreement is part of the divorce process (see [divorce by mutual consent](/en/guides/divorce-by-mutual-consent-portugal)).
- **Unmarried or separated parents:** since 2017, they can file the agreement at any registry office. The Public Prosecutor checks that it protects the child’s interests.
- **Without agreement:** the case is heard by the family and juvenile court. For residents of Albufeira, this is the Family and Juvenile Court of Portimão. There is a parents’ conference, and the judge may refer the case to family mediation or a specialised technical hearing. The child is heard, taking into account their age and maturity.

## Changing or enforcing the arrangements
- When circumstances change, such as a move, a new job or the child’s new needs, a change to the arrangements can be requested.
- If a parent does not comply with contact or maintenance, the court can be asked to enforce it (see [unpaid child maintenance](/en/guides/unpaid-child-maintenance-portugal)).
- Moving far away with the child requires agreement or a court decision (see [moving abroad with your children](/en/guides/relocating-abroad-with-children-portugal)).$t$, $t$[{"q": "From what age can my child choose who to live with?", "a": "The law sets no age at which a child decides. The court hears the child, as a rule from the age of 12 or earlier if mature enough, and gives weight to their views, but decides according to their best interests."}, {"q": "Do parents who were never married also need to arrange parental responsibilities?", "a": "Yes. The rules are the same. They can do so by agreement, at the registry office or in court, or ask the court to decide."}]$t$::jsonb),
  ($t$residencia-alternada$t$, 'en', $t$shared-residence-portugal$t$, $t$Shared residence$t$, $t$Shared Residence in Portugal: How It Works and When It Is Ordered$t$, $t$Shared (alternating) residence of children after separation in Portugal: what it is, when the court orders it without agreement, usual schedules, maintenance and tax.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Shared residence: the child living with both parents$t$, $t$With shared residence (residência alternada), the child spends similar periods with each parent, for example a week with each. Since 2020, Portuguese law expressly states that the court can order shared residence even without the parents’ agreement, whenever it is in the child’s best interests. It works best when the parents live close to each other and to the school and can communicate about the child.$t$, $t$## What the court considers
- The distance between the parents’ homes and the school.
- The child’s age, routines and bond with each parent.
- The parents’ ability to cooperate on day-to-day decisions.
- The child’s views, heard according to their age and maturity.

Shared residence is not ordered when it is against the child’s interests, for example in cases of domestic violence or serious conflict between the parents.

## Usual schedules
- Week about, with changeover on Friday or Sunday.
- Shorter periods for young children, such as two days with each parent and alternate weekends.
- School holidays split equally, with festive dates alternating from year to year.

## Child maintenance
Shared residence does not automatically end child maintenance. As a rule, each parent covers expenses while the child is with them, and shared expenses such as school, health and activities are split equally or in proportion to income. If the parents’ incomes are very different, the parent who earns more may have to pay maintenance. See [child maintenance](/en/guides/child-maintenance-portugal).

## Tax and other benefits
For Portuguese income tax (IRS), a child in shared residence can count in each parent’s household, and the deductions for the dependant are split between them. The agreement should also state which address appears on the child’s documents and who receives child benefit.

## How to apply
By agreement, at the registry office or in court, or in proceedings to set or change parental responsibilities. See [parental responsibilities](/en/guides/child-custody-portugal).$t$, $t$[{"q": "Does shared residence mean no child maintenance?", "a": "Not always. Each parent pays expenses while the child is with them, but shared expenses are split and, if incomes are very different, the higher earner may have to pay maintenance."}, {"q": "Can a young child have shared residence?", "a": "The law sets no minimum age. With young children, the courts tend to adapt the arrangement, with shorter and more frequent periods with each parent."}]$t$::jsonb),
  ($t$pensao-de-alimentos$t$, 'en', $t$child-maintenance-portugal$t$, $t$Child maintenance$t$, $t$Child Maintenance in Portugal: Amount, Expenses and Age Limit$t$, $t$How child maintenance is set in Portugal: the child’s needs, the parents’ means, health and education expenses, annual updates and payment up to age 25.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Child maintenance: how much and until when$t$, $t$Child maintenance (pensão de alimentos) is one parent’s contribution to the child’s upkeep, housing, clothing, health and education, usually paid by the parent the child does not live with. There is no legal table: the amount depends on the child’s needs and each parent’s means. The obligation continues after 18, up to 25, while the child is studying or in vocational training.$t$, $t$## How the amount is set
- **The child’s needs:** age, school, health, activities and the standard of living they had.
- **Each parent’s means:** income, outgoings and earning capacity, not just declared salary.
- The parent the child lives with also contributes, through the home and day-to-day care.
- With [shared residence](/en/guides/shared-residence-portugal), the rules are different: each parent covers expenses for their own time and shared costs are split.

## What the agreement should cover
- The monthly amount, payment date and method, for example by bank transfer.
- An annual update, for example in line with inflation.
- How health and education expenses are shared, often half each, on presentation of receipts.
- How extraordinary expenses, such as braces or school trips, are shared.

## After 18
Maintenance continues up to age 25 if the child is completing their education or vocational training. It ends if the child freely abandons their studies or if the paying parent proves that the demand is no longer reasonable.

## Changing the amount
If income or needs change significantly, a change can be requested, by agreement or from the court. Until a new decision, the amount set remains due.

## If it is not paid
The court can order deductions directly from salary and, in certain cases, the State advances the maintenance. See [unpaid child maintenance](/en/guides/unpaid-child-maintenance-portugal).

## Where it is set
In the [parental responsibilities](/en/guides/child-custody-portugal) agreement, approved at the registry office or in court, or by court decision.$t$, $t$[{"q": "Is there a minimum amount of child maintenance?", "a": "The law sets no minimum. Even when a parent has a low income, the courts tend to set some maintenance, however small, because supporting one’s children is a priority obligation."}, {"q": "If I lose my job, can I stop paying?", "a": "Not on your own decision. Maintenance remains due until it is changed by an approved agreement or by the court. You should ask for a change as soon as your situation changes."}]$t$::jsonb),
  ($t$pensao-de-alimentos-nao-paga$t$, 'en', $t$unpaid-child-maintenance-portugal$t$, $t$Unpaid child maintenance$t$, $t$Unpaid Child Maintenance in Portugal: What You Can Do$t$, $t$What to do when a parent does not pay child maintenance in Portugal: enforcement, salary deductions, the State guarantee fund and the criminal offence.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Unpaid child maintenance: what you can do$t$, $t$If the other parent does not pay child maintenance, you can ask the court to collect it, including arrears. Often the most effective means is a direct deduction from the debtor’s salary, pension or other income. When collection is not possible and the child’s household has a low income, the State can advance the maintenance through the Guarantee Fund for Maintenance Owed to Minors. Non-payment can also be a criminal offence.$t$, $t$## First steps
- Gather the agreement or judgment setting the maintenance and proof of what has and has not been paid.
- A written demand may resolve occasional delays. If it does not, do not let months of arrears build up.

## Enforcement in court
- The application is made to the court that set the maintenance, or the court where the child lives. The debtor is called to pay and may be fined and ordered to pay compensation.
- **Salary deduction:** the court can order the employer, Social Security or whoever pays the debtor’s income to deduct the maintenance and pay it directly.
- **Enforcement proceedings:** when there is no income to deduct from, bank accounts and other assets can be seized.

## The Guarantee Fund for Maintenance Owed to Minors
- It can be requested when the debtor does not pay and collection through income deductions is not possible.
- The child’s household must have a low income: per person, no more than the IAS (the social support index, €537.13 in 2026).
- The court sets the amount, up to one IAS per month for each debtor. Social Security pays and then claims reimbursement from the debtor.
- The Fund pays from the month after the court’s decision. Earlier months are still owed by the debtor.

## The criminal offence
A parent who can pay but fails to pay maintenance within two months of the due date commits an offence. Proceedings depend on a complaint and can lead to a fine or, in the most serious cases, imprisonment.

## If the debtor lives abroad
There are European and international instruments for collecting maintenance in other countries. With the Portuguese agreement or judgment, the request goes through the central authorities.

## See also
[Child maintenance](/en/guides/child-maintenance-portugal) and [parental responsibilities](/en/guides/child-custody-portugal).$t$, $t$[{"q": "Can I stop contact if the other parent does not pay maintenance?", "a": "No. Maintenance and contact are independent obligations. Stopping contact may be treated as non-compliance on your part."}, {"q": "Does the Guarantee Fund pay the arrears?", "a": "No. The Fund pays from the month after the court decision ordering it to pay. Earlier months are still owed by the debtor."}]$t$::jsonb),
  ($t$mudar-de-pais-com-os-filhos$t$, 'en', $t$relocating-abroad-with-children-portugal$t$, $t$Moving abroad with your children$t$, $t$Moving Abroad with Your Children After a Separation in Portugal$t$, $t$Can you move to another country or city with your child without the other parent’s consent? Agreement, the court, international child abduction and the Hague Convention.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Moving abroad with your children after a separation$t$, $t$Moving a child’s residence abroad is a matter of particular importance under Portuguese law: it requires the agreement of both parents or a court decision. The same may apply to a move to a distant city that makes contact arrangements unworkable. Taking a child to another country without that agreement may amount to international child abduction and lead to the child’s immediate return under the Hague Convention. In the Algarve, with so many international families, this question comes up often.$t$, $t$## Before you move
- Talk to the other parent and propose new contact arrangements: longer holidays, regular video calls and sharing travel and its costs.
- Put the agreement in writing and ask for the [parental responsibilities](/en/guides/child-custody-portugal) arrangements to be changed.
- Without agreement, ask the court to decide before you move.

## How the court decides
The test is the child’s best interests. The court weighs the reasons for the move, such as work or family support, the child’s bond with each parent, school and language, and whether contact with the parent who stays is workable.

## International child abduction
- If a child is taken to or kept in another country without permission, the parent can request their return under the 1980 Hague Convention and, between EU countries, the Brussels II-b Regulation.
- In Portugal, the request is made through the Central Authority, the Directorate-General for Reintegration and Prison Services (DGRSP).
- Time matters: if the request is made more than a year later, the court may refuse return if the child has already settled in the new country.
- Taking or keeping a child in breach of a decision on their residence may also be a criminal offence.

## Holidays abroad
Holidays abroad should be covered in the agreement: advance notice, dates, destination and who holds the child’s documents. This avoids conflict and questions at the border.

## Foreign couples
If one parent wants to return to their home country, see also [divorce for foreigners in Portugal](/en/guides/divorce-for-foreigners-in-portugal), because the courts’ jurisdiction depends on the child’s habitual residence.$t$, $t$[{"q": "Can I move to another city in Portugal with my child?", "a": "If the move makes contact arrangements unworkable or means changing school, you need the other parent’s agreement or a court decision. Moves that do not affect contact, as a rule, do not."}, {"q": "The other parent has taken my child out of Portugal. What should I do?", "a": "Act immediately: contact a lawyer and the Central Authority, the DGRSP, to request return under the Hague Convention. Requests made within the first year carry more weight."}]$t$::jsonb),
  ($t$pensao-de-alimentos-ex-conjuge$t$, 'en', $t$spousal-maintenance-portugal$t$, $t$Spousal maintenance$t$, $t$Spousal Maintenance in Portugal: When It Is Due and How Much$t$, $t$When a former husband or wife is entitled to maintenance after divorce in Portugal, how the amount is set, how long it lasts and when it ends.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Maintenance between former spouses$t$, $t$After divorce, the rule in Portugal is that each former spouse must support themselves. Maintenance for a former spouse is the exception: it is only due to someone who needs it and cannot support themselves, and when the other has the means to pay. It is not meant to maintain the standard of living the couple had. Maintenance for children always takes priority.$t$, $t$## What the court considers
- The length of the marriage and each spouse’s contribution to the couple’s finances.
- Age, health, professional qualifications and job prospects.
- The time they will need to devote to the children.
- Each spouse’s income and any new marriage or de facto union.

## How long it lasts
The law sets no time limit, but maintenance is often temporary, to give the recipient time to reorganise their life, return to work or complete training. It may be refused on clear grounds of fairness.

## When it ends
- A new marriage or de facto union of the recipient.
- When the recipient no longer needs it, or the payer can no longer pay.
- Where the recipient’s moral conduct makes them unworthy of it.

## Compensation for devotion to the family
This is different from maintenance: a spouse who contributed considerably more to the costs of family life, for example by giving up work or a career to look after the home and children, may be entitled to compensation. As a rule, it is claimed at the [division of property](/en/guides/dividing-property-in-divorce-portugal).

## Where it is set
In a divorce by mutual consent, the agreement on maintenance between the spouses is one of the mandatory documents (see [divorce by mutual consent](/en/guides/divorce-by-mutual-consent-portugal)). Without agreement, the court decides.$t$, $t$[{"q": "Am I entitled to maintenance if I stopped working to look after the children?", "a": "You may be, if you cannot support yourself. You may also be entitled to compensation for your considerably greater contribution to family life, usually claimed at the division of property."}, {"q": "Does spousal maintenance end if my former spouse remarries?", "a": "Yes. It ends on the recipient’s new marriage or de facto union, and may also end if they no longer need it."}]$t$::jsonb),
  ($t$separacao-uniao-de-facto$t$, 'en', $t$ending-a-de-facto-union-portugal$t$, $t$Ending a de facto union$t$, $t$Ending a De Facto Union in Portugal: Home, Property and Children$t$, $t$What happens when a de facto union ends in Portugal: no divorce is needed, but there is the family home, jointly owned property, children and maintenance.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Ending a de facto union: what needs to be decided$t$, $t$A de facto union (união de facto) in Portugal ends at the wish of either partner, without divorce or any registry process. But the separation raises the same practical questions: who keeps the home, how jointly bought assets are divided and, if there are children, arranging parental responsibilities. The big difference is that there is no property regime: what both bought belongs to both, in the shares stated at purchase.$t$, $t$## How it ends
- At the wish of either partner, by the marriage of one of them or by death.
- No process is needed. A court declaration of dissolution is only required to exercise rights that depend on it.
- It is advisable to update your tax address and stop filing a joint tax return.

## The home
The divorce rules largely apply: the court can allocate the family home to one partner, whether it is jointly owned, owned by one of them or rented, taking into account each one’s needs and the children’s interests. See [who keeps the home](/en/guides/family-home-in-divorce-portugal).

## Property
- Assets bought by both belong to both, in the shares stated in the deed or, if none are stated, in equal parts. Without agreement, they are divided through a court action to divide co-owned property.
- The mortgage remains in both names as far as the bank is concerned.
- If one partner paid for assets registered only in the other’s name, they may be entitled to reimbursement, depending on the circumstances.

## Children
The rules are the same as for married parents. The parental responsibilities agreement can be filed at any registry office or in court. See [parental responsibilities](/en/guides/child-custody-portugal) and [child maintenance](/en/guides/child-maintenance-portugal).

## Maintenance between former partners
Unlike in marriage, former de facto partners have no right to maintenance from each other.

## Inheritance
After separation, the rights a de facto union gives on death are lost. See the [Family and Inheritance Law](/en/services/family-and-inheritance-law) practice area.$t$, $t$[{"q": "Do we have to go to the registry office to end our de facto union?", "a": "No. The de facto union ends when either partner decides to end it. A court declaration is only needed to exercise a right that depends on the dissolution."}, {"q": "Does my former partner have to pay me maintenance?", "a": "Not to you: former de facto partners have no right to maintenance. For your children, yes, on the same terms as between married parents."}]$t$::jsonb),
  ($t$divorcio-de-estrangeiros-em-portugal$t$, 'en', $t$divorce-for-foreigners-in-portugal$t$, $t$Divorce for foreigners in Portugal$t$, $t$Divorce for Foreigners in Portugal: Jurisdiction and Applicable Law$t$, $t$Divorce in Portugal when one or both spouses are foreign or married abroad: where to apply, which law applies, matrimonial property and recognition.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Divorce for foreigners and international marriages in Portugal$t$, $t$Anyone living in Portugal can, as a rule, divorce in Portugal, even if they are foreign or married in another country. Within the European Union, the courts’ jurisdiction depends mainly on habitual residence, and the couple can choose the law that applies to the divorce. Without a choice, the law of the country where both live usually applies. But the law governing the couple’s property may be different, which changes how it is divided.$t$, $t$## Where you can apply
Under EU rules, the Portuguese courts can decide a divorce, among other cases, when both spouses are habitually resident in Portugal, when this was their last common residence and one of them still lives here, or when the respondent lives here. A British, German or French couple living in the Algarve can therefore divorce in Portugal.

## Which law applies to the divorce
- Portugal applies the Rome III Regulation. The couple can choose, in writing, the law of the country where they live, of their last common residence, of the nationality of either of them or of the court.
- Without a choice, the law of their common habitual residence when proceedings begin usually applies. For those living in the Algarve, this is normally Portuguese law.

## Which law applies to the property
- Marriages from 29 January 2019: the law chosen by the couple or, failing a choice, as a rule that of their first common habitual residence after the marriage.
- Earlier marriages: as a rule, it depends on the common nationality or common habitual residence at the time of the marriage.
- A couple who married in another country and later moved to Portugal may have their property governed by that country’s law. Check this before the [division of property](/en/guides/dividing-property-in-divorce-portugal).

## Documents
You need the marriage certificate, as a rule apostilled and translated. If one spouse is Portuguese, a marriage celebrated abroad must first be transcribed into the Portuguese civil register.

## Recognition
- A divorce granted in Portugal is recognised in other EU countries without any special procedure.
- A divorce granted outside the EU must, as a rule, be reviewed and confirmed by a Portuguese Court of Appeal to take effect in Portugal, for example to update the register or sell a property.

## Children
Jurisdiction over parental responsibilities depends, as a rule, on the child’s habitual residence. See [moving abroad with your children](/en/guides/relocating-abroad-with-children-portugal).

## Consultations in English
We advise in Portuguese, English and French, in person in Albufeira or by video call. See the [Family and Inheritance Law](/en/services/family-and-inheritance-law) practice area.$t$, $t$[{"q": "We are foreign, married in our home country and live in the Algarve. Can we divorce in Portugal?", "a": "As a rule, yes: habitual residence in Portugal allows you to apply here and, without a choice of law, Portuguese law applies to the divorce. The property regime, however, may be governed by another law, which should be checked before dividing the assets."}, {"q": "Can we choose the law that applies to our divorce?", "a": "Yes. The Rome III Regulation allows you to choose in writing, for example, the law of either spouse’s nationality or of the country where you live. The choice should be made with advice, because it changes the divorce rules."}]$t$::jsonb),
  ($t$advogado-de-divorcio$t$, 'en', $t$divorce-lawyer-portugal$t$, $t$Do I need a divorce lawyer?$t$, $t$Do I Need a Lawyer to Get Divorced in Portugal?$t$, $t$When a lawyer is mandatory and when it pays to have one in a Portuguese divorce: mutual consent, contested divorce, children, the home, property and fees.$t$, $t$Guide · Family and Inheritance Law$t$, $t$Do I need a lawyer to get divorced?$t$, $t$In a divorce by mutual consent at the Civil Registry Office, a lawyer is not mandatory. In a divorce without consent, in court, it is. Even when there is agreement, a lawyer pays off when there are minor children, a mortgaged home, companies or several assets, or when one spouse lives abroad: a badly drafted agreement can later cost far more than the consultation.$t$, $t$## What a lawyer does in a divorce
- Explains the options and their consequences before any decision, including moving out.
- Drafts the agreements on the children, the home and maintenance so that they are clear and enforceable (see [parental responsibilities](/en/guides/child-custody-portugal)).
- Prepares the list of assets and the [division of property](/en/guides/dividing-property-in-divorce-portugal), including compensation and equalisation payments.
- Negotiates with the other spouse or their lawyer.
- Represents you in a [contested divorce](/en/guides/contested-divorce-portugal), in inventory proceedings and in proceedings concerning the children.

## When it pays most
- Minor children, especially if one parent wants to move to another city or country.
- A mortgaged home, companies or assets abroad.
- One spouse is foreign or lives outside Portugal (see [divorce for foreigners](/en/guides/divorce-for-foreigners-in-portugal)).
- An imbalance between the spouses, for example when one stopped working to look after the family.
- Domestic violence: there are urgent protective measures.

## Fees
These depend on the work involved and on whether there is a dispute. After the first consultation, we send a clear fee proposal before starting. See [how much a divorce costs](/en/guides/divorce-cost-portugal).

## When to contact us
As early as possible, ideally before signing any agreement or moving out. For the steps of the process, see [divorce in Portugal](/en/guides/divorce-in-portugal). We see clients in person in Albufeira or by video call, in Portuguese, English and French. See the [Family and Inheritance Law](/en/services/family-and-inheritance-law) practice area.$t$, $t$[{"q": "Can one lawyer handle the divorce for both of us?", "a": "In an uncontested divorce by mutual consent, it is common for one lawyer to prepare the agreements for the couple. If disagreement arises, each spouse should have their own lawyer."}, {"q": "Do you help people who live outside Portugal?", "a": "Yes. Consultations can take place by video call and, with a power of attorney, the lawyer can handle the steps in Portugal."}]$t$::jsonb),
  ($t$divorcio-em-portugal$t$, 'fr', $t$divorce-au-portugal$t$, $t$Divorce au Portugal$t$, $t$Divorce au Portugal : types, étapes, délais et coûts$t$, $t$Comment fonctionne le divorce au Portugal : par consentement mutuel à l’état civil ou sans consentement au tribunal, enfants, logement, partage, délais et coûts.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Divorce au Portugal : comment ça marche, étape par étape$t$, $t$Au Portugal, il existe deux voies pour divorcer. Si les deux époux sont d’accord, le divorce par consentement mutuel se fait au bureau de l’état civil (Conservatória do Registo Civil), plus rapidement et à moindre coût. Si l’un d’eux refuse, l’autre peut demander le divorce sans consentement au tribunal, par exemple sur la base d’un an de séparation de fait. Dans tous les cas, quatre questions doivent être réglées : les enfants, le logement familial, les biens du couple et, le cas échéant, la pension alimentaire entre époux.$t$, $t$## Les deux types de divorce
- **Par consentement mutuel :** les deux veulent divorcer et sont d’accord sur l’essentiel. La demande se fait à l’état civil (voir [divorce par consentement mutuel](/fr/guides/divorce-par-consentement-mutuel-au-portugal)).
- **Sans le consentement de l’un des époux :** l’un le veut et l’autre non, ou ne répond pas. La demande se fait au tribunal et il faut prouver la rupture du mariage (voir [divorce sans consentement](/fr/guides/divorce-sans-consentement-au-portugal)).

Il n’est pas nécessaire de prouver une faute. Depuis 2008, le divorce au Portugal ne cherche plus à savoir qui est responsable de la fin du mariage.

## Ce qui doit être décidé
- **Enfants mineurs :** avec qui ils vivent, les relations avec l’autre parent et la pension alimentaire (voir [autorité parentale](/fr/guides/autorite-parentale-au-portugal)).
- **Logement familial :** qui reste dans le logement (voir [qui garde le logement](/fr/guides/logement-familial-divorce-au-portugal)).
- **Biens et dettes :** la liste des biens communs et, dans la même procédure ou plus tard, le [partage des biens](/fr/guides/partage-des-biens-divorce-au-portugal).
- **Pension entre ex-époux :** seulement lorsque l’un en a besoin et que l’autre peut payer (voir [pension pour l’ex-conjoint](/fr/guides/pension-alimentaire-ex-conjoint-au-portugal)).

## Délais et coûts
À l’état civil, le divorce coûte 280 € et peut être prononcé en quelques semaines ; avec des enfants mineurs, l’accord passe d’abord par le ministère public. Au tribunal, la procédure dure des mois et, en cas de litige, peut dépasser un an. Voir [combien coûte un divorce](/fr/guides/cout-d-un-divorce-au-portugal).

## Couples étrangers et mariages célébrés à l’étranger
En Algarve, de nombreux couples ont des nationalités différentes, se sont mariés dans un autre pays ou possèdent des biens hors du Portugal. Dans ces cas, il faut d’abord savoir où demander le divorce et quelle loi s’applique : voir [divorce des étrangers au Portugal](/fr/guides/divorce-des-etrangers-au-portugal).

## Si vous n’êtes pas mariés
La fin d’une union de fait (união de facto) n’exige pas de divorce, mais soulève des questions semblables. Voir [fin d’une union de fait](/fr/guides/fin-d-une-union-de-fait-au-portugal).

## Quand consulter une avocate
Avant de signer tout accord et, surtout, en présence d’enfants mineurs, d’un logement avec crédit immobilier, de sociétés ou d’un désaccord. Voir [ai-je besoin d’un avocat pour divorcer ?](/fr/guides/avocat-divorce-au-portugal) et le domaine [Droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).$t$, $t$[{"q": "Puis-je divorcer si mon conjoint ne le veut pas ?", "a": "Oui. Le divorce sans consentement est demandé au tribunal et ne dépend pas de la volonté de l’autre. Il faut prouver la rupture définitive du mariage, par exemple par un an consécutif de séparation de fait."}, {"q": "Faut-il être séparés depuis un certain temps pour divorcer par consentement mutuel ?", "a": "Non. Le divorce par consentement mutuel peut être demandé à tout moment, sans durée minimale de mariage ou de séparation."}]$t$::jsonb),
  ($t$divorcio-por-mutuo-consentimento$t$, 'fr', $t$divorce-par-consentement-mutuel-au-portugal$t$, $t$Divorce par consentement mutuel$t$, $t$Divorce par consentement mutuel au Portugal : documents et coût$t$, $t$Comment demander le divorce par consentement mutuel à l’état civil portugais : accords nécessaires, documents, enfants mineurs, partage des biens, délai et coût.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Divorce par consentement mutuel à l’état civil$t$, $t$Le divorce par consentement mutuel se demande dans n’importe quel bureau de l’état civil au Portugal, par les deux époux ou par l’intermédiaire d’un avocat. C’est la voie la plus rapide et la moins chère : il coûte 280 €, ou 625 € s’il inclut le partage et l’enregistrement des biens du couple. Pour que la procédure se fasse à l’état civil, le couple doit être d’accord non seulement sur le divorce, mais aussi sur les enfants, le logement familial et les pensions.$t$, $t$## Accords et documents
- Demande signée par les deux époux ou par leurs avocats.
- Liste des biens communs, avec leur valeur. S’il n’y a pas de biens communs, on le déclare.
- Accord sur l’autorité parentale des enfants mineurs, si elle n’est pas encore réglée (voir [autorité parentale](/fr/guides/autorite-parentale-au-portugal)).
- Accord sur la pension alimentaire due à l’époux qui en a besoin, ou déclaration qu’aucun n’en a besoin (voir [pension pour l’ex-conjoint](/fr/guides/pension-alimentaire-ex-conjoint-au-portugal)).
- Accord sur le sort du logement familial (voir [qui garde le logement](/fr/guides/logement-familial-divorce-au-portugal)).
- Certificat du contrat de mariage, si le couple en a fait un.

## Déroulement de la procédure
- La demande est déposée à l’état civil ou via le service en ligne de l’état civil.
- L’officier de l’état civil vérifie les accords. S’ils ne protègent pas suffisamment les intérêts de l’un des époux ou des enfants, il invite le couple à les modifier.
- **Avec des enfants mineurs :** l’accord sur l’autorité parentale est transmis au ministère public, qui se prononce dans un délai de 30 jours. En cas de désaccord du ministère public, le couple peut modifier l’accord ; à défaut, le dossier est transmis au tribunal.
- Lors de la conférence, les époux confirment leur volonté de divorcer et l’officier prononce le divorce, qui est mentionné en marge de l’acte de mariage.

## Partage des biens dans la même procédure
Le couple peut partager ses biens communs dans la procédure de divorce elle-même, y compris l’enregistrement des immeubles, ou le faire plus tard. Voir [partage des biens](/fr/guides/partage-des-biens-divorce-au-portugal).

## Si l’accord échoue sur un point
Si le couple veut divorcer mais ne s’entend pas sur l’un des accords, la demande peut être faite au tribunal, qui tranche les points en désaccord. Si le désaccord porte sur le divorce lui-même, la voie est le [divorce sans consentement](/fr/guides/divorce-sans-consentement-au-portugal).

## Si vous ne pouvez pas payer
Les personnes aux revenus modestes peuvent demander l’aide juridictionnelle à la Sécurité sociale, qui peut les dispenser des frais. Voir [combien coûte un divorce](/fr/guides/cout-d-un-divorce-au-portugal).$t$, $t$[{"q": "Combien de temps dure un divorce à l’état civil ?", "a": "Sans enfants mineurs, il est souvent prononcé en quelques semaines, selon l’agenda du bureau. Avec des enfants mineurs, il faut ajouter l’avis du ministère public, qui dispose de 30 jours."}, {"q": "Devons-nous aller tous les deux à l’état civil ?", "a": "En règle générale, les deux signent la demande et assistent à la conférence. Si l’un des époux vit loin ou à l’étranger, vérifiez à l’avance s’il peut être représenté par un mandataire et préparez la procuration."}]$t$::jsonb),
  ($t$divorcio-sem-consentimento$t$, 'fr', $t$divorce-sans-consentement-au-portugal$t$, $t$Divorce sans consentement$t$, $t$Divorce sans consentement au Portugal : motifs et procédure$t$, $t$Comment divorcer au Portugal quand l’autre époux refuse : motifs (un an de séparation de fait, rupture définitive), tentative de conciliation et délais.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Divorce sans consentement : quand l’autre refuse$t$, $t$Lorsque l’un des époux ne veut pas divorcer, ou qu’aucun accord n’est possible, l’autre peut demander le divorce sans consentement au tribunal. Il n’est pas nécessaire de prouver une faute : il suffit de prouver l’un des motifs prévus par la loi, le plus courant étant un an consécutif de séparation de fait. L’avocat est obligatoire. Pour les habitants d’Albufeira, l’affaire relève du tribunal de la famille et des mineurs de Portimão.$t$, $t$## Motifs
- Séparation de fait pendant un an consécutif.
- Altération des facultés mentales de l’autre époux, depuis plus d’un an, suffisamment grave pour compromettre la vie commune.
- Absence de l’autre époux, sans nouvelles, pendant au moins un an.
- Tout autre fait montrant la rupture définitive du mariage, indépendamment de la faute. Par exemple, des violences conjugales, un abandon ou une relation qui n’existe plus.

La séparation de fait peut exister même si le couple vit encore sous le même toit, mais elle est alors plus difficile à prouver.

## Déroulement de la procédure
- L’avocate dépose la requête devant le tribunal de la famille et des mineurs.
- Le juge fixe une tentative de conciliation. Si le couple trouve un accord, la procédure devient un divorce par consentement mutuel, ce qui raccourcit beaucoup le chemin.
- Sans accord, l’autre époux est invité à répondre, puis viennent les preuves, documents et témoins.
- Pendant la procédure, le juge peut fixer des mesures provisoires pour les enfants, le logement familial et les pensions.

## À partir de quand jouent les effets
Pour les biens, les effets du divorce remontent à la date d’introduction de la demande. Si la séparation de fait est prouvée, chacun des époux peut demander qu’ils remontent à la date de fin de la vie commune. Cela compte pour le [partage des biens](/fr/guides/partage-des-biens-divorce-au-portugal).

## Dommages et intérêts
L’époux qui a subi un préjudice causé par l’autre peut demander réparation, selon les règles générales de la responsabilité civile, dans une action distincte.

## Durée
Tout dépend de l’opposition de l’autre époux et de l’agenda du tribunal : quelques mois en cas d’accord lors de la conciliation, un an ou plus en cas de litige. Voir [combien coûte un divorce](/fr/guides/cout-d-un-divorce-au-portugal).

## Quand consulter une avocate
Avant de quitter le domicile ou de cesser de contribuer aux charges du ménage, car ces décisions peuvent avoir des conséquences. Voir [ai-je besoin d’un avocat pour divorcer ?](/fr/guides/avocat-divorce-au-portugal) et le guide général du [divorce au Portugal](/fr/guides/divorce-au-portugal).$t$, $t$[{"q": "Puis-je demander le divorce si nous vivons encore sous le même toit ?", "a": "Oui, à condition de prouver la rupture définitive du mariage. La séparation de fait peut exister sous le même toit, mais elle est plus difficile à prouver : témoins et documents sont donc importants."}, {"q": "Mon conjoint peut-il empêcher le divorce ?", "a": "Non. Il peut contester les faits, mais une fois le motif prouvé, le tribunal prononce le divorce. L’opposition peut retarder la procédure, pas l’empêcher."}]$t$::jsonb),
  ($t$quanto-custa-um-divorcio$t$, 'fr', $t$cout-d-un-divorce-au-portugal$t$, $t$Combien coûte un divorce$t$, $t$Combien coûte un divorce au Portugal et combien de temps dure-t-il$t$, $t$Coût d’un divorce au Portugal : 280 € à l’état civil (625 € avec partage), frais de justice, honoraires d’avocat, impôts et délais habituels.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Combien coûte un divorce et combien de temps dure-t-il ?$t$, $t$Le divorce par consentement mutuel à l’état civil coûte 280 €, ou 625 € avec le partage et l’enregistrement des biens du couple, et se règle généralement en quelques semaines. Le divorce sans consentement, au tribunal, coûte plus cher, avec les frais de justice et les honoraires d’avocat, et dure des mois, parfois plus d’un an. Ce qui pèse le plus sur le coût et la durée, c’est le degré d’accord entre les époux.$t$, $t$## À l’état civil
- Divorce par consentement mutuel : 280 €.
- Divorce avec partage et enregistrement des biens du couple : 625 €.
- Délai : quelques semaines sans enfants mineurs. Avec des enfants mineurs, il faut ajouter l’avis du ministère public, qui dispose de 30 jours. Voir [divorce par consentement mutuel](/fr/guides/divorce-par-consentement-mutuel-au-portugal).

## Au tribunal
- Chaque partie paie des frais de justice fixés par la loi, et d’autres frais peuvent s’ajouter en fin de procédure.
- L’avocat est obligatoire.
- Délai : quelques mois en cas d’accord lors de la conciliation ; un an ou plus en cas de litige sur le divorce, les enfants ou les biens. Voir [divorce sans consentement](/fr/guides/divorce-sans-consentement-au-portugal).

## Honoraires d’avocat
Ils dépendent du travail à réaliser : un accord simple sans enfants ni biens immobiliers n’a rien à voir avec un divorce contentieux comprenant l’autorité parentale et le partage. Après la première consultation, nous envoyons une proposition d’honoraires claire, avant de commencer.

## Impôts sur le partage
Celui qui garde un bien immobilier au-delà de sa moitié verse une soulte à l’autre et peut devoir payer l’IMT (droits de mutation) et le droit de timbre sur l’excédent. Voir [partage des biens](/fr/guides/partage-des-biens-divorce-au-portugal).

## Aide juridictionnelle
Les personnes aux revenus modestes peuvent demander à la Sécurité sociale la dispense des frais et la désignation d’un avocat. La demande est examinée selon les revenus du foyer.

## Ce qui rend un divorce plus cher
- Le désaccord sur les enfants ou le logement.
- Des biens difficiles à évaluer : sociétés, immeubles grevés d’un crédit ou biens à l’étranger.
- Les retards dans le partage, qui maintiennent les biens en indivision pendant des années.

Pour une vue d’ensemble des étapes, voir [divorce au Portugal](/fr/guides/divorce-au-portugal).$t$, $t$[{"q": "Un divorce peut-il être gratuit ?", "a": "Oui, si le couple, ou l’époux qui le demande, a droit à l’aide juridictionnelle, demandée à la Sécurité sociale selon les revenus."}, {"q": "Vaut-il la peine de faire le partage dans le divorce ?", "a": "Souvent, oui : à l’état civil, le divorce avec partage et enregistrement des biens coûte 625 € et règle tout en une seule procédure. Ce n’est possible qu’en cas d’accord sur la répartition des biens."}]$t$::jsonb),
  ($t$partilha-de-bens-no-divorcio$t$, 'fr', $t$partage-des-biens-divorce-au-portugal$t$, $t$Partage des biens dans le divorce$t$, $t$Partage des biens lors d’un divorce au Portugal : régimes et étapes$t$, $t$Comment les biens sont partagés lors d’un divorce au Portugal : communauté d’acquêts, communauté universelle, séparation de biens, dettes, soultes et inventaire.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Le partage des biens dans le divorce$t$, $t$Avec le divorce, les biens communs du couple doivent être partagés. Ce qui est commun dépend du régime matrimonial : dans le régime le plus fréquent, la communauté d’acquêts, les biens acquis pendant le mariage sont communs, sauf ceux reçus par succession ou donation. Le partage peut se faire à l’amiable, à l’état civil, chez le notaire ou avec un avocat, ou, sans accord, par une procédure d’inventaire. Chaque époux reçoit la moitié de la valeur des biens communs, une fois les dettes communes payées.$t$, $t$## Régimes matrimoniaux
- **Communauté d’acquêts (comunhão de adquiridos) :** c’est le régime de ceux qui se sont mariés sans contrat de mariage. Les biens que chacun possédait avant le mariage et ceux reçus par succession ou donation sont propres ; les revenus du travail et les biens acquis pendant le mariage sont communs.
- **Communauté universelle (comunhão geral) :** presque tous les biens sont communs, y compris ceux d’avant le mariage. Mais, lors du divorce, aucun époux ne peut recevoir plus que ce qu’il aurait reçu en communauté d’acquêts.
- **Séparation de biens (separação de bens) :** il n’y a pas de biens communs. Les biens achetés à deux se partagent comme entre des copropriétaires. Ce régime est obligatoire, par exemple, pour ceux qui se marient à 60 ans ou plus.

## La date qui compte
Les effets du divorce sur les biens remontent à la date de la demande. Si la séparation de fait est prouvée, on peut demander qu’ils remontent à la date de fin de la vie commune. Ce que chacun a acquis après cette date n’entre pas dans le partage.

## Dettes
- Sont communes les dettes contractées par les deux, celles contractées par l’un pour les charges normales de la vie familiale et, en règle générale, celles contractées dans l’intérêt commun.
- Le partage n’engage pas les créanciers : la banque peut continuer à réclamer aux deux tant qu’elle n’accepte pas une autre solution (voir [qui garde le logement](/fr/guides/logement-familial-divorce-au-portugal)).

## Récompenses
Si l’argent propre d’un époux, par exemple un héritage, a servi à payer des biens communs, il a droit à une récompense lors du partage. L’inverse vaut aussi, lorsque de l’argent commun a payé des biens propres de l’un d’eux.

## Comment procéder
- **À l’amiable :** dans la procédure de divorce à l’état civil, ou plus tard, à l’état civil, chez le notaire ou par un acte authentifié par un avocat.
- **Sans accord :** par une procédure d’inventaire, au tribunal ou chez un notaire, où les biens sont listés, évalués et, si nécessaire, mis aux enchères entre les époux.
- **Soulte :** celui qui reçoit plus que sa moitié verse la différence à l’autre. S’il y a des immeubles, l’IMT et le droit de timbre peuvent être dus sur cet excédent.

## Quand consulter une avocate
Avant d’établir la liste des biens, remise dès le divorce, et chaque fois qu’il y a un logement avec crédit, des sociétés, des biens à l’étranger ou des doutes sur ce qui est propre ou commun. Voir le domaine [Droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).$t$, $t$[{"q": "La maison achetée avant le mariage entre-t-elle dans le partage ?", "a": "En communauté d’acquêts, non : c’est un bien propre. Mais si les mensualités du crédit ont été payées avec de l’argent commun pendant le mariage, l’autre époux peut avoir droit à une récompense."}, {"q": "Y a-t-il un délai pour faire le partage après le divorce ?", "a": "Il n’y a pas de délai légal. Mais tant que le partage n’est pas fait, les biens restent aux deux, ce qui complique leur vente, leur location ou l’obtention d’un crédit."}]$t$::jsonb),
  ($t$casa-de-morada-de-familia-no-divorcio$t$, 'fr', $t$logement-familial-divorce-au-portugal$t$, $t$Qui garde le logement familial$t$, $t$Logement familial et divorce au Portugal : qui garde la maison$t$, $t$Qui garde le logement lors d’un divorce au Portugal : bien commun, bien propre d’un époux ou location, crédit immobilier, enfants mineurs et attribution par le juge.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Qui garde le logement familial lors du divorce ?$t$, $t$Le sort du logement familial doit être décidé lors du divorce. Sans accord, le tribunal peut donner le logement à bail à l’un des époux, même s’il appartient seulement à l’autre, en tenant compte des besoins de chacun et de l’intérêt des enfants. Cette attribution décide qui y habite, pas qui en est propriétaire : la propriété du logement commun se règle lors du partage.$t$, $t$## Trois situations
- **Logement commun :** jusqu’au partage, le couple décide qui y habite ; sans accord, le tribunal tranche. Lors du partage, l’un peut garder le logement en versant une soulte à l’autre, ou il est vendu et le prix partagé (voir [partage des biens](/fr/guides/partage-des-biens-divorce-au-portugal)).
- **Logement appartenant à un seul époux :** il lui reste, mais le tribunal peut le donner à bail à l’autre s’il en a davantage besoin, par exemple parce que les enfants vivront avec lui.
- **Logement loué :** le bail peut être transféré à l’époux qui reste, par accord ou décision du tribunal, notifiée au bailleur.

## Le crédit immobilier
- Le divorce ne modifie pas le contrat avec la banque : les deux restent emprunteurs.
- Si l’un garde le logement, il demande à la banque de libérer l’autre du crédit. La banque vérifie s’il peut rembourser seul et peut exiger des garanties.
- En attendant, si les mensualités ne sont pas payées, la banque peut réclamer la dette à l’un comme à l’autre.
- Ce que l’un paie au-delà de sa part après la séparation peut, en règle générale, être régularisé lors du partage. L’idéal est de le prévoir par écrit dans l’accord.

## L’intérêt des enfants
L’intérêt des enfants mineurs pèse lourd. Le logement revient souvent au parent chez qui les enfants vont vivre, pour préserver l’école et les habitudes (voir [autorité parentale](/fr/guides/autorite-parentale-au-portugal)).

## Pendant la procédure
En cas de divorce contentieux, le juge peut décider provisoirement qui reste dans le logement pendant la procédure. En cas de violences conjugales, des mesures urgentes permettent d’éloigner l’agresseur du domicile.

## Si vous n’êtes pas mariés
Les mêmes règles sur le logement s’appliquent en grande partie à la fin d’une union de fait. Voir [fin d’une union de fait](/fr/guides/fin-d-une-union-de-fait-au-portugal).$t$, $t$[{"q": "Puis-je changer les serrures et empêcher mon conjoint d’entrer ?", "a": "Vous ne devriez pas. Tant qu’il n’y a pas d’accord ou de décision du tribunal, les deux ont le droit d’utiliser le logement familial. En cas de violences conjugales, des mesures urgentes permettent d’éloigner l’agresseur."}, {"q": "Qui paie le crédit de la maison après la séparation ?", "a": "Les deux restent tenus envers la banque. Entre les époux, ce que l’un paie au-delà de sa part peut être régularisé lors du partage."}]$t$::jsonb),
  ($t$regulacao-responsabilidades-parentais$t$, 'fr', $t$autorite-parentale-au-portugal$t$, $t$Autorité parentale$t$, $t$Autorité parentale au Portugal : résidence et droit de visite$t$, $t$Comment organiser l’autorité parentale après une séparation au Portugal : décisions importantes, résidence de l’enfant, visites, pension alimentaire, accord ou tribunal.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Autorité parentale (garde des enfants) au Portugal$t$, $t$Lorsque les parents se séparent, mariés ou non, il faut organiser l’exercice de l’autorité parentale : avec qui vit l’enfant, comment se passent les relations avec l’autre parent, qui décide de quoi et combien chacun paie. Cela peut se faire à l’amiable, à l’état civil ou au tribunal, ou, sans accord, par décision du tribunal. Le droit portugais ne parle plus de « garde » : il parle de résidence et de responsabilités parentales, exercées en règle générale par les deux parents.$t$, $t$## Qui décide de quoi
- **Questions d’importance particulière**, comme le choix de l’école, les interventions médicales non urgentes ou le départ à l’étranger : les deux parents décident ensemble. Sauf lorsque ce serait contraire à l’intérêt de l’enfant, par exemple en cas de violences conjugales.
- **Actes de la vie courante**, comme les routines quotidiennes : décidés par le parent avec qui l’enfant se trouve à ce moment-là.

## Résidence et relations personnelles
- La résidence peut être fixée chez un parent, avec des visites régulières chez l’autre, ou en alternance (voir [résidence alternée](/fr/guides/residence-alternee-au-portugal)).
- Les visites doivent être précises : week-ends, jours en semaine, vacances scolaires, Noël, anniversaires et appels téléphoniques ou vidéo.

## Pension alimentaire
L’accord fixe la contribution de chacun à l’entretien, à l’éducation et à la santé de l’enfant. Voir [pension alimentaire pour les enfants](/fr/guides/pension-alimentaire-au-portugal).

## Accord ou tribunal
- **Parents mariés qui divorcent par consentement mutuel :** l’accord fait partie de la procédure de divorce (voir [divorce par consentement mutuel](/fr/guides/divorce-par-consentement-mutuel-au-portugal)).
- **Parents non mariés ou séparés de fait :** depuis 2017, ils peuvent déposer l’accord dans n’importe quel bureau de l’état civil. Le ministère public vérifie qu’il protège l’intérêt de l’enfant.
- **Sans accord :** l’affaire relève du tribunal de la famille et des mineurs. Pour les habitants d’Albufeira, c’est celui de Portimão. Une conférence des parents a lieu, et le juge peut orienter vers la médiation familiale ou une audition technique spécialisée. L’enfant est entendu, selon son âge et sa maturité.

## Modifier ou faire respecter
- Lorsque la situation change (déménagement, nouvel emploi, nouveaux besoins de l’enfant), on peut demander une modification.
- Si un parent ne respecte pas les visites ou la pension, on peut demander au tribunal de l’y contraindre (voir [pension alimentaire impayée](/fr/guides/pension-alimentaire-impayee-au-portugal)).
- Partir loin avec l’enfant exige un accord ou une décision du tribunal (voir [partir à l’étranger avec ses enfants](/fr/guides/demenagement-a-l-etranger-avec-enfants)).$t$, $t$[{"q": "À partir de quel âge mon enfant peut-il choisir avec qui vivre ?", "a": "La loi ne fixe pas d’âge à partir duquel l’enfant décide. Le tribunal l’entend, en principe à partir de 12 ans ou plus tôt s’il en a la maturité, et tient compte de son avis, mais décide selon son intérêt supérieur."}, {"q": "Les parents qui n’ont jamais été mariés doivent-ils aussi organiser l’autorité parentale ?", "a": "Oui. Les règles sont les mêmes. Ils peuvent le faire à l’amiable, à l’état civil ou au tribunal, ou demander au tribunal de trancher."}]$t$::jsonb),
  ($t$residencia-alternada$t$, 'fr', $t$residence-alternee-au-portugal$t$, $t$Résidence alternée$t$, $t$Résidence alternée au Portugal : fonctionnement et décision du juge$t$, $t$Résidence alternée des enfants après une séparation au Portugal : principe, décision du juge même sans accord, rythmes habituels, pension alimentaire et impôts.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Résidence alternée : l’enfant vit chez ses deux parents$t$, $t$En résidence alternée (residência alternada), l’enfant passe des périodes semblables chez chacun de ses parents, par exemple une semaine chez chacun. Depuis 2020, la loi portugaise prévoit expressément que le tribunal peut fixer la résidence alternée même sans accord des parents, chaque fois que cela correspond à l’intérêt supérieur de l’enfant. Elle fonctionne mieux lorsque les parents habitent près l’un de l’autre et de l’école et qu’ils communiquent au sujet de l’enfant.$t$, $t$## Ce que le tribunal examine
- La distance entre les domiciles des parents et l’école.
- L’âge de l’enfant, ses habitudes et ses liens avec chaque parent.
- La capacité des parents à coopérer au quotidien.
- L’avis de l’enfant, entendu selon son âge et sa maturité.

La résidence alternée n’est pas fixée lorsqu’elle est contraire à l’intérêt de l’enfant, par exemple en cas de violences conjugales ou de conflit grave entre les parents.

## Rythmes habituels
- Une semaine sur deux, avec un changement le vendredi ou le dimanche.
- Des périodes plus courtes pour les jeunes enfants, par exemple deux jours chez chaque parent et un week-end sur deux.
- Vacances scolaires partagées à parts égales, avec les fêtes en alternance d’une année sur l’autre.

## Pension alimentaire
La résidence alternée ne supprime pas automatiquement la pension alimentaire. En règle générale, chacun assume les dépenses du temps passé avec l’enfant, et les frais communs (école, santé, activités) se partagent à parts égales ou au prorata des revenus. Si les revenus des parents sont très différents, une pension peut être mise à la charge de celui qui gagne le plus. Voir [pension alimentaire pour les enfants](/fr/guides/pension-alimentaire-au-portugal).

## Impôts et prestations
Pour l’impôt sur le revenu portugais (IRS), l’enfant en résidence alternée peut compter dans le foyer de chaque parent, et les déductions pour l’enfant à charge sont partagées entre les deux. L’accord doit aussi préciser l’adresse qui figure sur les documents de l’enfant et qui perçoit les allocations familiales.

## Comment la demander
À l’amiable, à l’état civil ou au tribunal, ou dans une procédure de fixation ou de modification de l’autorité parentale. Voir [autorité parentale](/fr/guides/autorite-parentale-au-portugal).$t$, $t$[{"q": "Avec la résidence alternée, n’y a-t-il plus de pension alimentaire ?", "a": "Pas toujours. Chacun paie les dépenses du temps passé avec l’enfant, mais les frais communs se partagent et, si les revenus sont très différents, celui qui gagne le plus peut devoir verser une pension."}, {"q": "Un jeune enfant peut-il être en résidence alternée ?", "a": "La loi ne fixe pas d’âge minimum. Avec de jeunes enfants, les tribunaux ont tendance à adapter le régime, avec des périodes plus courtes et plus fréquentes chez chaque parent."}]$t$::jsonb),
  ($t$pensao-de-alimentos$t$, 'fr', $t$pension-alimentaire-au-portugal$t$, $t$Pension alimentaire pour les enfants$t$, $t$Pension alimentaire au Portugal : montant, frais et âge limite$t$, $t$Comment se fixe la pension alimentaire pour les enfants au Portugal : besoins de l’enfant, revenus des parents, frais de santé et d’éducation, indexation, jusqu’à 25 ans.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Pension alimentaire pour les enfants : combien et jusqu’à quand$t$, $t$La pension alimentaire (pensão de alimentos) est la contribution d’un parent à l’entretien, au logement, à l’habillement, à la santé et à l’éducation de l’enfant, généralement versée par le parent chez qui l’enfant ne vit pas. Il n’existe pas de barème légal : le montant dépend des besoins de l’enfant et des ressources de chaque parent. L’obligation continue après 18 ans, jusqu’à 25 ans, tant que l’enfant poursuit ses études ou une formation professionnelle.$t$, $t$## Comment le montant est fixé
- **Besoins de l’enfant :** âge, école, santé, activités et niveau de vie dont il bénéficiait.
- **Ressources de chaque parent :** revenus, charges et capacité de travail, pas seulement le salaire déclaré.
- Le parent chez qui vit l’enfant contribue aussi, par le logement et les soins du quotidien.
- En [résidence alternée](/fr/guides/residence-alternee-au-portugal), les règles sont différentes : chacun assume les dépenses de son temps et les frais communs se partagent.

## Ce que l’accord doit prévoir
- Le montant mensuel, la date et le mode de paiement, par exemple par virement.
- L’indexation annuelle, par exemple sur l’inflation.
- Le partage des frais de santé et d’éducation, souvent par moitié, sur justificatif.
- Le partage des dépenses exceptionnelles, comme un appareil dentaire ou un voyage scolaire.

## Après 18 ans
La pension continue jusqu’à 25 ans si l’enfant poursuit ses études ou sa formation professionnelle. Elle cesse si l’enfant abandonne librement ses études ou si le parent débiteur prouve que la demande n’est plus raisonnable.

## Modifier le montant
Si les revenus ou les besoins changent de façon importante, on peut demander une modification, à l’amiable ou au tribunal. Jusqu’à la nouvelle décision, le montant fixé reste dû.

## En cas de non-paiement
Le tribunal peut ordonner une retenue directe sur le salaire et, dans certains cas, l’État avance la pension. Voir [pension alimentaire impayée](/fr/guides/pension-alimentaire-impayee-au-portugal).

## Où elle est fixée
Dans l’accord sur l’[autorité parentale](/fr/guides/autorite-parentale-au-portugal), homologué à l’état civil ou au tribunal, ou par décision du tribunal.$t$, $t$[{"q": "Existe-t-il un montant minimum de pension alimentaire ?", "a": "La loi ne fixe pas de minimum. Même lorsque le parent a de faibles revenus, les tribunaux ont tendance à fixer une pension, même réduite, car l’entretien des enfants est une obligation prioritaire."}, {"q": "Si je perds mon emploi, puis-je arrêter de payer ?", "a": "Pas de votre propre initiative. La pension reste due jusqu’à sa modification par un accord homologué ou par le tribunal. Demandez la modification dès que votre situation change."}]$t$::jsonb),
  ($t$pensao-de-alimentos-nao-paga$t$, 'fr', $t$pension-alimentaire-impayee-au-portugal$t$, $t$Pension alimentaire impayée$t$, $t$Pension alimentaire impayée au Portugal : que faire$t$, $t$Que faire quand le père ou la mère ne paie pas la pension alimentaire au Portugal : procédure, retenue sur salaire, fonds de garantie de l’État et infraction pénale.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Pension alimentaire impayée : que pouvez-vous faire ?$t$, $t$Si l’autre parent ne paie pas la pension alimentaire, vous pouvez demander au tribunal de la recouvrer, y compris les arriérés. Le moyen le plus efficace est souvent la retenue directe sur le salaire, la pension de retraite ou d’autres revenus du débiteur. Lorsque le recouvrement est impossible et que le foyer de l’enfant a de faibles revenus, l’État peut avancer la pension par le Fonds de garantie des aliments dus aux mineurs. Le non-paiement peut aussi constituer une infraction pénale.$t$, $t$## Premières démarches
- Rassemblez l’accord ou le jugement fixant la pension et les justificatifs de ce qui a été payé ou non.
- Une mise en demeure écrite peut régler des retards ponctuels. Sinon, ne laissez pas s’accumuler les mois impayés.

## Procédure devant le tribunal
- La demande se fait au tribunal qui a fixé la pension, ou à celui du domicile de l’enfant. Le débiteur est invité à payer et peut être condamné à une amende et à des dommages et intérêts.
- **Retenue sur salaire :** le tribunal peut ordonner à l’employeur, à la Sécurité sociale ou à quiconque verse des revenus au débiteur de retenir la pension et de la verser directement.
- **Exécution forcée :** à défaut de revenus saisissables, les comptes et autres biens peuvent être saisis.

## Le Fonds de garantie des aliments dus aux mineurs
- Il peut être sollicité lorsque le débiteur ne paie pas et que la retenue sur ses revenus est impossible.
- Le foyer de l’enfant doit avoir de faibles revenus : par personne, pas plus que l’IAS (indice de référence des prestations sociales, 537,13 € en 2026).
- Le tribunal fixe le montant, dans la limite d’un IAS par mois et par débiteur. La Sécurité sociale paie, puis réclame le remboursement au débiteur.
- Le Fonds paie à partir du mois qui suit la décision du tribunal. Les mois antérieurs restent dus par le débiteur.

## L’infraction pénale
Le parent qui, pouvant payer, ne verse pas la pension dans les deux mois suivant l’échéance commet une infraction. Les poursuites dépendent d’une plainte et peuvent entraîner une amende ou, dans les cas les plus graves, une peine de prison.

## Si le débiteur vit à l’étranger
Des instruments européens et internationaux permettent de recouvrer les pensions dans d’autres pays. Avec l’accord ou le jugement portugais, la demande passe par les autorités centrales.

## Voir aussi
[Pension alimentaire pour les enfants](/fr/guides/pension-alimentaire-au-portugal) et [autorité parentale](/fr/guides/autorite-parentale-au-portugal).$t$, $t$[{"q": "Puis-je empêcher les visites si l’autre parent ne paie pas la pension ?", "a": "Non. La pension alimentaire et les relations personnelles sont des obligations indépendantes. Empêcher les visites peut être considéré comme un manquement de votre part."}, {"q": "Le Fonds de garantie paie-t-il les arriérés ?", "a": "Non. Le Fonds paie à partir du mois qui suit la décision du tribunal qui l’y condamne. Les mois antérieurs restent dus par le débiteur."}]$t$::jsonb),
  ($t$mudar-de-pais-com-os-filhos$t$, 'fr', $t$demenagement-a-l-etranger-avec-enfants$t$, $t$Partir à l’étranger avec ses enfants$t$, $t$Partir à l’étranger avec ses enfants après une séparation$t$, $t$Partir dans un autre pays ou une autre ville avec son enfant sans l’accord de l’autre parent ? Accord, tribunal, enlèvement international, Convention de La Haye.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Partir à l’étranger avec ses enfants après une séparation$t$, $t$Transférer la résidence d’un enfant à l’étranger est, en droit portugais, une question d’importance particulière : il faut l’accord des deux parents ou une décision du tribunal. Il peut en être de même d’un déménagement dans une ville éloignée qui rend les visites impossibles. Emmener l’enfant dans un autre pays sans cet accord peut constituer un enlèvement international d’enfant et entraîner son retour immédiat, en application de la Convention de La Haye. En Algarve, où vivent tant de familles internationales, la question se pose souvent.$t$, $t$## Avant de partir
- Parlez-en avec l’autre parent et proposez un nouveau rythme de visites : vacances plus longues, appels vidéo réguliers, partage des voyages et de leur coût.
- Mettez l’accord par écrit et demandez la modification de l’[autorité parentale](/fr/guides/autorite-parentale-au-portugal).
- Sans accord, demandez au tribunal de trancher avant le départ.

## Comment le tribunal décide
Le critère est l’intérêt supérieur de l’enfant. Le tribunal tient compte des motifs du départ (emploi, soutien familial), des liens de l’enfant avec chaque parent, de l’école et de la langue, et de la possibilité de maintenir les relations avec le parent qui reste.

## Enlèvement international d’enfant
- Si un enfant est emmené ou retenu dans un autre pays sans autorisation, le parent peut demander son retour en vertu de la Convention de La Haye de 1980 et, entre pays de l’Union européenne, du règlement Bruxelles II ter.
- Au Portugal, la demande passe par l’autorité centrale, la Direction générale de la réinsertion et des services pénitentiaires (DGRSP).
- Le temps compte : si la demande est faite plus d’un an après, le tribunal peut refuser le retour si l’enfant s’est déjà intégré dans le nouveau pays.
- Emmener ou retenir l’enfant en violation d’une décision sur sa résidence peut aussi constituer une infraction pénale.

## Vacances à l’étranger
Les vacances à l’étranger devraient être prévues dans l’accord : préavis, dates, destination et qui garde les documents de l’enfant. Cela évite les conflits et les questions à la frontière.

## Couples étrangers
Si l’un des parents souhaite retourner dans son pays d’origine, voir aussi [divorce des étrangers au Portugal](/fr/guides/divorce-des-etrangers-au-portugal), car la compétence des tribunaux dépend de la résidence habituelle de l’enfant.$t$, $t$[{"q": "Puis-je déménager dans une autre ville du Portugal avec mon enfant ?", "a": "Si le déménagement rend les visites impossibles ou implique un changement d’école, il faut l’accord de l’autre parent ou une décision du tribunal. Les déménagements qui n’affectent pas les visites, en règle générale, n’en ont pas besoin."}, {"q": "L’autre parent a emmené mon enfant hors du Portugal. Que faire ?", "a": "Agissez immédiatement : contactez une avocate et l’autorité centrale, la DGRSP, pour demander le retour en vertu de la Convention de La Haye. Les demandes faites dans la première année ont plus de poids."}]$t$::jsonb),
  ($t$pensao-de-alimentos-ex-conjuge$t$, 'fr', $t$pension-alimentaire-ex-conjoint-au-portugal$t$, $t$Pension pour l’ex-conjoint$t$, $t$Pension alimentaire pour l’ex-conjoint au Portugal$t$, $t$Quand un ex-époux a droit à une pension alimentaire après le divorce au Portugal, comment le montant est fixé, combien de temps elle dure et quand elle cesse.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$La pension alimentaire entre ex-époux$t$, $t$Après le divorce, la règle au Portugal est que chacun doit subvenir à ses propres besoins. La pension pour l’ex-conjoint est l’exception : elle n’est due qu’à celui qui en a besoin et ne peut pas subvenir à ses besoins, et lorsque l’autre a les moyens de payer. Elle ne sert pas à maintenir le niveau de vie du couple. Les aliments dus aux enfants passent toujours en premier.$t$, $t$## Ce que le tribunal prend en compte
- La durée du mariage et la contribution de chacun à l’économie du ménage.
- L’âge, l’état de santé, les qualifications professionnelles et les possibilités d’emploi.
- Le temps à consacrer aux enfants communs.
- Les revenus de chacun et un éventuel remariage ou union de fait.

## Durée
La loi ne fixe pas de durée, mais la pension est souvent temporaire, pour laisser au bénéficiaire le temps de réorganiser sa vie, de reprendre un emploi ou de terminer une formation. Elle peut être refusée pour des raisons manifestes d’équité.

## Quand elle cesse
- Remariage ou union de fait du bénéficiaire.
- Lorsque le bénéficiaire n’en a plus besoin, ou que le débiteur ne peut plus payer.
- Lorsque la conduite morale du bénéficiaire l’en rend indigne.

## Compensation pour l’investissement dans la famille
C’est différent de la pension : l’époux qui a contribué de façon nettement supérieure aux charges de la vie familiale, par exemple en arrêtant de travailler ou en renonçant à sa carrière pour s’occuper du foyer et des enfants, peut avoir droit à une compensation. En règle générale, elle se réclame lors du [partage des biens](/fr/guides/partage-des-biens-divorce-au-portugal).

## Où elle est fixée
Dans le divorce par consentement mutuel, l’accord sur la pension entre époux est l’un des documents obligatoires (voir [divorce par consentement mutuel](/fr/guides/divorce-par-consentement-mutuel-au-portugal)). Sans accord, le tribunal décide.$t$, $t$[{"q": "Ai-je droit à une pension si j’ai arrêté de travailler pour m’occuper des enfants ?", "a": "C’est possible, si vous ne pouvez pas subvenir à vos besoins. Vous pouvez aussi avoir droit à une compensation pour votre contribution nettement supérieure à la vie familiale, réclamée en principe lors du partage."}, {"q": "La pension cesse-t-elle si mon ex-conjoint se remarie ?", "a": "Oui. Elle cesse en cas de remariage ou d’union de fait du bénéficiaire, et peut aussi prendre fin s’il n’en a plus besoin."}]$t$::jsonb),
  ($t$separacao-uniao-de-facto$t$, 'fr', $t$fin-d-une-union-de-fait-au-portugal$t$, $t$Fin d’une union de fait$t$, $t$Fin d’une union de fait au Portugal : logement, biens et enfants$t$, $t$Ce qui se passe à la fin d’une union de fait au Portugal : pas de divorce, mais le logement familial, les biens en indivision, les enfants et la pension alimentaire.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Fin de l’union de fait : ce qu’il faut régler$t$, $t$Au Portugal, l’union de fait (união de facto) prend fin par la volonté de l’un des partenaires, sans divorce ni procédure à l’état civil. Mais la séparation soulève les mêmes questions pratiques : qui garde le logement, comment partager les biens achetés ensemble et, s’il y a des enfants, l’organisation de l’autorité parentale. La grande différence est qu’il n’y a pas de régime matrimonial : ce que les deux ont acheté appartient aux deux, dans les proportions indiquées lors de l’achat.$t$, $t$## Comment elle prend fin
- Par la volonté de l’un des partenaires, par le mariage de l’un d’eux ou par le décès.
- Aucune procédure n’est nécessaire. Une déclaration judiciaire de dissolution n’est requise que pour exercer des droits qui en dépendent.
- Pensez à mettre à jour votre adresse fiscale et à cesser la déclaration d’impôts commune.

## Le logement
Les règles du divorce s’appliquent en grande partie : le tribunal peut attribuer le logement familial à l’un des partenaires, qu’il soit commun, propre à l’un d’eux ou loué, en tenant compte des besoins de chacun et de l’intérêt des enfants. Voir [qui garde le logement](/fr/guides/logement-familial-divorce-au-portugal).

## Les biens
- Les biens achetés à deux appartiennent aux deux, selon les quotes-parts indiquées dans l’acte ou, à défaut, à parts égales. Sans accord, le partage se fait par une action en partage judiciaire.
- Vis-à-vis de la banque, le crédit immobilier reste au nom des deux.
- Si l’un a payé des biens inscrits au seul nom de l’autre, il peut avoir droit à un remboursement, selon les circonstances.

## Les enfants
Les règles sont les mêmes que pour les parents mariés. L’accord sur l’autorité parentale peut être déposé dans n’importe quel bureau de l’état civil ou au tribunal. Voir [autorité parentale](/fr/guides/autorite-parentale-au-portugal) et [pension alimentaire pour les enfants](/fr/guides/pension-alimentaire-au-portugal).

## Pension entre ex-partenaires
Contrairement au mariage, les ex-partenaires d’une union de fait n’ont pas droit à une pension alimentaire l’un envers l’autre.

## Succession
Après la séparation, les droits que l’union de fait confère en cas de décès sont perdus. Voir le domaine [Droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).$t$, $t$[{"q": "Faut-il aller à l’état civil pour mettre fin à l’union de fait ?", "a": "Non. L’union de fait prend fin lorsque l’un des deux décide d’y mettre fin. Une déclaration judiciaire n’est nécessaire que pour exercer un droit qui dépend de la dissolution."}, {"q": "Mon ex-partenaire doit-il me verser une pension alimentaire ?", "a": "À vous, non : les ex-partenaires d’une union de fait n’ont pas droit à une pension. Pour les enfants communs, oui, dans les mêmes conditions qu’entre parents mariés."}]$t$::jsonb),
  ($t$divorcio-de-estrangeiros-em-portugal$t$, 'fr', $t$divorce-des-etrangers-au-portugal$t$, $t$Divorce des étrangers au Portugal$t$, $t$Divorce des étrangers au Portugal : tribunal et loi applicable$t$, $t$Divorce au Portugal lorsqu’un ou les deux époux sont étrangers ou se sont mariés à l’étranger : où demander, quelle loi s’applique, régime matrimonial et reconnaissance.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Divorce des étrangers et mariages internationaux au Portugal$t$, $t$Toute personne vivant au Portugal peut, en règle générale, divorcer au Portugal, même si elle est étrangère ou s’est mariée dans un autre pays. Dans l’Union européenne, la compétence des tribunaux dépend surtout de la résidence habituelle, et le couple peut choisir la loi applicable au divorce. À défaut de choix, c’est en principe la loi du pays où vivent les deux époux qui s’applique. Mais la loi qui régit les biens du couple peut être différente, ce qui change le partage.$t$, $t$## Où demander le divorce
Selon les règles européennes, les tribunaux portugais peuvent prononcer le divorce, entre autres, lorsque les deux époux ont leur résidence habituelle au Portugal, lorsque c’était leur dernière résidence commune et que l’un d’eux y vit encore, ou lorsque l’époux défendeur y réside. Un couple britannique, allemand ou français vivant en Algarve peut donc divorcer au Portugal.

## Quelle loi s’applique au divorce
- Le Portugal applique le règlement Rome III. Le couple peut choisir, par écrit, la loi du pays où il vit, de sa dernière résidence commune, de la nationalité de l’un d’eux ou du tribunal saisi.
- À défaut de choix, s’applique en principe la loi de la résidence habituelle commune au moment où la procédure commence. Pour ceux qui vivent en Algarve, c’est normalement la loi portugaise.

## Quelle loi s’applique aux biens
- Mariages célébrés depuis le 29 janvier 2019 : la loi choisie par le couple ou, à défaut, en principe celle de la première résidence habituelle commune après le mariage.
- Mariages antérieurs : en principe, selon la nationalité commune ou la résidence habituelle commune au moment du mariage.
- Un couple marié dans un autre pays et installé ensuite au Portugal peut voir ses biens régis par la loi de ce pays. Vérifiez-le avant le [partage des biens](/fr/guides/partage-des-biens-divorce-au-portugal).

## Documents
Il faut l’acte de mariage, en principe apostillé et traduit. Si l’un des époux est portugais, le mariage célébré à l’étranger doit d’abord être transcrit à l’état civil portugais.

## Reconnaissance
- Un divorce prononcé au Portugal est reconnu dans les autres pays de l’Union européenne sans procédure particulière.
- Un divorce prononcé hors de l’Union européenne doit, en règle générale, être révisé et confirmé par une cour d’appel portugaise pour produire ses effets au Portugal, par exemple pour mettre à jour l’état civil ou vendre un bien immobilier.

## Enfants
La compétence pour organiser l’autorité parentale dépend, en règle générale, de la résidence habituelle de l’enfant. Voir [partir à l’étranger avec ses enfants](/fr/guides/demenagement-a-l-etranger-avec-enfants).

## Consultations en français
Nous recevons en portugais, en anglais et en français, au cabinet à Albufeira ou par visioconférence. Voir le domaine [Droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).$t$, $t$[{"q": "Nous sommes étrangers, mariés dans notre pays et vivons en Algarve. Pouvons-nous divorcer au Portugal ?", "a": "En règle générale, oui : la résidence habituelle au Portugal permet d’y demander le divorce et, à défaut de choix de loi, la loi portugaise s’applique au divorce. Le régime des biens peut toutefois relever d’une autre loi, à vérifier avant le partage."}, {"q": "Pouvons-nous choisir la loi applicable à notre divorce ?", "a": "Oui. Le règlement Rome III permet de choisir par écrit, par exemple, la loi de la nationalité de l’un de vous ou celle du pays où vous vivez. Ce choix doit être fait avec conseil, car il change les règles du divorce."}]$t$::jsonb),
  ($t$advogado-de-divorcio$t$, 'fr', $t$avocat-divorce-au-portugal$t$, $t$Faut-il un avocat pour divorcer ?$t$, $t$Faut-il un avocat pour divorcer au Portugal ?$t$, $t$Quand l’avocat est obligatoire et quand il est utile dans un divorce au Portugal : consentement mutuel, divorce contentieux, enfants, logement, partage et honoraires.$t$, $t$Guide · Droit de la famille et des successions$t$, $t$Ai-je besoin d’un avocat pour divorcer ?$t$, $t$Dans le divorce par consentement mutuel à l’état civil, l’avocat n’est pas obligatoire. Dans le divorce sans consentement, au tribunal, il l’est. Même en cas d’accord, l’avocat est utile lorsqu’il y a des enfants mineurs, un logement avec crédit, des sociétés ou plusieurs biens, ou lorsque l’un des époux vit à l’étranger : un accord mal rédigé peut coûter bien plus cher par la suite que la consultation.$t$, $t$## Ce que fait un avocat dans un divorce
- Il explique les options et leurs conséquences avant toute décision, y compris celle de quitter le domicile.
- Il rédige les accords sur les enfants, le logement et les pensions pour qu’ils soient clairs et applicables (voir [autorité parentale](/fr/guides/autorite-parentale-au-portugal)).
- Il établit la liste des biens et prépare le [partage](/fr/guides/partage-des-biens-divorce-au-portugal), y compris les récompenses et les soultes.
- Il négocie avec l’autre époux ou son avocat.
- Il vous représente dans un [divorce sans consentement](/fr/guides/divorce-sans-consentement-au-portugal), dans l’inventaire et dans les procédures concernant les enfants.

## Quand c’est le plus utile
- Enfants mineurs, surtout si l’un des parents veut partir dans une autre ville ou un autre pays.
- Logement avec crédit, sociétés ou biens à l’étranger.
- L’un des époux est étranger ou vit hors du Portugal (voir [divorce des étrangers](/fr/guides/divorce-des-etrangers-au-portugal)).
- Un déséquilibre entre les époux, par exemple lorsque l’un a cessé de travailler pour s’occuper de la famille.
- Violences conjugales : il existe des mesures de protection urgentes.

## Honoraires
Ils dépendent du travail à réaliser et de l’existence ou non d’un litige. Après la première consultation, nous envoyons une proposition d’honoraires claire, avant de commencer. Voir [combien coûte un divorce](/fr/guides/cout-d-un-divorce-au-portugal).

## Quand nous contacter
Le plus tôt possible, idéalement avant de signer un accord ou de quitter le domicile. Pour les étapes de la procédure, voir [divorce au Portugal](/fr/guides/divorce-au-portugal). Nous recevons au cabinet à Albufeira ou par visioconférence, en portugais, en anglais et en français. Voir le domaine [Droit de la famille et des successions](/fr/services/droit-de-la-famille-et-des-successions).$t$, $t$[{"q": "Un seul avocat peut-il s’occuper du divorce des deux époux ?", "a": "Dans un divorce par consentement mutuel sans conflit, il est courant qu’un avocat prépare les accords pour le couple. En cas de désaccord, chaque époux doit avoir son propre avocat."}, {"q": "Recevez-vous des personnes qui vivent hors du Portugal ?", "a": "Oui. Les consultations peuvent se faire par visioconférence et, avec une procuration, l’avocate s’occupe des démarches au Portugal."}]$t$::jsonb)
) as t (pt_slug, lang, slug, nav_label, title, meta_description, eyebrow, h1, intro, body, faq)
join public.site_pages pt on pt.slug = t.pt_slug and pt.lang = 'pt' and pt.translation_of is null
where not exists (select 1 from public.site_pages x where x.translation_of = pt.id and x.lang = t.lang)
  and not exists (select 1 from public.site_pages x where x.lang = t.lang and x.slug = t.slug);
