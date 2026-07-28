# Foreign Agent Registration

**Category**: anti-corruption-toolkit
**Governing provisions**: Constitution, Article 2(16) (transparency and publication); Ordinary Statute 7001, Section 10 (Foreign Agent Registration); Ordinary Statute 7001, Section 11 (Anti-Corruption Commission); Constitution, Article 4(8)(e) (Financial Intelligence Unit); Organic Statute 716 (Public Integrity and Anti-Corruption Act)
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This tool captures the registration of any Person who acts at the direction or expense of a foreign government or foreign political party for the purpose of influencing government policy or public opinion in the Republic. It implements the registration regime in Ordinary Statute 7001, Section 10. It covers every Person described in Section 10(a), regardless of nationality, and every form of activity described in that subsection, regardless of channel. It does not cover the four exempt categories in Section 10(d): licensed news organizations reporting on foreign affairs, academic researchers, diplomatic personnel accredited under international law, and trade representatives engaged in commercial activities. The beneficial ownership verification tool in this directory traces any corporate counterparty back to a foreign principal; the lobby meeting logging tool flags every meeting with a registered foreign agent; the conflict-of-interest disclosure tool flags any official whose declared interests intersect with a foreign principal.

## Tool structure

### Role and responsibilities

The registrant (the Person acting at the direction or expense of a foreign government or foreign political party) files the registration, updates the registration within ten business days of any material change, and refrains from the covered activity until the registration is filed.

The Audit Office under Ordinary Statute 7001, Section 5(a) operates the registration registry and publishes registrations within five business days of filing under Section 10 and Constitution, Article 2(16)(e). The Anti-Corruption Commission under Section 11 monitors compliance, investigates suspected non-registration, and refers apparent violations for prosecution under Section 11(c) and Section 10(c).

The Financial Intelligence Unit under Constitution, Article 4(8)(e) receives cross-border financial intelligence relevant to foreign-agent activity and supports the Anti-Corruption Commission. The Constitutional Court under Constitution, Article 4(5) receives challenges where administrative inaction leaves a credible non-registration unaddressed.

### Prerequisites and access

The registry is hosted on the official transparency portal alongside the electronic procurement system under Ordinary Statute 7001, Section 3. It is published as a public dataset under Section 10 and Constitution, Article 2(16), available in machine-readable form under Section 7(d), with no authentication required to read it.

Data sources required for verification include the beneficial ownership registry under Section 5(b); the corporate registry under Organic Statute 711; the lobby meeting registry under Section 5(c); the conflict-of-interest disclosure records under Section 5(a); the procurement awards records under Section 3(d); and cross-border financial intelligence from the Financial Intelligence Unit under Constitution, Article 4(8)(e). Where a foreign principal is itself a government entity, verification also draws on the reciprocal-jurisdiction framework under Ordinary Statute 2001, Section 6.

Access to the underlying identity-verification records (identity document numbers, source-account numbers) is restricted. The published registry shows the registrant name, the foreign principal, the nature of the relationship, the compensation received in the disclosure period, and the specific activities undertaken. Personal contact details and source-account numbers are withheld under Constitution, Article 2(16)(b) and are accessible only to the Anti-Corruption Commission, the Financial Intelligence Unit, and law enforcement on a need-to-know basis.

### Numbered workflow with statutory deadlines

1. Pre-activity registration. A Person intending to engage in covered activity registers with the Audit Office within fourteen days of commencing the activity, under Ordinary Statute 7001, Section 10(a). Output: registration record. Deadline: within fourteen days of commencing the activity.
2. Continuous-disclosure obligation. The registrant updates the registration within ten business days of any material change in the foreign principal, the nature of the relationship, the compensation received, or the specific activities undertaken. Output: change-of-circumstances record. Deadline: ten business days from the change.
3. Quarterly activity report. The registrant files a quarterly activity report listing every meeting with government officials, every communication intended to influence public opinion, every payment received from the foreign principal, and every disbursement made in furtherance of the covered activity. Output: quarterly activity report. Deadline: by the fifteenth day of the month following each quarter.
4. Publication. The Audit Office publishes the registration, every change-of-circumstances record, and every quarterly activity report within five business days of receipt, under Constitution, Article 2(16)(e). Output: published record. Deadline: five business days from receipt.
5. Cross-reference and anomaly detection. The Anti-Corruption Commission runs an automated cross-reference against the beneficial ownership registry, the corporate registry, the lobby meeting registry, the conflict-of-interest disclosure records, and the procurement awards records, flagging any person or entity that appears to meet the Section 10(a) test without a matching registration. Output: anomaly flag. Deadline: rolling, with consolidated weekly output.
6. Exemption review. The Audit Office reviews each claimed exemption under Section 10(d) at registration and again annually. Where an exemption is claimed improperly, the Audit Office requires registration within ten business days. Output: exemption review record. Deadline: at registration and annually thereafter; ten business days for any required registration.
7. Non-registration investigation. Where the cross-reference identifies a probable non-registrant, the Anti-Corruption Commission opens an investigation and offers the suspected non-registrant an opportunity to respond in writing within fifteen business days. Output: non-registration investigation record. Deadline: fifteen business days for the response.
8. Referral for non-registration. Where the Anti-Corruption Commission finds a probable knowing failure to register, the Commission refers the matter for prosecution under Section 10(c) and Section 11(c). The fine under Section 10(c) may not exceed five times the compensation received from the foreign principal. Output: referral record. Deadline: ten business days from the finding.

### Decision points and criteria

Decision point one is the direction-or-expense determination. A Person acts at the direction of a foreign principal where the principal instructs, supervises, or controls the activity. A Person acts at the expense of a foreign principal where the principal provides compensation, reimbursement, resources, or anything of value in support of the activity. Either basis is sufficient. The Reasonable Person test from Constitution, Article 1(1) governs.

Decision point two is the influence-purpose determination. The activity must be for the purpose of influencing government policy or public opinion in the Republic. Influence of government policy covers legislation, executive regulations, procurement decisions, regulatory decisions, and adjudications. Influence of public opinion covers paid communications, organized campaigns, and subsidies to media or civil society organizations. Commercial activity that does not seek to influence government policy or public opinion is not covered, even where the actor is foreign.

Decision point three is the foreign-principal determination. A foreign principal is a foreign government, a foreign political party, or any entity controlled by either. Control follows the same test used for beneficial ownership in Ordinary Statute 7001, Section 2(a). Diplomatic personnel accredited under international law are exempt under Section 10(d) but the entities that engage them remain foreign principals for purposes of registrations filed by other Persons.

Decision point four is the exemption determination under Section 10(d). The four exemptions are narrow. Licensed news organizations are exempt only when reporting on foreign affairs in the ordinary course of journalism, not when paid to promote a particular position. Academic researchers are exempt only when conducting genuine research, not when paid to advocate. Diplomatic personnel are exempt only when acting within their accredited role. Trade representatives are exempt only when engaged in commercial activities, not when seeking to influence government policy. An exemption claimed outside these bounds is invalid and the activity requires registration.

Each determination is reviewable by the Administrative Court under Constitution, Article 7. The registrant may appeal within thirty business days.

### Escalation paths

Escalation is triggered by: a probable knowing failure to register; an exemption claim that is patently invalid on its face; a cross-reference anomaly indicating that a corporate counterparty of the government is owned or controlled by an undisclosed foreign principal; a payment pattern indicating that funds from a foreign principal are being routed through domestic intermediaries to influence government policy or public opinion without registration; or a meeting between a government official and an unregistered person who appears to meet the Section 10(a) test.

The escalation target for probable knowing failure to register is the Anti-Corruption Commission referral to the Attorney General under Ordinary Statute 7001, Section 11(c) and Section 10(c). The escalation target for cross-border payment patterns is the Financial Intelligence Unit under Constitution, Article 4(8)(e). The escalation target for meetings between government officials and unregistered probable foreign agents is the lobby meeting logging tool in this directory, with parallel referral to the Anti-Corruption Commission. The escalation target for administrative inaction by the Audit Office or the Anti-Corruption Commission is the Constitutional Court under Constitution, Article 4(5). Each escalation must occur within ten business days of the trigger. The person who reports the concern retains the protections of Ordinary Statute 7001, Section 9.

### Records to create and retain

- Registration records. Created by the registrant. Stored by the Audit Office in the official transparency portal. Retained permanently. Public, with restricted identity-verification fields withheld under Constitution, Article 2(16)(b).
- Change-of-circumstances records. Created by the registrant. Stored in the official transparency portal. Retained permanently. Public.
- Quarterly activity reports. Created by the registrant. Stored in the official transparency portal. Retained permanently. Public, with source-account numbers withheld under Constitution, Article 2(16)(b).
- Exemption review records. Created by the Audit Office. Stored in the Audit Office records system. Retained for fifteen years. Public.
- Anomaly flags. Created by the Anti-Corruption Commission. Stored in the secure repository. Retained for fifteen years. Confidential during investigation; public after closure of the related matter.
- Non-registration investigation records. Created by the Anti-Corruption Commission. Stored in the secure repository. Retained for twenty years. Sealed during the investigation; published after closure, except for portions protected by ongoing-prosecution secrecy.
- Referral records. Created by the Anti-Corruption Commission. Stored in the secure repository. Retained for twenty years. Sealed until prosecution is concluded, then public.

### Independence and anti-capture safeguards

The structural safeguards protecting this tool are six. First, the registry is public by default and machine-readable under Constitution, Article 2(16) and Ordinary Statute 7001, Section 7(d); any Citizen, journalist, or civil society organization may inspect foreign-agent registrations and report probable non-registration. Second, the publication deadline of five business days under Section 10 is mandatory and cannot be deferred by any political authority, including the executive branch, which might itself be the target of foreign-influence operations. Third, the Audit Office, the Anti-Corruption Commission, and the Financial Intelligence Unit are independent institutions under Constitution, Article 4(8), with leadership protected by non-renewable seven-year terms and removal only for cause. Fourth, the cross-reference is automated and weekly; no official may suspend it, and any suspension triggers an alert to the Constitutional Court under Constitution, Article 4(5). Fifth, the beneficial ownership verification tool traces corporate counterparties back to natural Persons, defeating attempts to obscure foreign principals through layered corporate structures. Sixth, any Citizen may petition the Constitutional Court under Article 4(5) where the Audit Office or the Anti-Corruption Commission fails to act on a credible non-registration indicator, with fee-shifting available under Article 2(16)(d) where the court finds the inaction unjustified.

## Incentive and loophole guardrails

- Risk: foreign principals may route influence operations through domestic intermediaries paid through commercial contracts, structuring the relationship to avoid the direction-or-expense test. Counter-mechanism: the direction-or-expense test is disjunctive, the cross-reference with the Financial Intelligence Unit under Constitution, Article 4(8)(e) traces cross-border payment patterns regardless of the commercial framing, and the beneficial ownership verification tool identifies the real Persons behind any domestic intermediary.
- Risk: registrants may understate compensation received from the foreign principal to minimize the fine exposure under Section 10(c), which is capped at five times compensation. Counter-mechanism: the quarterly activity report must reconcile with cross-border payment records held by the Financial Intelligence Unit, discrepancies are investigated as potential knowing falsehood, and a finding of understatement triggers a fine calculated against the verified compensation rather than the disclosed amount, with additional liability for the falsehood under Organic Statute 716.
- Risk: actors may claim the news-organization exemption to conduct paid influence operations disguised as journalism, particularly through online channels. Counter-mechanism: the exemption under Section 10(d) applies only when reporting on foreign affairs in the ordinary course of journalism, paid promotion of a particular position is not journalism for these purposes, and the exemption review at registration and annually tests the proportion of revenue derived from any single foreign source.
- Risk: actors may claim the trade-representative exemption for activity that goes beyond commercial engagement into policy influence, particularly in regulated sectors. Counter-mechanism: the trade-representative exemption covers only commercial activities; any communication seeking to influence legislation, executive regulations, procurement decisions, or regulatory decisions requires registration, and the lobby meeting registry under Section 5(c) captures such communications for cross-reference.
- Risk: foreign principals may exploit short-term engagements below the fourteen-day registration window, conducting one-off influence meetings before the registration deadline runs. Counter-mechanism: registration is required within fourteen days of commencing the activity, the activity itself is not gated on registration (the obligation is to register, not to wait), and the lobby meeting registry captures the meeting in real time so the subsequent non-registration is detected at the cross-reference stage.
- Risk: foreign principals may shift operations rapidly between intermediaries so that each individual engagement is short and superficially exempt, even though the cumulative pattern is sustained influence. Counter-mechanism: the cross-reference aggregates engagements across intermediaries over rolling twelve-month windows, a pattern of repeated short-term engagements by the same foreign principal through different intermediaries triggers a presumption of direction that the principal must rebut by clear and convincing evidence.

## Citations

- Constitution, Article 1(1) (Reasonable Person defined term)
- Constitution, Article 2(16) (transparency, default public access, machine-readable data, fee-shifting, proactive publication, narrow exemptions)
- Constitution, Article 4(5) (Constitutional Court jurisdiction)
- Constitution, Article 4(8)(a) (independent Audit Office)
- Constitution, Article 4(8)(e) (Financial Intelligence Unit)
- Constitution, Article 7 (due process and Administrative Court)
- Ordinary Statute 7001, Section 2(a) (beneficial ownership definition applied by analogy to foreign-principal control)
- Ordinary Statute 7001, Section 3 (electronic procurement system, shared platform)
- Ordinary Statute 7001, Section 3(d) (procurement awards publication)
- Ordinary Statute 7001, Section 5(a) (asset declarations, Audit Office role)
- Ordinary Statute 7001, Section 5(b) (beneficial ownership registry)
- Ordinary Statute 7001, Section 5(c) (lobby meeting registry)
- Ordinary Statute 7001, Section 7(d) (machine-readable data)
- Ordinary Statute 7001, Section 8 (freedom of information)
- Ordinary Statute 7001, Section 9 (whistleblower protection)
- Ordinary Statute 7001, Section 10 (Foreign Agent Registration, including subsections (a) through (d))
- Ordinary Statute 7001, Section 11 (Anti-Corruption Commission, referral to Attorney General)
- Organic Statute 711 (Business Entities and Registration Act)
- Organic Statute 716 (Public Integrity and Anti-Corruption Act)
- Ordinary Statute 2001, Section 6 (reciprocal-jurisdiction framework for cross-border verification)

## Completeness checklist

- [x] Title, category, governing provisions, and jurisdiction block present
- [x] Purpose and scope paragraph completed
- [x] Role and responsibilities listed with statutory references
- [x] Prerequisites and access requirements specified with data source controls
- [x] Numbered workflow presents every step with statutory deadlines cited where applicable
- [x] Decision points identified with criteria, evidence requirements, and review persons named
- [x] Escalation paths named with triggers, targets, timeframes, and protections
- [x] Records to create and retain listed with storage, retention, and access controls distinguishing public and confidential records
- [x] Independence and anti-capture safeguards described with structural mechanisms
- [x] Incentive and loophole guardrails section addresses at least three risks with counter-mechanisms
- [x] Citations section lists every referenced provision by exact number
- [x] No acronyms, no country references, no Latin terms, no em dashes, no en dashes
- [x] Normal prose used throughout; no operative legal language outside quotation marks
- [x] Numbers written out as words in narrative text
- [x] Country-specific blanks marked [TO BE DETERMINED BY ADOPTING COUNTRY]
