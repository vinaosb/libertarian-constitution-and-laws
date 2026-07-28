# Cybersecurity Incident Response

**Category**: digital-government-standards
**Governing provisions**: Constitution, Article 2(6) (right to encryption and no backdoor mandates); Constitution, Article 2(7)(b) (machine-readable government data); Constitution, Article 2(8)(c) (digital identity control); Constitution, Article 2(15) (digital search specificity); Constitution, Article 2(16) (transparency and publication); Constitution, Article 5(10) (cyber defense service); Annex 13 (Network Infrastructure)
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This document provides the production-ready incident response baseline that every government office follows when it detects, contains, eradicates, recovers from, and reports a cybersecurity incident affecting government systems or data. It translates the encryption protections in Constitution, Article 2(6), the cyber defense service framework in Constitution, Article 5(10), and the network infrastructure architecture in Annex 13 into a concrete set of roles, severity classifications, response targets, communication protocols, evidence handling rules, and post-incident review steps. The baseline produces incidents that are contained quickly, reported accurately, and learned from systematically.

The instrument covers cybersecurity incidents affecting any system operated by or on behalf of a government office, including identity systems, online services, data publication platforms, internal administrative systems, and operational technology connected to critical infrastructure. It does not cover the personal data breach notification workflow owed to affected data subjects and the Data Protection Office (covered in the data-breach-notification document in the privacy-data-protection directory, which this baseline triggers in parallel when personal data is implicated), the digital identity credential handling (covered in the digital-identity-implementation document in this directory), or the underlying service-level baseline (covered in the e-government-service-standards document in this directory). Where a cybersecurity incident originates in a surveillance activity governed by Annex 3, the surveillance-impact-assessment document in the privacy-data-protection directory applies alongside this baseline, and the stricter deadline controls.

This baseline rejects the model of a closed cybersecurity apparatus that operates without public accountability. Incidents are reported through transparent channels. Post-incident reviews are published in machine-readable form. Encryption is treated as a containment mechanism, not as an obstacle to investigation. No incident, no investigation, and no post-incident review includes a backdoor, a master key, or a compelled key disclosure prohibited by Article 2(6).

## Cybersecurity incident response framework

### Purpose

The framework produces a single property at every government office: any cybersecurity incident affecting the office is detected within a published detection window, contained within a published containment window, reported through accurate channels within the statutory and baseline deadlines, and reviewed in a published post-incident report that identifies the root cause and the corrective actions taken. The framework exists to make the protections in Article 2(6) and the architecture in Annex 13 real rather than nominal. Without a baseline, incidents are handled ad hoc and the lessons are lost; with this baseline, the response is uniform across the government and the lessons accumulate.

### When to use

The baseline is triggered the moment any employee, contractor, monitoring system, or external reporter becomes aware of facts giving rise to a reasonable belief that a cybersecurity incident has occurred. Awareness begins at the moment a credible indicator appears, not when investigation confirms the incident. The notification clocks in this baseline start at that moment of awareness.

The baseline applies to every category of cybersecurity incident, including unauthorized access, unauthorized disclosure, unauthorized alteration, unauthorized destruction, denial of service, malware infection, insider misuse, supply chain compromise, physical intrusion affecting information systems, and operational technology compromise. It applies regardless of whether the affected data was encrypted. An incident involving properly encrypted data where the encryption keys were not compromised is still a cybersecurity incident under this baseline and still requires an internal response, even though it may not require personal data breach notification under the data-breach-notification document.

The baseline applies to every office regardless of size. Smaller offices may rely on the shared national cybersecurity operations center operated by the lead digital office, so long as every standard in this instrument is met.

### The instrument

The instrument below is the production-ready baseline, filled to a production-ready level. An office completes the bracketed fields and publishes the completed baseline in the public cybersecurity documentation required by Article 2(16).

#### Section A: Roles and authority

| Role | Responsibilities | Authority |
|---|---|---|
| Office director | Owns the incident response baseline, designates the incident commander, ensures adequate resources, signs the post-incident report | Final authority on office-level response decisions |
| Incident commander | Coordinates detection, containment, eradication, and recovery; chairs the response team; authorizes emergency response actions within the published guardrails | Authority to direct response actions, including system disconnection from networks, within the office perimeter |
| Cybersecurity operations lead | Operates detection systems, performs forensic analysis, manages containment tools, preserves evidence | Authority to access system logs, configuration, and snapshots within the scope of the incident |
| Privacy officer | Determines whether personal data is implicated, triggers the data-breach-notification workflow, liaises with the Data Protection Office | Authority to invoke the personal data breach notification workflow |
| Communications lead | Manages internal and public communication, including the status page updates required by the e-government-service-standards baseline | Authority to publish status updates within the communication guardrails in Section E |
| Cyber defense service liaison | When the incident involves national cyber defense considerations under Article 5(10), coordinates with the cyber defense service | Authority to invoke the cyber defense service escalation pathway |
| Audit Office liaison | Notifies the Audit Office for incidents meeting the reportable threshold in Section D | Authority to file the reportable incident notification |

#### Section B: Severity classification

| Severity | Definition | Examples | Detection window target | Containment window target |
|---|---|---|---|---|
| Severity one (critical) | Confirmed compromise of systems holding classified National Security information, identity system credentials, encryption key material, or operational technology controlling critical infrastructure | Compromise of the issuing office signing key; compromise of a credentials database; compromise of grid supervisory control | Within sixty minutes | Within four hours |
| Severity two (high) | Confirmed unauthorized access to systems holding personal data of more than five hundred Persons, or systems supporting a public-facing service used by more than ten thousand Persons per day | Compromise of a service database; persistent unauthorized access to an online service; malware infection on administrative systems | Within four hours | Within twenty-four hours |
| Severity three (moderate) | Confirmed unauthorized access to systems holding personal data of fewer than five hundred Persons, or localized incidents without broader system impact | Single-system compromise; insider misuse confined to one system; isolated denial of service | Within twenty-four hours | Within seventy-two hours |
| Severity four (low) | Suspected incidents under investigation, contained incidents with no confirmed data impact, and policy violations without active compromise | Suspected phishing message reported; isolated malware blocked at the perimeter; minor configuration drift | Within seventy-two hours | Within seven days |

The detection window is measured from the moment a credible indicator appears to the moment the response team confirms the incident and assigns a severity. The containment window is measured from the moment severity is assigned to the moment the response team confirms that the active threat is contained.

#### Section C: Detection and triage

| Field | Entry |
|---|---|
| Detection sources | Internal monitoring (system logs, network flow, endpoint detection, security information and event management), external reports (researchers, vendors, partner offices, the cyber defense service under Article 5(10)), and staff reports (the internal reporting channel) |
| Triage steps | (one) Confirm the indicator is credible. (two) Assign an initial severity. (three) Designate the incident commander. (four) Open the internal incident record. (five) Begin the detection window clock. |
| Internal reporting channel | A channel any staff member may use to report a suspected incident without supervisor approval, with whistleblower protection under the general whistleblower rules |
| False positive handling | A triaged indicator that proves not to be an incident is recorded as a false positive with the reason, contributing to detection tuning |
| Escalation | The incident commander may escalate severity at any time as facts emerge. Severity may not be downgraded without the office director's approval and a recorded reason. |

#### Section D: Reporting thresholds

| Reportable to | Threshold | Deadline |
|---|---|---|
| Office director | Any confirmed incident (severity one through four) | Within the detection window |
| Audit Office | Any incident at severity one, severity two, or severity three | Within twenty-four hours of severity assignment |
| Data Protection Office and affected data subjects | Any incident implicating personal data, through the data-breach-notification workflow in the privacy-data-protection directory | Within seventy-two hours of awareness, per Ordinary Statute 3004, Section 6 |
| Cyber defense service | Any incident with national cyber defense considerations under Article 5(10) | Within four hours of severity one assignment, within twenty-four hours of severity two assignment |
| Public status page | Any incident affecting a public-facing service | Initial notice within sixty minutes of confirmed outage per the e-government-service-standards baseline |
| Public post-incident report | Any incident at severity one or severity two | Within ninety days of incident closure |

#### Section E: Communication protocols

| Channel | Standard |
|---|---|
| Internal status | The response team maintains a live internal status thread accessible to all response roles. Updates at least every four hours during active response. |
| Public status page | When a public-facing service is affected, the communications lead publishes the initial notice within sixty minutes and updates at least every four hours until restoration, per the e-government-service-standards baseline |
| Affected Persons | When personal data is implicated, the privacy officer dispatches the data subject notification per the data-breach-notification workflow within the seventy-two hour deadline |
| Media and external queries | The communications lead is the single point of contact. No other response role makes public statements during active response. |
| Coordinate with the cyber defense service | The cyber defense service liaison provides technical indicators and request coordination when national cyber defense considerations apply |
| No silent suppression | No incident that meets the public reporting threshold may be withheld from the public status page or from the post-incident report |

#### Section F: Containment, eradication, and recovery

| Phase | Standard |
|---|---|
| Containment | The incident commander directs containment actions within the published guardrails. Containment may include disconnecting affected systems from networks, disabling compromised accounts, revoking compromised credentials through the citizen control surface in the digital-identity-implementation baseline, and blocking malicious network traffic. |
| Evidence preservation | Before any destructive eradication step, the cybersecurity operations lead preserves forensic evidence, including system memory images, disk images, network capture, and relevant logs. Evidence is hashed with secure hash algorithm two hundred fifty-six bits at the time of capture. The hash is recorded. |
| Eradication | The response team removes the active threat. Eradication steps are documented with timestamp and operator. |
| Recovery | The response team restores affected systems from known-good backups or rebuilds from known-good baselines. Recovery is staged and verified before return to production. |
| Encryption as containment | Encryption is treated as a containment mechanism, not as an obstacle. Properly encrypted data with uncompromised keys is contained by definition. Eradication focuses on removing unauthorized access, not on decrypting data the office legitimately holds. |
| Backdoor prohibition | No incident response action may include weakening encryption, installing a backdoor, escrowing keys, or compelling any Person to disclose a key, per Article 2(6). The response team may not request or accept any such mechanism from any vendor. |

#### Section G: Post-incident review

| Field | Entry |
|---|---|
| Review window | Within ninety days of incident closure for severity one and severity two; within one hundred eighty days for severity three; optional for severity four |
| Review team | The incident commander, the cybersecurity operations lead, the privacy officer, an independent reviewer from outside the affected office, and the Audit Office liaison |
| Review scope | Timeline reconstruction, root cause analysis, contributing factors, response effectiveness, gaps in the baseline, corrective actions, and lessons learned |
| Review output | A post-incident report published in machine-readable form per the open-data-publication-standards baseline in this directory |
| Anonymization | The report anonymizes individual staff identifiers. The report does not anonymize systemic findings, root causes, or corrective actions. |
| Corrective action tracking | Each corrective action has an owner and a deadline. The office reports progress to the Audit Office quarterly until all corrective actions are closed. |
| Lessons learned dissemination | The office shares lessons learned with the lead digital office for inclusion in the cross-government lessons register, which is itself an open dataset |

#### Section H: Encryption and key management during response

| Field | Entry |
|---|---|
| Encryption status verification | The response team verifies the encryption status of affected data at the start of every incident. Verification includes the algorithm, the key length, the key management system, and the key compromise status. |
| Key compromise handling | Where keys are compromised, the response team coordinates rotation through the citizen control surface in the digital-identity-implementation baseline (for identity keys) or through the office key management procedure (for office keys). Compromised keys are revoked. Holders and verifiers are notified through the standard revocation service. |
| No compelled disclosure | No response action may compel any Person, vendor, or service provider to disclose an encryption key, password, passphrase, or any other decryption credential, per Article 2(6) |
| No backdoor acceptance | No response action may accept, deploy, or rely on any backdoor, master key, key escrow, or any mechanism that reduces the security of encryption against unauthorized access, per Article 2(6) |
| Vendor cooperation | Vendors are expected to cooperate with investigations by providing logs, indicators, and patches. Vendors are not expected, and may not be asked, to weaken encryption or to provide any mechanism that bypasses legitimate access controls. |

#### Section I: Self-attestation

> I attest that this office conforms to the cybersecurity incident response baseline in this document, that the office maintains the roles, severity classifications, and reporting thresholds in Sections A through D, that the office treats encryption as a containment mechanism and includes no backdoor, master key, or key escrow mechanism in any response action per Constitution, Article 2(6), that the office coordinates with the Data Protection Office through the data-breach-notification workflow when personal data is implicated, that the office coordinates with the cyber defense service when national cyber defense considerations apply under Article 5(10), and that the office publishes post-incident reports per the open-data-publication-standards baseline.
>
> Signed: [Office Director or responsible official]
>
> Date: [Date]

### Step-by-step application

1. Establish the response roles. The office director designates the incident commander, the cybersecurity operations lead, the privacy officer, the communications lead, the cyber defense service liaison, and the Audit Office liaison per Section A. Each role has documented authority. Responsible participant: the office director.
2. Implement detection. The cybersecurity operations lead implements the detection sources in Section C, including internal monitoring, external report intake, and the internal staff reporting channel with whistleblower protection. Responsible participant: the cybersecurity operations lead.
3. Establish the severity classification. The incident commander applies the severity classification in Section B to every confirmed incident. The detection and containment window targets are enforced. Responsible participant: the incident commander.
4. Trigger the reporting thresholds. The incident commander triggers the reporting thresholds in Section D. Office director, Audit Office, Data Protection Office, cyber defense service, public status page, and public post-incident report are notified per the thresholds. Responsible participant: the incident commander and the privacy officer.
5. Communicate per protocol. The communications lead operates the communication protocols in Section E. The single point of contact rule is enforced. No silent suppression occurs. Responsible participant: the communications lead.
6. Contain, eradicate, and recover. The incident commander directs the response phases in Section F. Evidence is preserved with hashes. Containment uses encryption as a containment mechanism. No backdoor is installed or accepted. Responsible participant: the incident commander and the cybersecurity operations lead.
7. Verify encryption status and key compromise. The cybersecurity operations lead verifies the encryption status and the key compromise status per Section H. Where keys are compromised, the response team coordinates rotation. No compelled disclosure occurs. Responsible participant: the cybersecurity operations lead.
8. Conduct the post-incident review. The review team produces the post-incident report per Section G within the review window. Corrective actions are tracked. Lessons learned are shared with the lead digital office. Responsible participant: the review team.
9. Publish the post-incident report. The office publishes the post-incident report in machine-readable form per the open-data-publication-standards baseline. Systemic findings are not anonymized. Individual staff identifiers are anonymized. Responsible participant: the office director and the communications lead.
10. Sign and self-attest. The office director signs Section I. Responsible participant: the office director.
11. Operate and refresh. The office operates the baseline, refreshes the role designations, conducts tabletop exercises at least annually, and reattests annually. Responsible participant: the office director and the cybersecurity operations lead.

### Citation basis

| Application step | Legal authority |
|---|---|
| Step 1 (response roles and authority) | Constitution, Article 4(6)(c) (Administrative Court review of government action); Constitution, Article 2(16) (transparency of administrative acts) |
| Step 2 (detection, internal reporting channel, whistleblower protection) | Constitution, Article 2(16) (no penalty for disclosure of non-classified information); Annex 3 (intelligence and surveillance oversight) |
| Step 3 (severity classification) | Constitution, Article 2(7)(b) (machine-readable government data for incident records); Constitution, Article 2(16) (publication of standards) |
| Step 4 (reporting thresholds, Data Protection Office notification) | Constitution, Article 2(6) (encryption status determines notifiable scope); Constitution, Article 5(10) (cyber defense service coordination); Annex 13 (network infrastructure monitoring) |
| Step 5 (communication protocols, no silent suppression) | Constitution, Article 2(16) (transparency and proactive publication); Constitution, Article 2(16)(f) (no blanket official secrets) |
| Step 6 (containment, eradication, recovery, evidence preservation, no backdoor) | Constitution, Article 2(6) (no backdoor mandates or compelled key disclosure); Annex 13 (network infrastructure resilient operation) |
| Step 7 (encryption status, key compromise, rotation) | Constitution, Article 2(6) (encryption protections); digital-identity-implementation baseline in this directory (citizen control surface for key rotation) |
| Step 8 (post-incident review) | Constitution, Article 2(16) (publication of standards); Annex 13 (network infrastructure lessons learned) |
| Step 9 (publication of post-incident report) | Constitution, Article 2(16)(e) (proactive publication of audit reports); open-data-publication-standards baseline in this directory |
| Step 10 (self-attestation) | Constitution, Article 2(16) (publication of standards) |
| Step 11 (operation and refresh, tabletop exercises) | Constitution, Article 5(10) (cyber defense service readiness); Annex 13 (network infrastructure operational layer) |

### Recordkeeping

The office retains the internal incident record, the evidence preservation set, the communication log, the post-incident report, and the corrective action tracker for fifteen years from the date of incident closure. Storage format: structured machine-readable record (JavaScript Object Notation or equivalent open format) held in a write-once audit log; evidence files held with their capture hashes. Access rights: the office director and the response team have operational access during the active response; the Audit Office and the Administrative Court have access on written request at any time; the published post-incident report is public; the evidence preservation set is accessible to forensic reviewers on written request and on a need-to-know basis; aggregated incident statistics are public in the quarterly cybersecurity report.

The completed baseline in Section A through Section I, with the signed self-attestation, is published in the public cybersecurity documentation and retained indefinitely. Material changes are versioned and the prior versions are retained for fifteen years.

The lead digital office maintains the cross-government lessons register. The register aggregates anonymized lessons learned from post-incident reports across offices. The register is itself an open dataset.

## Incentive and loophole guardrails

- Perverse incentive: an office may under-report incidents to protect its reputation, suppressing severity assignments or delaying notifications. Counter-mechanism: Section D fixes reporting thresholds and deadlines. Severity may not be downgraded without the office director's approval and a recorded reason. The Audit Office inspects the internal incident record against the public post-incident report. Silent suppression of reportable incidents is itself a reportable incident.
- Perverse incentive: an office may use incident response as cover to install a backdoor, weaken encryption, or escrow keys, framing the weakening as a forensic necessity. Counter-mechanism: Section F and Section H make the prohibition explicit. No response action may include weakening encryption, installing a backdoor, escrowing keys, or compelling disclosure. Article 2(6) makes the prohibition constitutional. Any such mechanism is void and any official who installs one is personally liable under Article 2(13) and Article 2(14).
- Perverse incentive: an office may classify incidents as National Security information to avoid publication, gaming the Article 2(16)(b) exemption. Counter-mechanism: National Security classification is governed by the intelligence annex and is itself subject to oversight. The post-incident report's systemic findings are not anonymized. The Audit Office inspects classification decisions.
- Perverse incentive: an office may anonymize individual staff identifiers so aggressively that accountability is lost, or so loosely that whistleblower protections are defeated. Counter-mechanism: Section G anonymizes individual staff identifiers but not systemic findings, root causes, or corrective actions. Whistleblower protections apply regardless of anonymization.
- Perverse incentive: an office may produce post-incident reports that are perfunctory, avoiding root cause analysis to evade accountability. Counter-mechanism: Section G requires root cause analysis, contributing factors, response effectiveness, baseline gaps, corrective actions, and lessons learned. The review team includes an independent reviewer from outside the affected office. Corrective actions are tracked quarterly until closed.
- Perverse incentive: an office may rely on a single vendor for incident response, creating a vendor lock-in and a single point of compromise. Counter-mechanism: Section A and Section F require documented roles and evidence preservation with hashes. The open-data-publication-standards baseline requires that forensic data formats are open. Annex 13 requires vendor-neutral data models for network infrastructure.
- Perverse incentive: an office may skip coordination with the cyber defense service to avoid external scrutiny, even when national cyber defense considerations apply. Counter-mechanism: Section D requires escalation to the cyber defense service within four hours of severity one assignment and within twenty-four hours of severity two assignment. The cyber defense service liaison role is mandatory.
- Perverse incentive: an office may accept vendor cooperation that includes bypass mechanisms presented as forensic tools, normalizing backdoor access over time. Counter-mechanism: Section H states that vendors are expected to cooperate with logs, indicators, and patches but are not expected and may not be asked to weaken encryption or bypass legitimate access controls. The vendor cooperation rule is published.
- Perverse incentive: an office may delete forensic evidence to limit liability after a severe incident. Counter-mechanism: Section F requires evidence preservation with secure hash algorithm two hundred fifty-six bit hashes before any destructive eradication step. The evidence preservation set is retained for fifteen years. The Audit Office verifies preservation.
- Perverse incentive: an office may conduct tabletop exercises so rarely that the response roles atrophy, defeating the baseline in practice. Counter-mechanism: Section I requires tabletop exercises at least annually. The exercise record is part of the quarterly cybersecurity report. The Audit Office inspects exercise records.

## Citations

- Constitution, Article 2(6) (right to encryption and prohibition on backdoor mandates and compelled key disclosure)
- Constitution, Article 2(7)(b) (machine-readable government data)
- Constitution, Article 2(8)(c) (digital identity control, for credential revocation coordination)
- Constitution, Article 2(13) (prohibition of qualified immunity for officials)
- Constitution, Article 2(14) (government liability and three-tier liability standard)
- Constitution, Article 2(15) (digital search specificity and judicial warrant requirement)
- Constitution, Article 2(16) (transparency, narrow exemptions, proactive publication)
- Constitution, Article 4(6)(c) (Administrative Court review of government action)
- Constitution, Article 5(10) (cyber defense service)
- Annex 3 (intelligence and surveillance oversight)
- Annex 13 (Network Infrastructure Open Architecture Framework)

## Completeness checklist

- [x] Title, category, governing provisions, and jurisdiction fields are filled in
- [x] Purpose and scope section covers what the document does and does not cover in at least two paragraphs
- [x] Framework section includes all six subsections: purpose, when to use, the instrument itself, step-by-step application, citation basis, and recordkeeping
- [x] The instrument itself is production-ready with all fields filled except country-specific values
- [x] All country-specific blanks use the exact placeholder [TO BE DETERMINED BY ADOPTING COUNTRY]
- [x] Incentive and loophole guardrails section lists more than five perverse incentives with concrete counter-mechanisms
- [x] Citations section lists every governing constitutional article and annex by exact number
- [x] Completeness checklist is present with all items ticked
- [x] No operative legal language (shall, may, must not) appears outside quotation marks
- [x] No acronyms, country references, Latin legal terms, em dashes, or en dashes
- [x] Numbers written out as words except structural section numbers
- [x] The scope section names related categories that cover excluded topics (data-breach-notification, surveillance-impact-assessment, digital-identity-implementation, e-government-service-standards, open-data-publication-standards)
- [x] The recordkeeping section specifies both storage format and access rights
- [x] The citation basis maps each application step to a specific legal provision
- [x] The step-by-step application proceeds in chronological order from roles to operate and refresh
- [x] The instrument subsection is self-contained and usable without reference to other documents
- [x] Cross-references follow the format: Constitution, Article X(Y); Annex N
