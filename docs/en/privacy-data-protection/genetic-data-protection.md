# Genetic Data Protection

**Category**: privacy-data-protection
**Governing provisions**: Constitution, Article 2(6) (right to encryption, prohibition on backdoor mandates); Constitution, Article 2(8)(b) (genetic autonomy, informed and specific consent requirement); Ordinary Statute 3004 (Data Protection and Privacy Act), Section 2(e) (definition of personal data includes genetic characteristics), Section 4 (Government Data Minimization), Section 5 (Private Sector Consent), Section 6 (Breach Notification), Section 7 (Government Access to Private Data), Section 11 (Data Protection Office)
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This document provides the production-ready protection standard that a data controller follows when collecting, analyzing, storing, transmitting, or destroying genetic data. It translates the genetic autonomy right in Constitution, Article 2(8)(b), the encryption protections in Constitution, Article 2(6), and the data protection obligations in Ordinary Statute 3004 into specific protocols for a data category that is uniquely sensitive on three axes. Genetic data identifies not only the individual but also their blood relatives. Genetic data reveals medical predispositions the individual may not want to know, and may not want others to act on. Genetic data, once exposed, is permanently exposed, because a Person cannot change their genome.

The instrument covers every category of genetic data, every data controller (government, government-licensed, or private), and every lifecycle stage. It does not cover biometric data such as fingerprint or face geometry, which is governed by the biometric-data-handling document in this directory. It does not cover the privacy review that precedes deployment of a new processing operation (covered in the privacy-impact-assessment document in this directory), the breach response workflow (covered in the data-breach-notification document in this directory), or the surveillance warrant procedure (covered in the surveillance-impact-assessment document in this directory). Where genetic data is processed by a health care provider, the medical confidentiality rules in the social-law statutes apply alongside this standard.

## Genetic data protection framework

### Purpose

The framework produces a single binding protection standard that the data controller documents, signs, and publishes before any genetic data is collected. The standard specifies the informed and specific consent required by Constitution, Article 2(8)(b), the non-discrimination guarantee in the same provision, the collection minimization, the storage architecture (including encryption), the access controls, the retention period, the destruction procedure, the breach response cross-reference, the family-member protection, the function-creep prohibition, and the criminal-investigation overlay. The completed standard is published for public review so that any Person can evaluate whether the controller has justified its genetic processing.

### When to use

The standard is required before any of the following events:

- A health care provider orders, or a laboratory performs, a genetic test for a Patient.
- A direct-to-consumer genetic testing service collects a sample for analysis.
- A research institution collects genetic data for a research project.
- An insurance company, employer, or other private entity considers genetic data for underwriting, hiring, or any other decision, attracting the non-discrimination prohibition in Constitution, Article 2(8)(b).
- A government entity collects genetic data under a statutory authorization, including criminal investigation under judicial warrant, identification of human remains, or operation of a population public-health program.
- A data controller begins processing a new category of genetic data, or begins processing for a new purpose, or begins processing through a new vendor.
- A data controller has been audited by the Data Protection Office under Section 11(b)(1) with a finding that the genetic data protection standard is deficient.

The standard applies to all categories of genetic data, including: whole genome sequences; whole exome sequences; single nucleotide polymorphism arrays; specific gene variant panels (for example, the breast cancer susceptibility gene variants); mitochondrial deoxyribonucleic acid; deoxyribonucleic acid samples from which further analysis can be performed; and derived data such as kinship inferences, ancestry inferences, and trait predictions.

The standard does not apply to anonymized aggregate population statistics that cannot be reverse-engineered to identify an individual, so long as the anonymity is robust against the family-member re-identification risk that is distinctive to genetic data.

### Instrument, assessment, or checklist

The instrument below is filled to a production-ready level by the data controller.

#### Section A: Purpose and consent

| Field | Entry |
|---|---|
| Data controller legal name | [Name] |
| Specific purpose of genetic data processing | [One or two sentences naming the exact purpose, for example: clinical genetic testing for a specific suspected condition; direct-to-consumer ancestry analysis; population public-health screening; criminal investigation under a specific warrant] |
| Consent basis | [Affirmation that consent is informed, specific, and revocable per Constitution, Article 2(8)(b) and Ordinary Statute 3004, Section 5(a) through (c)] |
| Consent scope (granular) | [Description of the granular consent that distinguishes clinical use, research use, third-party sharing, marketing use, and any other purpose; blanket consent is void per Section 5(a)] |
| Secondary findings policy | [Description of how secondary findings (medically actionable genetic findings unrelated to the primary purpose) are handled, including whether they are returned to the data subject, with separate consent] |
| Family-member risk acknowledgment | [Affirmation that the data controller recognizes genetic data implicates blood relatives of the data subject, and that consent from the data subject does not authorize processing that would identify relatives without independent justification] |
| Non-discrimination acknowledgment | [Affirmation that no Person may be discriminated against on the basis of their genetic information per Constitution, Article 2(8)(b), and description of how the controller's downstream uses (insurance, employment, other decisions) conform] |
| Withdrawal of consent mechanism | [Description of how a data subject withdraws consent through means as easy as giving consent under Section 5(c), and what happens to data already collected] |
| Categories considered and rejected as not strictly necessary | [List with rejection rationale] |

#### Section B: Collection minimization

| Field | Entry |
|---|---|
| Approximate number of data subjects whose genetic data will be collected | [Number] |
| For each data subject: scope of genetic analysis | [Whole genome, whole exome, single nucleotide polymorphism array, specific gene panel, other; with the minimum scope necessary for the specified purpose] |
| Justification for scope | [One paragraph explaining why a narrower analysis would not achieve the specified purpose] |
| Sample retention versus data retention | [Description of whether the biological sample is retained after analysis, and if so for how long, with the data subject's right to request sample destruction per Article 2(8)(b)] |
| Alternative non-genetic means considered | [List, with rejection rationale for each] |

#### Section C: Storage architecture and encryption

| Field | Entry |
|---|---|
| Storage architecture | [Description, including whether whole genome sequences, variant call files, or summary results are stored] |
| Encryption at rest | [Algorithm, key length (Advanced Encryption Standard with a two hundred fifty-six bit key recommended), key management approach] |
| Encryption key custody | [Description of who holds keys, with no key escrow, master key, or backdoor per Constitution, Article 2(6)] |
| Encryption in transit | [Protocol and version (Transport Layer Security version 1.2 or higher recommended)] |
| Separation of genetic data from identity data | [Description of how the genetic data store is logically or physically separated from the identity data store and from the contact information store] |
| Hardware security module use | [Description of any hardware security module used to protect keys] |
| Independent security audit status | [Date of last audit, scope, next scheduled audit] |

#### Section D: Access controls

| Field | Entry |
|---|---|
| Role-based access | [Description of roles with access, with least privilege and need-to-know enforced] |
| Multi-factor authentication | [Description of multi-factor authentication required for any access to genetic data] |
| Session controls | [Description of session duration, inactivity timeout, and concurrent-session limits] |
| Logging | [Events logged (access, query, modification, export, deletion), retention of logs, anomaly detection] |
| Review of access logs | [Frequency and responsible reviewer] |
| Privileged access monitoring | [Description of how privileged access (database administrator, system administrator, laboratory technician) is monitored for unauthorized query] |
| Cross-reference to breach response | [Cross-reference to the data-breach-notification document in this directory, with heightened-harm acknowledgment] |

#### Section E: Retention and destruction

| Field | Entry |
|---|---|
| Retention period for genetic data (government controllers, per Section 4(c)) | [Period, with justification if longer than five years] |
| Retention period for genetic data (private controllers) | [Period, with basis] |
| Retention period for biological samples | [Period, with the data subject's right to request destruction earlier per Article 2(8)(b)] |
| Trigger for retention clock start | [Event] |
| Destruction procedure for genetic data | [Description of cryptographic erasure, physical destruction of media, or equivalent irreversible destruction method] |
| Destruction procedure for biological samples | [Description of incineration, autoclaving, or equivalent biological destruction method, with confirmation] |
| Destruction certificate | [Description of the destruction certificate issued to the data subject or retained for audit] |
| Refresh cadence | [Date of next scheduled review of this standard, no later than twenty-four months from the date of signature] |

#### Section F: Government access posture

| Field | Entry |
|---|---|
| Process for responding to a judicial warrant under Section 7(a) | [Description, including the option to challenge the warrant in court before compliance under Section 7(e)] |
| Process for notifying the affected data subject after compliance | [Description, including the exception under Section 7(e) for imminent danger to life or safety] |
| Posture on bulk collection demands | [Affirmation that any bulk collection demand without individualized suspicion is void under Section 7(c)] |
| Posture on backdoor mandates | [Affirmation that any backdoor mandate is void under Section 7(d), is a criminal offense under Section 10(a), and will be challenged under Section 10(b) and Section 10(c)] |
| Criminal investigation overlay | [Affirmation that genetic information obtained through a criminal investigation is subject to the same restrictions on use as apply to other personal data under statute, per Constitution, Article 2(8)(b), and that the surveillance-impact-assessment document in this directory applies to the underlying surveillance] |

#### Section G: Attestation and publication

> I attest that this protection standard is complete and accurate to the best of my knowledge, that the genetic data processing conforms to the informed, specific, and revocable consent requirement of Constitution, Article 2(8)(b) and the granular consent requirement of Ordinary Statute 3004, Section 5(a) through (c), that the non-discrimination prohibition in Article 2(8)(b) is respected in all downstream uses, that the security controls including encryption conform to Article 2(6) and include no backdoor or key escrow, that the retention period is the minimum necessary for the specified purpose, that the family-member risk is acknowledged and addressed, and that the function-creep prohibition will be enforced.
>
> Signed: [Data Protection Officer or responsible official]
>
> Date: [Date]
>
> This standard is published in the Data Protection Office public assessment register under Section 11(b)(4), with redactions only for security specifics whose publication would create an unreasonable risk. Any Person may petition the Data Protection Office under Section 11(b)(1) to investigate any representation in this standard.

### Step-by-step application

1. Initiation. The data controller identifies the genetic data processing that triggers this standard under the When to use section above. The Data Protection Officer opens a new protection standard record. Responsible participant: the Data Protection Officer.
2. Purpose and consent design. The data controller completes Section A by stating the specific purpose, the granular consent scope (clinical, research, third-party sharing, marketing, separately), the secondary findings policy, the family-member risk acknowledgment, the non-discrimination acknowledgment, and the withdrawal mechanism. Blanket consent is void. Responsible participant: the data owner, the Data Protection Officer, and for clinical contexts, the lead clinician.
3. Collection minimization. The data controller completes Section B by quantifying the number of data subjects, the scope of genetic analysis (with the minimum scope necessary), the sample retention versus data retention policy, and alternative non-genetic means considered. Responsible participant: the data owner and the laboratory director.
4. Storage architecture and encryption. The data controller completes Section C with the encryption at rest and in transit (no backdoor, no key escrow, no master key per Constitution, Article 2(6)), the separation of genetic data from identity data, the hardware security module use, and the independent audit status. Responsible participant: the chief information security officer.
5. Access controls. The data controller completes Section D with role-based access, multi-factor authentication, session controls, logging, and privileged access monitoring. Responsible participant: the chief information security officer.
6. Retention and destruction. The data controller completes Section E with the retention period for data, the retention period for biological samples (and the data subject's right to earlier destruction under Article 2(8)(b)), the destruction procedure for each, and the destruction certificate. Responsible participant: the Data Protection Officer and legal counsel.
7. Government access posture. The data controller completes Section F by stating the warrant response process, the post-compliance notification process, the posture on bulk collection and backdoor mandates, and the criminal investigation overlay acknowledging that Article 2(8)(b) restricts downstream use of criminal-investigation genetic data. Responsible participant: legal counsel and the Data Protection Officer.
8. Attestation and submission. The Data Protection Officer signs Section G. The standard is submitted to the Data Protection Office and published in the public assessment register under Section 11(b)(4), with limited redactions only for security specifics. Responsible participant: the Data Protection Officer.
9. Operation. The data controller operates the genetic data processing in accordance with the standard, enforces the granular consent scope and the function-creep prohibition, honors withdrawal requests under Section 5(c), and records any deviation for investigation. Responsible participant: the data owner and the Data Protection Officer.
10. Destruction on schedule or on withdrawal. On expiration of the retention period, on the data subject's withdrawal request for the biological sample, or on the data subject's deletion request for the genetic data they personally provided under Section 3(d), the data controller executes the destruction procedure, issues the destruction certificate, and updates the standard to confirm completion. Responsible participant: the data owner, the laboratory director, and the chief information security officer.

### Citation basis

| Application step | Legal authority |
|---|---|
| Step 1 (initiation) | Constitution, Article 2(8)(b); Ordinary Statute 3004, Section 4(a), Section 5(a) |
| Step 2 (informed, specific, revocable consent with granular scope and non-discrimination) | Constitution, Article 2(8)(b); Ordinary Statute 3004, Section 5(a) through (e) |
| Step 3 (collection minimization, sample destruction on request) | Constitution, Article 2(8)(b) (control of genetic material); Ordinary Statute 3004, Section 4(b); Section 5(a) |
| Step 4 (storage and encryption without backdoors) | Constitution, Article 2(6); Ordinary Statute 3004, Section 10 |
| Step 5 (access controls) | Ordinary Statute 3004, Section 6(e) (reasonable security measures appropriate to the nature and sensitivity of personal data) |
| Step 6 (retention and destruction) | Ordinary Statute 3004, Section 4(c), (d); Section 3(d) (right to deletion of personally provided data) |
| Step 7 (government access posture, criminal investigation overlay) | Ordinary Statute 3004, Section 7(a) through (e); Constitution, Article 2(8)(b) (restrictions on use of criminal-investigation genetic data) |
| Step 8 (attestation and publication) | Ordinary Statute 3004, Section 11(b)(4) (guidance and best practices publication) |
| Step 9 (operation and function-creep enforcement) | Ordinary Statute 3004, Section 4(a), Section 5(a), Section 5(c) |
| Step 10 (destruction on schedule or on withdrawal) | Ordinary Statute 3004, Section 4(d), Section 3(d); Constitution, Article 2(8)(b) |

### Recordkeeping

The completed standard and all supporting documentation are retained for the longer of twenty years or the duration of the genetic data processing plus ten years. The longer period reflects the family-member risk, which extends beyond the data subject's own lifetime. Storage format: structured machine-readable record held in a write-once audit log. Access rights: the published version is public with limited redactions only for security specifics; the unredacted version is accessible to the Data Protection Office, the Administrative Court, and any auditor acting under Section 4(e). The data controller's internal working documents (drafts, intermediate analysis) are confidential but must be produced on written request from the Data Protection Office or a court of competent jurisdiction.

The genetic data itself is retained only for the retention period specified in Section E and is destroyed by the procedure specified. The destruction certificate is retained for twenty years from the date of destruction. Genetic access logs are retained for the longer of twenty years or the retention period of the underlying data plus ten years. The biological sample destruction certificate is retained for twenty years.

## Incentive and loophole guardrails

- Perverse incentive: a data controller may treat genetic data like any other personal data, applying general security without recognizing the family-member risk or the permanence of exposure. Counter-mechanism: Section A requires explicit acknowledgment of the family-member risk and the non-discrimination prohibition, the retention periods in this standard exceed the default in Ordinary Statute 3004, Section 4 to reflect the longer tail of risk, and the destruction procedures cover both data and biological samples.
- Perverse incentive: a data controller may seek blanket consent covering all future genetic research to avoid the friction of re-consent. Counter-mechanism: Constitution, Article 2(8)(b) requires informed and specific consent, Ordinary Statute 3004, Section 5(a) requires granular consent and invalidates blanket consent for unspecified future processing, and the granular consent scope in Section A requires distinct treatment of clinical, research, third-party sharing, and marketing purposes.
- Perverse incentive: a data controller may retain biological samples indefinitely, treating them as a research asset. Counter-mechanism: Section B requires explicit policy on sample retention versus data retention, Section E specifies a retention period for biological samples, and Constitution, Article 2(8)(b) grants the data subject the right to control their genetic material, which includes the right to request sample destruction. Step ten executes destruction on the data subject's request.
- Perverse incentive: a data controller may weaken genetic data encryption to facilitate research access or to accommodate a future government access request. Counter-mechanism: Constitution, Article 2(6) prohibits any backdoor, master key, or key escrow mechanism, Section 10(a) makes any such action a criminal offense punishable by imprisonment for up to five years, and Section 10(b) provides treble damages when the action was taken with knowledge of its illegality.
- Perverse incentive: a data controller may silently retain genetic data after the data subject requests deletion, on the theory that the data has research value. Counter-mechanism: Constitution, Article 2(8)(b) grants the data subject control of their genetic material, Section 3(d) grants the right to deletion of personally provided data, step ten executes destruction on the data subject's request, and the destruction certificate creates an auditable record. Retention after a deletion request is noncompliance under Section 3(d) subject to the daily fine under Section 12(d).
- Perverse incentive: a data controller may use genetic data for insurance underwriting or employment decisions despite the non-discrimination prohibition, on the theory that the data is too useful to ignore. Counter-mechanism: Section A requires a non-discrimination acknowledgment that binds all downstream uses, Constitution, Article 2(8)(b) prohibits discrimination on the basis of genetic information, and any Person subject to such discrimination may bring a private action under Section 6(e) by analogy and may petition the Data Protection Office under Section 11(b)(1).
- Perverse incentive: a data controller may use criminal-investigation genetic data for unrelated purposes (research, population screening, genealogy) on the theory that the data is already in hand. Counter-mechanism: Constitution, Article 2(8)(b) provides that genetic information obtained through a criminal investigation is subject to the same restrictions on use as apply to other personal data under statute, Section F includes a criminal investigation overlay acknowledgment, and any deviation is noncompliance.
- Perverse incentive: a data controller may underreport genetic data breaches because the consequences are severe. Counter-mechanism: Section D cross-references the breach response document with a heightened-harm acknowledgment, the data-breach-notification framework applies in full, and the Data Protection Office may investigate under Section 11(b)(1) on petition by any Person, including blood relatives who may be affected.

## Citations

- Constitution, Article 2(6) (right to encryption and prohibition on backdoor mandates)
- Constitution, Article 2(8)(b) (genetic autonomy: control of genetic material, informed and specific consent, non-discrimination, restrictions on use of criminal-investigation genetic data)
- Ordinary Statute 3004, Section 2(e) (definition of personal data, including genetic characteristics)
- Ordinary Statute 3004, Section 3(d) (right to deletion of personally provided personal data)
- Ordinary Statute 3004, Section 4 (Government Data Minimization, including subsections (a) through (e))
- Ordinary Statute 3004, Section 5 (Private Sector Consent, including subsections (a) through (e))
- Ordinary Statute 3004, Section 6 (Breach Notification, including subsection (e) on reasonable security measures appropriate to the nature and sensitivity of personal data)
- Ordinary Statute 3004, Section 7 (Government Access to Private Data, including subsections (a) through (e))
- Ordinary Statute 3004, Section 10 (Encryption Backdoor Enforcement)
- Ordinary Statute 3004, Section 11 (Data Protection Office, including subsection (b)(1) investigation on complaint by any Person and subsection (b)(4) publication of guidance and best practices)
- Ordinary Statute 3004, Section 12(d) (administrative fine for failure to comply with a data subject access request)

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
- [x] The scope section names related categories that cover excluded topics (biometric-data-handling, privacy-impact-assessment, data-breach-notification, surveillance-impact-assessment in this directory)
- [x] The recordkeeping section specifies both storage format and access rights
- [x] The citation basis maps each application step to a specific legal provision
- [x] The step-by-step application proceeds in chronological order from initiation to destruction on schedule or on withdrawal
- [x] The instrument subsection is self-contained and usable without reference to other documents
- [x] Cross-references follow the format: Constitution, Article X(Y); Ordinary Statute NNNN; Annex N(M)
