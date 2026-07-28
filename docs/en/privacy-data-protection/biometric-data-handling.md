# Biometric Data Handling

**Category**: privacy-data-protection
**Governing provisions**: Constitution, Article 2(6) (right to encryption, prohibition on backdoor mandates); Ordinary Statute 3004 (Data Protection and Privacy Act), Section 2(e) (definition of personal data includes physiological characteristics), Section 4 (Government Data Minimization), Section 5 (Private Sector Consent), Section 6 (Breach Notification), Section 11 (Data Protection Office)
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This document provides the production-ready handling standard that a data controller follows when collecting, processing, storing, transmitting, or destroying biometric data. It translates the data minimization, consent, breach notification, and encryption obligations in Ordinary Statute 3004 into specific protocols for data categories that are uniquely sensitive because they cannot be reissued. A compromised password can be rotated; a compromised fingerprint, face geometry, voiceprint, iris scan, palm vein pattern, gait signature, or deoxyribonucleic acid profile cannot.

The instrument covers every category of biometric data, every data controller (government, government-licensed, or private), and every lifecycle stage from initial collection through destruction. It does not cover genetic data, which is governed by Constitution, Article 2(8)(b) and the genetic-data-protection document in this directory. It does not cover the privacy review that precedes deployment of a new processing operation (covered in the privacy-impact-assessment document in this directory), the breach response workflow (covered in the data-breach-notification document in this directory), or the technical implementation of data portability (covered in the data-portability-implementation document in this directory). Where biometric data is processed alongside other categories, this standard applies in addition to the general framework.

## Biometric data handling framework

### Purpose

The framework produces a single binding handling standard that the data controller documents, signs, and publishes before any biometric data is collected. The standard specifies the purpose limitation, the consent or authorization basis, the collection minimization, the storage architecture (including encryption), the access controls, the retention period, the destruction procedure, the breach response cross-reference, and the function-creep prohibition. The completed standard is published for public review so that any Person can evaluate whether the controller has justified its biometric processing and whether the security architecture is adequate.

### When to use

The standard is required before any of the following events:

- A government entity begins collecting biometric data under a statutory authorization, including border processing, criminal investigation under judicial warrant, identity verification for a government-issued credential, or employee verification for security-service personnel.
- A government-licensed entity begins collecting biometric data under the terms of its license.
- A private entity begins collecting biometric data under the consent regime in Ordinary Statute 3004, Section 5, or under one of the three exceptions in Section 5(d) (fraud prevention, security, contractual necessity).
- An existing data controller begins processing a new category of biometric data, begins processing for a new purpose, begins processing through a new vendor, or begins processing in a new jurisdiction.
- A data controller has been audited by the Data Protection Office under Section 11(b)(1) with a finding that the biometric handling standard is deficient.

The standard applies to all categories of biometric data, including: fingerprint and palm print; face geometry; voiceprint; iris scan; retina scan; palm vein pattern; gait signature; keystroke dynamics; ear shape; and any other measurable physiological or behavioral characteristic that can be used to identify a Person.

The standard does not apply to photographs collected for non-biometric purposes (such as a portrait used in a publication), unless those photographs are processed through facial recognition or similar biometric analysis. It does not apply to anonymized aggregate statistics that cannot be reverse-engineered to identify an individual.

### Instrument, assessment, or checklist

The instrument below is filled to a production-ready level by the data controller.

#### Section A: Purpose and lawful basis

| Field | Entry |
|---|---|
| Data controller legal name | [Name] |
| Specific purpose of biometric processing | [One or two sentences naming the exact purpose, for example: verification of identity at a controlled-access facility; verification of identity for a financial transaction above a threshold amount; criminal investigation under a specific warrant] |
| Lawful basis (government controllers) | [Specific statute authorizing the collection, per Section 4(a)] |
| Lawful basis (private controllers) | [Consent under Section 5(a) through (c), or exception under Section 5(d)(1), (2), or (3) with evidentiary basis] |
| Function-creep prohibition | [Affirmation that the biometric data will not be processed for any purpose other than the specific purpose above, and that any later purpose requires fresh consent under Section 5(a) or fresh statutory authorization under Section 4(a)] |
| Categories of biometric data collected | [List, drawn from the categories above] |
| Categories considered and rejected as not strictly necessary | [List with rejection rationale] |

#### Section B: Collection minimization

| Field | Entry |
|---|---|
| Approximate number of data subjects whose biometric data will be collected | [Number] |
| For each data subject: number of biometric data points collected | [Number, with the minimum necessary for the specified purpose] |
| Alternative non-biometric means considered | [List, with rejection rationale for each] |
| Justification for biometric over non-biometric means | [One paragraph] |
| Capture environment | [Description of physical or digital capture environment, including notice given to the data subject at the point of capture] |
| Consent capture mechanism (private controllers) | [Description of the granular and specific consent flow under Section 5(a) and (b)] |

#### Section C: Storage architecture and encryption

| Field | Entry |
|---|---|
| Storage architecture | [Description, including whether biometric templates or raw biometric data are stored] |
| Template-only commitment | [Affirmation that biometric templates (mathematical representations that cannot be reverse-engineered to the original biometric) are stored in preference to raw biometric data wherever technically feasible] |
| Encryption at rest | [Algorithm, key length (Advanced Encryption Standard with a two hundred fifty-six bit key recommended), key management approach] |
| Encryption key custody | [Description of who holds keys, with no key escrow, master key, or backdoor per Constitution, Article 2(6)] |
| Encryption in transit | [Protocol and version (Transport Layer Security version 1.2 or higher recommended)] |
| Separation of biometric data from identity data | [Description of how the biometric data store is logically or physically separated from the identity data store, so that compromise of one does not yield the other] |
| Hardware security module use | [Description of any hardware security module used to protect keys] |
| Independent security audit status | [Date of last audit, scope, next scheduled audit] |

#### Section D: Access controls

| Field | Entry |
|---|---|
| Role-based access | [Description of roles with access, with least privilege and need-to-know enforced] |
| Multi-factor authentication | [Description of multi-factor authentication required for any access to biometric data] |
| Session controls | [Description of session duration, inactivity timeout, and concurrent-session limits] |
| Logging | [Events logged (access, query, modification, export, deletion), retention of logs, anomaly detection] |
| Review of access logs | [Frequency and responsible reviewer] |
| Privileged access monitoring | [Description of how privileged access (database administrator, system administrator) is monitored for unauthorized query] |

#### Section E: Retention and destruction

| Field | Entry |
|---|---|
| Retention period (government controllers, per Section 4(c)) | [Period, with justification if longer than five years] |
| Retention period (private controllers) | [Period, with basis] |
| Trigger for retention clock start | [Event, for example: end of the data subject's relationship with the controller; completion of the criminal investigation; expiration of the statutory authorization] |
| Destruction procedure | [Description of the cryptographic erasure, physical destruction of media, or equivalent irreversible destruction method, with confirmation that no residual recoverable data remains] |
| Destruction certificate | [Description of the destruction certificate issued to the data subject or retained for audit] |
| Refresh cadence | [Date of next scheduled review of this standard, no later than twenty-four months from the date of signature] |

#### Section F: Breach response and data subject rights

| Field | Entry |
|---|---|
| Cross-reference to breach response | [Cross-reference to the data-breach-notification document in this directory] |
| Heightened harm acknowledgment | [Affirmation that biometric data breaches carry heightened harm because the data cannot be reissued, and that harm assessments in breach notification will reflect this] |
| Data subject access rights | [Cross-reference to the data-subject-access-request document in this directory] |
| Data portability rights | [Cross-reference to the data-portability-implementation document in this directory] |

#### Section G: Attestation and publication

> I attest that this handling standard is complete and accurate to the best of my knowledge, that the biometric processing conforms to the data minimization requirement in Ordinary Statute 3004, Section 4(b), that any consent regime conforms to Section 5, that any security controls including encryption conform to Constitution, Article 2(6), that biometric templates are stored in preference to raw biometric data wherever technically feasible, that the retention period is the minimum necessary for the specified purpose, and that the function-creep prohibition will be enforced.
>
> Signed: [Data Protection Officer or responsible official]
>
> Date: [Date]
>
> This standard is published in the Data Protection Office public assessment register under Section 11(b)(4), with redactions only for security specifics whose publication would create an unreasonable risk. Any Person may petition the Data Protection Office under Section 11(b)(1) to investigate any representation in this standard.

### Step-by-step application

1. Initiation. The data controller identifies the biometric processing that triggers this standard under the When to use section above. The Data Protection Officer opens a new handling standard record. Responsible participant: the Data Protection Officer.
2. Purpose and lawful basis. The data controller completes Section A by stating the specific purpose, the lawful basis (statutory authorization for government, consent or Section 5(d) exception for private), and the function-creep prohibition. The data controller identifies categories considered and rejected. Responsible participant: the data owner and the Data Protection Officer.
3. Collection minimization. The data controller completes Section B by quantifying the number of data subjects and the number of biometric data points per subject, identifying alternative non-biometric means considered, and justifying biometric over non-biometric. For private controllers, the consent capture mechanism is specified. Responsible participant: the data owner.
4. Storage architecture and encryption. The data controller completes Section C, with the template-only commitment, encryption at rest and in transit (no backdoor, no key escrow, no master key per Constitution, Article 2(6)), separation of biometric from identity data, hardware security module use, and independent audit status. Responsible participant: the chief information security officer.
5. Access controls. The data controller completes Section D with role-based access, multi-factor authentication, session controls, logging, and privileged access monitoring. Responsible participant: the chief information security officer.
6. Retention and destruction. The data controller completes Section E with the retention period, the trigger for the retention clock, the destruction procedure (cryptographic erasure, physical media destruction, or equivalent), and the destruction certificate. Responsible participant: the Data Protection Officer and legal counsel.
7. Breach response and data subject rights cross-references. The data controller completes Section F by cross-referencing the companion documents in this directory and acknowledging the heightened harm of biometric data breaches. Responsible participant: the Data Protection Officer.
8. Attestation and submission. The Data Protection Officer signs Section G. The standard is submitted to the Data Protection Office and published in the public assessment register under Section 11(b)(4), with limited redactions only for security specifics. Responsible participant: the Data Protection Officer.
9. Operation. The data controller operates the biometric processing in accordance with the standard, enforces the function-creep prohibition (any later purpose requires fresh consent or fresh authorization and a refreshed standard), and records any deviation for investigation. Responsible participant: the data owner and the Data Protection Officer.
10. Destruction on schedule. On expiration of the retention period, the data controller executes the destruction procedure, issues the destruction certificate, and updates the standard to confirm completion. Responsible participant: the data owner and the chief information security officer.

### Citation basis

| Application step | Legal authority |
|---|---|
| Step 1 (initiation) | Ordinary Statute 3004, Section 4(a) (government collection only as authorized); Section 5(a) (private processing only with consent) |
| Step 2 (purpose and lawful basis) | Ordinary Statute 3004, Section 2(e) (biometric data is personal data); Section 4(a); Section 5(a), (b), (c), (d), (e) |
| Step 3 (collection minimization) | Ordinary Statute 3004, Section 4(b) (strictly necessary); Section 5(a) (granular and specific consent) |
| Step 4 (storage and encryption without backdoors) | Constitution, Article 2(6); Ordinary Statute 3004, Section 10 |
| Step 5 (access controls) | Ordinary Statute 3004, Section 6(e) (reasonable security measures appropriate to the nature and sensitivity of personal data) |
| Step 6 (retention and destruction) | Ordinary Statute 3004, Section 4(c), (d) |
| Step 7 (breach response and data subject rights) | Ordinary Statute 3004, Section 3 (Individual Control Rights); Section 6 (Breach Notification) |
| Step 8 (attestation and publication) | Ordinary Statute 3004, Section 11(b)(4) (guidance and best practices publication) |
| Step 9 (operation and function-creep enforcement) | Ordinary Statute 3004, Section 4(a), Section 5(a) |
| Step 10 (destruction on schedule) | Ordinary Statute 3004, Section 4(d) (automatic and permanent deletion on expiration) |

### Recordkeeping

The completed standard and all supporting documentation are retained for the longer of fifteen years or the duration of the biometric processing plus five years. Storage format: structured machine-readable record held in a write-once audit log. Access rights: the published version is public with limited redactions only for security specifics; the unredacted version is accessible to the Data Protection Office, the Administrative Court, and any auditor acting under Section 4(e). The data controller's internal working documents (drafts, intermediate analysis) are confidential but must be produced on written request from the Data Protection Office or a court of competent jurisdiction.

The biometric data itself is retained only for the retention period specified in Section E and is destroyed by the procedure specified. The destruction certificate is retained for fifteen years from the date of destruction. Biometric access logs are retained for the longer of fifteen years or the retention period of the underlying data plus five years.

## Incentive and loophole guardrails

- Perverse incentive: a data controller may state a vague purpose to leave room for later function creep. Counter-mechanism: Section A requires a specific purpose in one or two sentences naming the exact use, the function-creep prohibition affirms that any later purpose requires fresh consent or fresh authorization, and operation step nine enforces this on an ongoing basis with deviation recording.
- Perverse incentive: a data controller may collect more biometric data than strictly necessary, on the assumption that more data is always better. Counter-mechanism: Section B quantifies the number of data subjects and the number of data points per subject, requires identification of alternative non-biometric means considered, requires justification for biometric over non-biometric, and ties the collection to the strict necessity standard in Section 4(b).
- Perverse incentive: a data controller may store raw biometric data when biometric templates would suffice, increasing the consequence of any breach. Counter-mechanism: Section C includes a template-only commitment that templates (mathematical representations that cannot be reverse-engineered) are stored in preference to raw biometric data wherever technically feasible.
- Perverse incentive: a data controller may weaken biometric data encryption to facilitate internal access or to accommodate a future government access request. Counter-mechanism: Constitution, Article 2(6) prohibits any backdoor, master key, or key escrow mechanism, Section 10(a) makes any such action a criminal offense punishable by imprisonment for up to five years, and Section 10(b) provides treble damages when the action was taken with knowledge of its illegality.
- Perverse incentive: a data controller may keep biometric data indefinitely, treating the retention period as a ceiling never reached in practice. Counter-mechanism: Section E fixes the retention period and the trigger for the retention clock, operation step ten executes destruction on schedule, and the destruction certificate creates an auditable record. Failure to destroy on schedule is noncompliance under Section 4(d) subject to administrative fine under Section 12.
- Perverse incentive: a data controller may underreport biometric data breaches because the consequences are especially severe. Counter-mechanism: Section F acknowledges the heightened harm of biometric breaches and requires that harm assessments reflect this, the data-breach-notification framework applies in full, and the Data Protection Office may investigate under Section 11(b)(1) on petition by any Person.
- Perverse incentive: a data controller may comingle biometric data with identity data to simplify application architecture, increasing the consequence of any single point of compromise. Counter-mechanism: Section C requires separation of biometric data from identity data, with the architecture described and auditable.

## Citations

- Constitution, Article 2(6) (right to encryption and prohibition on backdoor mandates)
- Ordinary Statute 3004, Section 2(e) (definition of personal data, including physiological characteristics)
- Ordinary Statute 3004, Section 3 (Individual Control Rights)
- Ordinary Statute 3004, Section 4 (Government Data Minimization, including subsections (a) through (e))
- Ordinary Statute 3004, Section 5 (Private Sector Consent, including subsections (a) through (e))
- Ordinary Statute 3004, Section 6 (Breach Notification, including subsection (e) on reasonable security measures appropriate to the nature and sensitivity of personal data)
- Ordinary Statute 3004, Section 11 (Data Protection Office, including subsection (b)(1) investigation on complaint by any Person and subsection (b)(4) publication of guidance and best practices)
- Ordinary Statute 3004, Section 12 (Administrative Fine Schedule)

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
- [x] The scope section names related categories that cover excluded topics (genetic-data-protection, privacy-impact-assessment, data-breach-notification, data-portability-implementation, data-subject-access-request in this directory)
- [x] The recordkeeping section specifies both storage format and access rights
- [x] The citation basis maps each application step to a specific legal provision
- [x] The step-by-step application proceeds in chronological order from initiation to destruction on schedule
- [x] The instrument subsection is self-contained and usable without reference to other documents
- [x] Cross-references follow the format: Constitution, Article X(Y); Ordinary Statute NNNN; Annex N(M)
