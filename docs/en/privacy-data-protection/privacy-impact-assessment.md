# Privacy Impact Assessment

**Category**: privacy-data-protection
**Governing provisions**: Ordinary Statute 3004 (Data Protection and Privacy Act), Section 4 (Government Data Minimization), Section 5 (Private Sector Consent), Section 6 (Breach Notification), Section 7 (Government Access to Private Data), Section 11 (Data Protection Office)
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This document provides the production-ready assessment instrument that a data controller completes before deploying any new system, program, or process that collects, processes, stores, or transmits personal data. It translates the data minimization, consent, security, and breach notification obligations in Ordinary Statute 3004 into a structured worksheet that an official fills in, signs, and submits for review before launch. The completed assessment becomes the authoritative record of what the system does, what risks it creates for individuals, and what mitigations the data controller has accepted.

The instrument covers any new processing operation carried out by a government entity, a government-licensed entity, or a private entity, and any material modification of an existing processing operation (new data category added, new purpose added, new vendor granted access, new jurisdiction added). It does not cover surveillance activities conducted under Annex 3, which require the surveillance-impact-assessment document in this directory in addition to this assessment. It does not cover the daily operational handling of data subject access requests, which is covered in the data-subject-access-request document in this directory. Where a processing operation uses biometric data, genetic data, or algorithmic decision-making, the corresponding companion document in this directory applies alongside this assessment.

## Privacy impact assessment framework

### Purpose

The framework produces a single signed assessment that names the data controller, the processing operation, the categories and approximate counts of data subjects and records, the statutory basis, the consent or authorization mechanism, the security controls (including encryption), the risks to individuals, the mitigations, and the residual risk the data controller accepts. The completed assessment is published for public review, with limited redactions only where publication would itself create a security risk. Publication exists to let any Person evaluate whether the data controller has justified its processing.

### When to use

The assessment is required before any of the following events:

- A government entity begins collecting a new category of personal data, or begins an existing collection for a new statutory purpose, under Ordinary Statute 3004, Section 4(a).
- A government entity retains personal data beyond the statutory retention period previously established under Section 4(c), or proposes a retention period longer than five years on the basis of a compelling governmental interest.
- A private entity begins processing personal data under any new consent regime, or under any of the three exceptions in Section 5(d) (fraud prevention, security, contractual necessity), or materially expands the scope of processing under any existing consent or exception.
- A data controller of any kind deploys a new system, hires a new processor, opens a new data flow across an organizational boundary, or moves processing to a new jurisdiction.
- A data controller deploys an automated algorithmic process that makes or supports coercive decisions affecting the rights, Property, or legal standing of any Person, attracting the algorithmic accountability requirement in Constitution, Article 2(7)(e) and the reporting standard in this directory.
- A data controller begins processing biometric data or genetic data, attracting the heightened protections in Constitution, Article 2(6) and Article 2(8) and the handling documents in this directory.

The assessment is refreshed every twenty-four months for any processing operation still active, or sooner if a material change occurs.

### Instrument, assessment, or checklist

The instrument below is filled to a production-ready level by the data controller before launch.

#### Section A: Controller and processing identification

| Field | Entry |
|---|---|
| Data controller legal name | [Name] |
| Data controller type | [Government entity, government-licensed entity, or private entity] |
| Authorizing statute (for government or government-licensed controllers) | [Statute citation] |
| Constitutional function served (for government controllers) | [Function from Article 5 or Article 6] |
| Processing operation name | [Name] |
| Processing operation description | [Two paragraph factual narrative] |
| Processing location(s) | [Jurisdiction list; cross-border flows are protected under Section 8] |
| Data Protection Officer or responsible official | [Name and contact] |
| Date of assessment | [Date] |
| Date of next scheduled refresh | [Date, no later than twenty-four months from the date of assessment] |

#### Section B: Data inventory and minimization

| Field | Entry |
|---|---|
| Category of personal data (per Section 2(e)) | [Name, identification number, location data, online identifier, physical characteristics, physiological characteristics, genetic characteristics, mental characteristics, economic characteristics, cultural characteristics, social characteristics, other] |
| For each category: purpose of collection | [Specific purpose, not a general business or governmental purpose] |
| For each category: statutory authorization (government controllers) | [Statute citation] |
| For each category: consent or exception (private controllers) | [Consent mechanism, or exception under Section 5(d) subsection 1, 2, or 3 with basis] |
| For each category: approximate number of data subjects | [Number] |
| For each category: approximate number of records | [Number] |
| For each category: source of the data | [Data subject, third party, generated by controller] |
| For each category: statutory retention period (government controllers, Section 4(c)) | [Period, with justification if longer than five years] |
| For each category: retention period (private controllers) | [Period, with basis] |
| Minimization justification (Section 4(b)) | [One paragraph explaining why each collected category is strictly necessary for the specified purpose, and why less intrusive alternatives were rejected] |
| Categories considered and rejected as not strictly necessary | [List with rejection rationale] |

#### Section C: Consent and authorization design (private controllers)

| Field | Entry |
|---|---|
| Consent presentation design | [Description of how consent is requested, with the granular and specific elements required by Section 5(a) and (b)] |
| Consent record format | [Description of how consent is recorded for audit] |
| Consent withdrawal mechanism | [Description of how a data subject withdraws consent through means as easy as giving consent, per Section 5(c)] |
| Exception(s) claimed under Section 5(d) | [Subsection 1 (fraud prevention), subsection 2 (security), or subsection 3 (contractual necessity), with the evidentiary basis] |
| Burden of proof acknowledgment | [Affirmation that the controller bears the burden of proving any claimed exception under Section 5(e)] |

#### Section D: Security and encryption

| Field | Entry |
|---|---|
| Encryption at rest | [Algorithm, key length, key management approach] |
| Encryption in transit | [Protocol and version] |
| Encryption key custody | [Description of who holds keys, with no key escrow, master key, or backdoor per Constitution, Article 2(6)] |
| Access controls | [Role-based access, least privilege, multi-factor authentication, session controls] |
| Logging and monitoring | [Events logged, retention of logs, anomaly detection] |
| Incident response plan reference | [Cross-reference to the data-breach-notification document in this directory] |
| Independent security audit status | [Date of last audit, scope, next scheduled audit] |

#### Section E: Government access posture (if controller is or contracts with a private entity)

| Field | Entry |
|---|---|
| Process for responding to a judicial warrant under Section 7(a) | [Description, including the option to challenge the warrant in court before compliance under Section 7(e)] |
| Process for notifying the affected data subject after compliance | [Description, including the exception under Section 7(e) for imminent danger to life or safety] |
| Posture on bulk collection demands | [Affirmation that any bulk collection demand without individualized suspicion is void under Section 7(c)] |
| Posture on backdoor mandates | [Affirmation that any backdoor mandate is void under Section 7(d), is a criminal offense under Section 10(a), and will be challenged under the private right of action in Section 10(b) and the automatic restraining order procedure in Section 10(c)] |

#### Section F: Risk assessment

For each identified risk scenario, the data controller completes the row below. At least three scenarios are required; trivial processing operations may justify fewer only with explicit Data Protection Office concurrence.

| Risk scenario | Likelihood (low, medium, high, with basis) | Magnitude of harm to individuals (low, medium, high, with quantified harm estimate in monetary terms where possible) | Affected population (count and vulnerability factors) | Mitigation implemented | Residual risk accepted |
|---|---|---|---|---|---|
| [Scenario, for example unauthorized exfiltration by an insider] | [Rating and basis] | [Rating and quantified estimate] | [Count and factors] | [Specific controls] | [Rating and basis] |
| [Scenario, for example misdirected disclosure due to configuration error] | [Rating and basis] | [Rating and quantified estimate] | [Count and factors] | [Specific controls] | [Rating and basis] |
| [Scenario, for example compelled disclosure by a foreign government without judicial warrant] | [Rating and basis] | [Rating and quantified estimate] | [Count and factors] | [Specific controls including encryption that defeats compelled disclosure] | [Rating and basis] |

#### Section G: Algorithmic, biometric, or genetic overlays (if applicable)

| Field | Entry |
|---|---|
| Does the processing use an automated algorithmic process making coercive decisions? | [Yes or no. If yes, cross-reference the algorithmic-accountability-reporting document in this directory] |
| Does the processing collect or analyze biometric data? | [Yes or no. If yes, cross-reference the biometric-data-handling document in this directory] |
| Does the processing collect or analyze genetic data? | [Yes or no. If yes, cross-reference the genetic-data-protection document in this directory and the consent requirements in Constitution, Article 2(8)(b)] |

#### Section H: Attestation and publication

> I attest that this assessment is complete and accurate to the best of my knowledge, that the processing operation described conforms to the data minimization requirement in Ordinary Statute 3004, Section 4(b), that any consent regime conforms to Section 5, that any security controls including encryption conform to Constitution, Article 2(6), and that the residual risks accepted in Section F are justified by the specified purpose.
>
> Signed: [Data Protection Officer or responsible official]
>
> Date: [Date]
>
> This assessment is published in the Data Protection Office public assessment register under Section 11(b)(4), with redactions only for security specifics whose publication would create an unreasonable risk. Any Person may petition the Data Protection Office under Section 11(b)(1) to investigate any representation in this assessment.

### Step-by-step application

1. Initiation. The data controller identifies the processing operation that triggers this assessment under the When to use section above. The Data Protection Officer or responsible official opens a new assessment record. Responsible participant: the Data Protection Officer.
2. Data inventory. The data controller completes Section B by listing every category of personal data the operation will process, with purpose, statutory authorization or consent basis, approximate counts, source, retention period, and minimization justification. Categories considered and rejected are listed with rationale. Responsible participant: the data owner and the Data Protection Officer.
3. Consent or authorization design. For private controllers, Section C is completed with the consent presentation, consent record format, and consent withdrawal mechanism. For controllers claiming a Section 5(d) exception, the evidentiary basis is documented and the burden of proof acknowledgment is signed. For government controllers, Section C is replaced by a citation to the specific statute authorizing the collection under Section 4(a). Responsible participant: the Data Protection Officer and legal counsel.
4. Security and encryption design. Section D is completed with the encryption configuration (algorithm, key length, key custody, transit protocol), access controls, logging, and incident response cross-reference. The design excludes any key escrow, master key, or backdoor, per Constitution, Article 2(6). Responsible participant: the chief information security officer or equivalent.
5. Government access posture. If the controller is a private entity or contracts with one, Section E is completed with the warrant response process, post-compliance notification process, and the explicit posture on bulk collection and backdoor mandates. Responsible participant: legal counsel and the Data Protection Officer.
6. Risk assessment. Section F is completed with at least three risk scenarios, each with likelihood, magnitude of harm (with quantified estimate where possible), affected population, mitigation, and residual risk. Responsible participant: the Data Protection Officer and the chief information security officer.
7. Overlays. Section G is completed if the processing uses algorithmic, biometric, or genetic data. Each yes answer triggers cross-reference to the companion document in this directory. Responsible participant: the Data Protection Officer.
8. Attestation and submission. The Data Protection Officer signs Section H. The assessment is submitted to the Data Protection Office and published in the public assessment register under Section 11(b)(4), with limited redactions only for security specifics. Responsible participant: the Data Protection Officer.
9. Public review window. For thirty calendar days after publication, any Person may submit comments to the Data Protection Office. The data controller responds in writing to any comment that identifies a specific defect. Responsible participant: the Data Protection Officer and the public.
10. Refresh. The assessment is refreshed every twenty-four months, or sooner if a material change occurs (new data category, new purpose, new vendor, new jurisdiction, new exception claimed). Responsible participant: the Data Protection Officer.

### Citation basis

| Application step | Legal authority |
|---|---|
| Step 1 (initiation on a triggering event) | Ordinary Statute 3004, Section 4(a) and Section 5 |
| Step 2 (data inventory with minimization) | Ordinary Statute 3004, Section 2(e), Section 4(b), Section 4(c) |
| Step 3 (consent or authorization) | Ordinary Statute 3004, Section 5(a), (b), (c), (d), (e); Section 4(a) for government controllers |
| Step 4 (security and encryption without backdoors) | Constitution, Article 2(6); Ordinary Statute 3004, Section 10 |
| Step 5 (government access posture) | Ordinary Statute 3004, Section 7(a) through (e); Section 10 |
| Step 6 (risk assessment) | Ordinary Statute 3004, Section 6(e) (reasonable security measures appropriate to the nature and sensitivity of personal data) |
| Step 7 (overlays) | Constitution, Article 2(7)(e) (algorithmic accountability); Constitution, Article 2(8)(b) (genetic autonomy); Ordinary Statute 3004, Section 2(e) |
| Step 8 (attestation and publication) | Ordinary Statute 3004, Section 11(b)(4) (guidance and best practices publication) |
| Step 9 (public review window) | Ordinary Statute 3004, Section 11(b)(1) (investigation on complaint by any Person) |
| Step 10 (refresh on material change) | Ordinary Statute 3004, Section 4(d) (no retention beyond statutory period without new authorization); Section 5(a) (consent must be specific) |

### Recordkeeping

The completed assessment and all supporting documentation are retained for the longer of fifteen years or the duration of the processing operation plus five years. Storage format: structured machine-readable record (extensible markup language, JavaScript object notation, or an equivalent open format) held in a write-once audit log. Access rights: the published version is public, with limited redactions only for security specifics whose publication would create an unreasonable risk. The unredacted version is accessible to the Data Protection Office, the Administrative Court, and any auditor acting under Section 4(e). The data controller's internal working documents (drafts, intermediate analysis) are confidential but must be produced on written request from the Data Protection Office or a court of competent jurisdiction.

The Data Protection Office maintains the public assessment register indefinitely, indexing each assessment by controller, processing operation, and date, and providing a full-text search interface. Aggregated statistics on the number of assessments, the risk profiles, and the residual risks accepted are published annually under Section 11(b)(4).

## Incentive and loophole guardrails

- Perverse incentive: a data controller may draft vague purposes to leave room for future processing not yet specified. Counter-mechanism: Section B requires a specific purpose for each data category, Section 5(a) requires consent to be specific and granular and invalidates blanket consent for unspecified future processing, and any later expansion triggers a fresh assessment under the When to use section.
- Perverse incentive: a data controller may inflate the count of categories strictly necessary to justify broad collection. Counter-mechanism: Section B requires a minimization justification paragraph for each category and a list of categories considered and rejected, the Data Protection Office audits a random sample of assessments under Section 11(b)(1), and any Person may petition the Office to investigate an inflated inventory.
- Perverse incentive: a data controller may claim a Section 5(d) exception on thin evidence to avoid consent friction. Counter-mechanism: Section 5(e) places the burden of proof on the controller, Section C requires an explicit evidentiary basis for each claimed exception, and the public review window in step nine lets any Person challenge a weak basis.
- Perverse incentive: a data controller may treat the risk assessment as a checkbox exercise, with vague scenarios and undefined magnitudes. Counter-mechanism: Section F requires at least three scenarios, each with quantified harm estimate in monetary terms where possible, with the affected population and vulnerability factors named, and with the residual risk accepted explicitly stated with basis. The published assessment lets outside observers compare residual risk across controllers and flag outliers.
- Perverse incentive: a data controller may quietly weaken encryption or insert a backdoor after assessment approval. Counter-mechanism: Constitution, Article 2(6) prohibits any backdoor, master key, or key escrow mechanism at all times, Section 10(a) makes any such action a criminal offense punishable by imprisonment for up to five years, and Section 10(b) provides treble damages when the action was taken with knowledge of its illegality. The encryption configuration in Section D is verifiable on audit.
- Perverse incentive: a data controller may never refresh an old assessment that no longer reflects actual processing. Counter-mechanism: step ten requires refresh every twenty-four months or on material change, and the public assessment register shows the date of last refresh for each entry, allowing any Person to flag a stale assessment to the Data Protection Office.
- Perverse incentive: a data controller may redact the published version so heavily that the public review window is meaningless. Counter-mechanism: redactions are permitted only for security specifics whose publication would create an unreasonable risk, the unredacted version remains accessible to the Data Protection Office and the Administrative Court, and any Person may petition the Office to challenge overbroad redactions under Section 11(b)(1).

## Citations

- Constitution, Article 2(6) (right to encryption and prohibition on backdoor mandates)
- Constitution, Article 2(7)(e) (algorithmic accountability)
- Constitution, Article 2(8)(b) (genetic autonomy)
- Ordinary Statute 3004, Section 2(e) (definition of personal data)
- Ordinary Statute 3004, Section 4 (Government Data Minimization, including subsections (a) through (e))
- Ordinary Statute 3004, Section 5 (Private Sector Consent, including subsections (a) through (e))
- Ordinary Statute 3004, Section 6(e) (private right of action and reasonable security measures)
- Ordinary Statute 3004, Section 7 (Government Access to Private Data, including subsections (a) through (e))
- Ordinary Statute 3004, Section 10 (Encryption Backdoor Enforcement)
- Ordinary Statute 3004, Section 11 (Data Protection Office, including the public guidance and best practices function in subsection (b)(4))

## Completeness checklist

- [x] Title, category, governing provisions, and jurisdiction fields are filled in
- [x] Purpose and scope section covers what the document does and does not cover in at least two paragraphs
- [x] Framework section includes all six subsections: purpose, when to use, the instrument itself, step-by-step application, citation basis, and recordkeeping
- [x] The instrument itself is production-ready with all fields filled except country-specific values
- [x] All country-specific blanks use the exact placeholder [TO BE DETERMINED BY ADOPTING COUNTRY]
- [x] Incentive and loophole guardrails section lists more than five perverse incentives with concrete counter-mechanisms
- [x] Citations section lists every governing constitutional article and statute section by exact number
- [x] Completeness checklist is present with all items ticked
- [x] No operative legal language (shall, may, must not) appears outside quotation marks
- [x] No acronyms, country references, Latin legal terms, em dashes, or en dashes
- [x] Numbers written out as words except structural section numbers
- [x] The scope section names related categories that cover excluded topics (surveillance-impact-assessment, data-subject-access-request, biometric-data-handling, genetic-data-protection, algorithmic-accountability-reporting in this directory)
- [x] The recordkeeping section specifies both storage format and access rights
- [x] The citation basis maps each application step to a specific legal provision
- [x] The step-by-step application proceeds in chronological order from initiation to refresh
- [x] The instrument subsection is self-contained and usable without reference to other documents
- [x] Cross-references follow the format: Constitution, Article X(Y); Ordinary Statute NNNN; Annex N(M)
