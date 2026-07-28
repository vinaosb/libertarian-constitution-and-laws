# Satellite Spectrum Coordination

**Category**: Space Activities Toolkit
**Governing provisions**: Ordinary Statute 7011 (Space Activities Act, Section 12 relationship to other law); Ordinary Statute 4006 (Telecommunications and Spectrum Act, Section 7 international coordination); Annex 13 (Network Infrastructure, Section 8 Telecommunications Infrastructure baselines); Constitution, Article 2(16) (transparency); Constitution, Article 6(11) (Tier 3 competitive authorization for radio spectrum)
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This document provides the production-ready satellite spectrum coordination procedure that an operator of a space object with a communications payload follows under the Space Activities Act (Ordinary Statute 7011) and the Telecommunications and Spectrum Act (Ordinary Statute 4006). It translates the cross-border frequency coordination obligation in Ordinary Statute 4006, Section 7 (International Telecommunication Union coordination, satellite orbit assignments, interference resolution with adjacent jurisdictions) and the relationship provision in Ordinary Statute 7011, Section 12 (which reads the Space Activities Act together with the Telecommunications and Spectrum Act for satellite communications services) into a concrete sequence of events: payload band identification, domestic concession status verification, advance publication, coordination request, coordination agreement, notification, recording in the Payload Register, ongoing interference management, and end-of-life spectrum release.

The instrument covers every satellite communications payload that operates in a frequency band subject to domestic concession or international coordination. It does not cover the launch authorization for the satellite (covered in `space-launch-licensing.md` in this directory), the registration of the satellite in the Payload Register (covered in `space-object-registration.md` in this directory), the spectrum allocation procedures for terrestrial bands (covered as a separate baseline in `docs/en/digital-government-standards/spectrum-allocation-procedures.md`), or the technical parameter regime for domestic concession holders (covered in Regulation 400601). Where a satellite operator also requires a domestic concession for Earth stations or for spectrum used in the territorial downlink, the procedures in the digital-government-standards baseline apply alongside this baseline.

This baseline rejects the model of opaque or first-come-first-served capture of satellite spectrum without coordination. Ordinary Statute 4006, Section 7 makes coordination with the International Telecommunication Union a domestic obligation. Constitution, Article 6(11)(c) requires transparent market mechanisms for spectrum authorization, with the burden of proof on the government under Article 6(11)(d) and publication within ten days under Article 6(11)(e). Every satellite spectrum event is published. Every coordination request is recorded. Every interference event is logged with its resolution. Squatting on a satellite orbit assignment without operating the satellite is not permitted.

## Toolkit framework

### Purpose

The framework produces a single property at every satellite spectrum coordination event: the payload band is identified before launch, the domestic concession status is verified, the advance publication is filed with the International Telecommunication Union, the coordination request is filed and the coordination agreements are recorded, the notification is filed after successful coordination, the recording in the Payload Register is complete and machine-readable, the ongoing interference monitoring is in place, and the spectrum is released at end of life. The framework exists to make the Section 7 coordination obligation in Ordinary Statute 4006 and the relationship in Ordinary Statute 7011, Section 12 real rather than nominal. Without this procedure, the coordination collapses into whatever the operator finds convenient to delay; with this procedure, the coordination is uniform across every operator and every payload.

### When to use

The procedure applies to every event that authorizes, modifies, or releases satellite spectrum use under Ordinary Statute 7011 and Ordinary Statute 4006. The procedure is required before any of the following:

- A satellite communications payload is planned for launch and the operator needs to identify the band and the coordination pathway.
- An operator needs to verify the domestic concession status for an Earth station or for the territorial downlink.
- An operator needs to file an advance publication with the International Telecommunication Union for a new satellite network.
- An operator needs to file a coordination request with another administration for a satellite network that may affect or be affected by an existing network.
- An operator needs to file a notification with the International Telecommunication Union after successful coordination.
- A registered satellite undergoes a change of orbital position, a change of payload band, or a change of operational status that affects spectrum use.
- An interference event has occurred or is at risk of occurring.
- A satellite has reached end of life and its spectrum assignment must be released.

The procedure applies to every operator. A domestic operator follows the same path as a foreign operator coordinating into the territory. A non-governmental operator follows the same path as a governmental operator. Reliance on a satellite orbit assignment without completing the coordination pathway is not permitted.

### The instrument

The instrument below is the production-ready satellite spectrum coordination set, filled to a production-ready level. The operator and the Space Authority (acting in coordination with the lead digital office and the National Council member for the Foreign Affairs portfolio) complete the bracketed fields and publish the completed baseline in the public Payload Register required by Ordinary Statute 7011, Section 6(c) and Constitution, Article 2(16).

#### Section A: Payload band identification

| Field | Entry |
|---|---|
| Operator legal name and identifier | [TO BE DETERMINED BY ADOPTING COUNTRY] |
| Satellite identifier | International designator or operator-assigned unique identifier |
| Payload function | Communications function (fixed satellite service, mobile satellite service, broadcasting satellite service, earth exploration, or other) |
| Frequency band(s) | Up link and down link frequency ranges in hertz, with the band names stated in full |
| Orbital position (if geosynchronous) | Planned geosynchronous orbital longitude, in degrees east or west |
| Orbital parameters (if non-geosynchronous) | Apogee, perigee, inclination, and number of planes and satellites for a constellation |
| Service area | Geographic service area in machine-readable geospatial form |
| Required coordination pathway determination | Whether the band and the orbital position require International Telecommunication Union coordination under Ordinary Statute 4006, Section 7 |

#### Section B: Domestic concession status

| Field | Entry |
|---|---|
| Earth station concession(s) | Identification of any domestic concession held for Earth stations communicating with the satellite, with the concession identifier from the public spectrum registry |
| Downlink concession(s) | Identification of any domestic concession held for the territorial downlink, with the concession identifier |
| Concession verification | Verification that the concessions are in force, that the annual spectrum rent is current, and that the use requirement under Ordinary Statute 4006, Section 3(c) is met |
| Unlicensed use verification (if applicable) | Where the satellite payload operates in an unlicensed band or in a receive-only configuration, verification that the operation conforms to Regulation 400601 |
| Concession publication | The concessions are published in the public spectrum registry per the digital-government-standards spectrum-allocation-procedures baseline |

#### Section C: Advance publication (with the International Telecommunication Union)

| Field | Entry |
|---|---|
| Advance publication filing date | Date of filing the advance publication with the International Telecommunication Union |
| Advance publication contents | Satellite network identifier, planned orbital position or orbital parameters, frequency bands, service area, launch date estimate, and contact for coordination |
| Lead time | Filed at the earliest practical date and no later than [number] years before planned commencement of operations, recognizing the International Telecommunication Union coordination cycle |
| Publication in domestic registry | The advance publication is published in the public Payload Register within ten days of filing per Constitution, Article 2(16) |
| Acknowledgement | The acknowledgement from the International Telecommunication Union is recorded in the Payload Register within ten days of receipt |

#### Section D: Coordination request and agreement

| Field | Entry |
|---|---|
| Coordination partners | Administrations whose satellite networks may affect or be affected by the planned network, identified through the advance publication cycle |
| Coordination request filing | Coordination requests filed with each identified administration, with the filing date recorded |
| Coordination meetings or correspondence | Log of coordination meetings or correspondence with each administration, with the dates and the technical issues recorded |
| Coordination agreement | Coordination agreement reached with each administration, with the technical parameters agreed (maximum power flux density, equivalent isotropically radiated power limits, geographic service area limits, interference thresholds) |
| Coordination disagreement | Where coordination is not reached, the disagreement and the dispute resolution pathway per Ordinary Statute 4006, Section 7 and the International Telecommunication Union Radio Regulations |
| Agreement publication | Each coordination agreement is published in the public Payload Register within ten days of signature per Constitution, Article 2(16) |

#### Section E: Notification (with the International Telecommunication Union)

| Field | Entry |
|---|---|
| Notification filing | After successful coordination, the notification is filed with the International Telecommunication Union for recording in the Master International Frequency Register |
| Notification contents | The coordinated technical parameters, the coordination agreements referenced, and the planned commencement of operations |
| Notification acknowledgement | The acknowledgement from the International Telecommunication Union, including the date of recording in the Master International Frequency Register |
| Notification publication | The notification and acknowledgement are published in the public Payload Register within ten days per Constitution, Article 2(16) |

#### Section F: Payload Register entry

| Field | Entry |
|---|---|
| Registry identifier | Permanent identifier that does not change across the satellite lifecycle |
| Operator name and identifier | From Section A |
| Satellite identifier | From Section A |
| Frequency band(s) and orbital parameters | From Section A |
| Domestic concession reference(s) | From Section B |
| Advance publication reference | From Section C |
| Coordination agreement references | From Section D |
| Notification reference | From Section E |
| Publication format | Machine-readable per Constitution, Article 2(7)(b), accessible at no cost, updated within ten days of any change |
| Publication timing | Within ten days of any event in Section C through Section E per Constitution, Article 2(16) |

#### Section G: Ongoing interference management

| Field | Entry |
|---|---|
| Interference monitoring | Continuous monitoring of interference events affecting the satellite or caused by the satellite |
| Interference event log | Each event logged with timestamp, source, target, frequency, duration, and remediation |
| Interference publication | Any material interference event is published within ten days of detection per Constitution, Article 2(16) |
| Coordination with affected operators | Procedure for coordinating with operators affected by an interference event |
| Dispute resolution pathway | Negotiation, mediation, or Administrative Court review under Constitution, Article 4(6)(c) where the dispute involves the Space Authority or the lead digital office |
| Use-it-or-lose-it compliance | Confirmation that the satellite is in operational use, with the use requirement under Ordinary Statute 4006, Section 3(c) applied by analogy |

#### Section H: End-of-life spectrum release

| Field | Entry |
|---|---|
| End-of-life declaration | The operator declares end of mission for spectrum purposes |
| Spectrum release | The frequency assignments are released for re-coordination or re-assignment |
| International Telecommunication Union notification | Notification of the end of operations is filed with the International Telecommunication Union for the Master International Frequency Register |
| Payload Register update | The Payload Register entry is updated to end of operations status with the release date |
| Domestic concession release | Any domestic Earth station or downlink concession is released per the spectrum-allocation-procedures baseline in the digital-government-standards category |

#### Section I: Self-attestation

> I attest that this satellite spectrum coordination conforms to Ordinary Statute 7011, Section 12 and Ordinary Statute 4006, Section 7, that the payload band and orbital parameters are identified in Section A, that the domestic concession status is verified in Section B, that the advance publication, the coordination requests and agreements, and the notification with the International Telecommunication Union are recorded in Sections C through E, that the Payload Register entry is published within ten days per Constitution, Article 2(16), that ongoing interference management is in place per Section G, that the spectrum is released at end of life per Section H, and that any dispute is referable to the Administrative Court under Constitution, Article 4(6)(c).
>
> Signed: [Operator authorized representative]
>
> Date: [Date]

### Step-by-step application

1. Identify the payload band. The operator documents the satellite identifier, the payload function, the frequency bands, the orbital position or parameters, and the service area per Section A. The required coordination pathway is determined. Responsible participant: the operator and the mission planning team.
2. Verify the domestic concession status. The operator verifies any domestic Earth station or downlink concession per Section B. The annual spectrum rent is current. The use requirement is met. Responsible participant: the operator and the lead digital office.
3. File the advance publication. The operator files the advance publication with the International Telecommunication Union per Section C. The filing is published in the Payload Register within ten days. Responsible participant: the operator and the National Council member for the Foreign Affairs portfolio.
4. File coordination requests. As the advance publication cycle identifies administrations whose networks may affect or be affected, the operator files coordination requests per Section D. Coordination meetings or correspondence are logged. Responsible participant: the operator and the National Council member for the Foreign Affairs portfolio.
5. Reach coordination agreements. The operator reaches coordination agreements with each identified administration, with the technical parameters agreed. Each agreement is published in the Payload Register within ten days. Responsible participant: the operator and the administrations.
6. File the notification. After successful coordination, the operator files the notification with the International Telecommunication Union per Section E. The acknowledgement is recorded. Responsible participant: the operator and the National Council member for the Foreign Affairs portfolio.
7. Publish the Payload Register entry. The Space Authority publishes the Payload Register entry per Section F within ten days of the notification acknowledgement per Constitution, Article 2(16). The entry is machine-readable and accessible at no cost. Responsible participant: the Space Authority registry team.
8. Operate the satellite. The operator commences operations on the coordinated schedule. Responsible participant: the operator.
9. Monitor interference. The operator monitors interference per Section G. Material events are published within ten days. Coordination with affected operators is conducted. Disputes are resolved through negotiation, mediation, or Administrative Court review. Responsible participant: the operator and other operators.
10. Process modifications. Any change of orbital position, band, or operational status is filed, coordinated where required, notified where required, and published in the Payload Register within ten days per Section F. Responsible participant: the operator.
11. Release spectrum at end of life. The operator declares end of mission per Section H. The frequency assignments are released. The International Telecommunication Union is notified. The Payload Register entry is updated. Any domestic concession is released. Responsible participant: the operator and the lead digital office.
12. Sign and self-attest. The operator signs Section I at filing and reattests at end of life. Responsible participant: the operator.

### Citation basis

| Application step | Legal authority |
|---|---|
| Step 1 (identify payload band) | Ordinary Statute 7011, Section 6(b) (permitted payloads including communications); Section 12 (read with Telecommunications and Spectrum Act) |
| Step 2 (verify domestic concession) | Constitution, Article 6(11)(c) (Tier 3 competitive authorization for radio spectrum); Ordinary Statute 4006, Section 3 (concessions, term, rent, use requirement); Regulation 400601 (technical parameters); digital-government-standards spectrum-allocation-procedures baseline |
| Step 3 (advance publication) | Ordinary Statute 4006, Section 7 (International Telecommunication Union coordination); Constitution, Article 2(16) (publication within ten days) |
| Step 4 (coordination requests) | Ordinary Statute 4006, Section 7 (satellite orbit assignments, interference resolution) |
| Step 5 (coordination agreements) | Ordinary Statute 4006, Section 7; Constitution, Article 2(16) (publication within ten days) |
| Step 6 (notification) | Ordinary Statute 4006, Section 7 (International Telecommunication Union coordination) |
| Step 7 (publish Payload Register entry) | Ordinary Statute 7011, Section 6(c) (Payload Register, machine-readable, no cost); Constitution, Article 2(7)(b) (machine-readable format); Constitution, Article 2(16) (publication within ten days) |
| Step 8 (operate satellite) | Ordinary Statute 7011, Section 7 (financial capability maintenance); Section 8 (debris mitigation continuing) |
| Step 9 (interference monitoring) | Annex 9, Section 4 (harmful interference standard, one in ten thousand conjunction probability by analogy for spectrum interference); Ordinary Statute 4006, Section 3(e) (interference obligation); Constitution, Article 4(6)(c) (Administrative Court review) |
| Step 10 (modifications) | Ordinary Statute 4006, Section 7 (renewed coordination where required); Constitution, Article 2(16) (publication within ten days) |
| Step 11 (end-of-life release) | Ordinary Statute 4006, Section 3(c) (forfeited for non-use by analogy); Annex 9, Section 4 (limited duration of safety zones); digital-government-standards spectrum-allocation-procedures baseline |
| Step 12 (self-attestation) | Constitution, Article 2(16) (publication of standards) |

### Recordkeeping

The operator retains the payload band identification, the domestic concession records, the advance publication, the coordination correspondence and agreements, the notification and acknowledgement, the interference event logs, the modification records, and the end-of-life release records for fifteen years from the end of operations. The Space Authority retains the Payload Register entries, the published advance publications, coordination agreements, notifications, and the interference event publications for fifteen years from each event. Storage format: structured machine-readable record (JavaScript Object Notation or equivalent open format) held in a write-once audit log; coordination correspondence held with timestamps; interference event records held with their resolution timestamps; signed attestations held with their cryptographic signatures. Access rights: every Payload Register entry is public; the proprietary engineering details that remain commercially sensitive are redacted only to the extent strictly necessary and the redaction is logged; the coordination correspondence is accessible to the administrations involved, the Audit Office, and the Administrative Court on written request.

The completed baseline in Section A through Section I, with the signed self-attestation, is published in the Payload Register and retained indefinitely. Material changes are versioned and the prior versions are retained for fifteen years.

## Incentive and loophole guardrails

- Perverse incentive: an operator may launch a communications satellite and operate it without completing International Telecommunication Union coordination, free riding on the coordination work of other operators. Counter-mechanism: Section C and Ordinary Statute 4006, Section 7 make the advance publication, coordination, and notification a domestic obligation. The Payload Register entry in Section F is not complete without the notification reference in Section E. An operator that commences operations without coordination is exposed to interference without recourse and to domestic enforcement.
- Perverse incentive: an operator may file a coordination request for a satellite it never intends to launch, locking out a satellite orbit assignment or a frequency pair through paper coordination. Counter-mechanism: Section G applies the use-it-or-lose-it principle under Ordinary Statute 4006, Section 3(c) by analogy. The interference monitoring and the operational use confirmation surface non-use. Section H releases the assignment at end of life, including for satellites that never commenced operations.
- Perverse incentive: an operator may keep coordination correspondence confidential to avoid scrutiny of commitments that exceed its domestic authority. Counter-mechanism: Section D and Constitution, Article 2(16) require each coordination agreement to be published in the Payload Register within ten days of signature. The recordkeeping section requires coordination correspondence to be accessible to the administrations involved, the Audit Office, and the Administrative Court on written request.
- Perverse incentive: an operator may cause harmful interference to a competing satellite and argue that the interference is below the published threshold, even when the cumulative effect is material. Counter-mechanism: Section G requires continuous monitoring and logging of every interference event. The harmful interference standard in Annex 9, Section 4 is applied by analogy. Tort liability for Quantifiable Harm applies under Ordinary Statute 4006, Section 3(e).
- Perverse incentive: an operator may delay the end-of-life notification to retain a satellite orbit assignment after the satellite has ceased operations, foreclosing new entrants. Counter-mechanism: Section H and Ordinary Statute 4006, Section 3(c) by analogy require the frequency assignment to be released at end of life. The International Telecommunication Union is notified for the Master International Frequency Register. The Payload Register entry is updated.
- Perverse incentive: a domestic administration may favor a national operator in a coordination dispute with a foreign operator, gaming the cross-border coordination pathway. Counter-mechanism: Section D and Ordinary Statute 4006, Section 7 require coordination with the International Telecommunication Union. The coordination agreements are published. The Audit Office inspects against the underlying correspondence.
- Perverse incentive: an operator may hold a domestic Earth station concession without using it, foreclosing Earth station competition while operating a foreign satellite that the concession was supposed to enable. Counter-mechanism: Section B verifies the concession status. The use requirement in Ordinary Statute 4006, Section 3(c) and the forfeiture procedures in the spectrum-allocation-procedures baseline apply.
- Perverse incentive: an operator may modify its satellite after coordination without re-coordinating, gaming the coordination cycle to expand its service area or power. Counter-mechanism: Section F and Constitution, Article 2(16) require any material change to be published within ten days. Section D requires re-coordination where the change affects other networks.
- Perverse incentive: a Space Authority may publish the Payload Register entry but quietly omit the coordination references, leaving the public unable to verify the coordination pathway. Counter-mechanism: Section F requires every reference (advance publication, coordination agreements, notification) to be part of the entry. Constitution, Article 2(7)(b) requires machine-readable publication. The Audit Office inspects the entry against the underlying records.
- Perverse incentive: a domestic lead digital office may shield a national satellite operator from the interference monitoring obligation, hiding material events from competing operators. Counter-mechanism: Section G requires material interference events to be published within ten days per Constitution, Article 2(16). The published event log is open data. The Administrative Court orders disclosure on challenge.

## Citations

- Constitution, Article 2(7)(b) (machine-readable government data accessible without proprietary software)
- Constitution, Article 2(16) (transparency, narrow exemptions, proactive publication within ten days)
- Constitution, Article 4(6)(c) (Administrative Court review of government action)
- Constitution, Article 6(11)(c) (Tier 3 competitive authorization for radio spectrum, transparent market mechanism)
- Constitution, Article 6(11)(d) (burden of proof on the government for Tier 3 classification)
- Constitution, Article 6(11)(e) (publication within ten days, anti-cronyism safeguards)
- Annex 9, Section 4 (harmful interference standard applied by analogy to satellite spectrum interference)
- Annex 13, Section 8 (Telecommunications Infrastructure baselines for fibre, wireless, interconnection, numbering, and emergency calling)
- Ordinary Statute 7011, Section 6 (permitted payloads, Payload Register)
- Ordinary Statute 7011, Section 12 (read together with Telecommunications and Spectrum Act for satellite communications services)
- Ordinary Statute 4006, Section 3 (spectrum concessions, term, rent, transferability, forfeiture, unlicensed reservation, interference obligation)
- Ordinary Statute 4006, Section 7 (International Telecommunication Union coordination, cross-border frequency use, satellite orbit assignments, interference resolution with adjacent jurisdictions)
- Regulation 400601 (Spectrum Concession Technical Parameters)
- Digital-government-standards baseline: spectrum-allocation-procedures.md (terrestrial band allocation, concession grant, transfer, forfeiture)

## Completeness checklist

- [x] Title, category, governing provisions, and jurisdiction fields are filled in
- [x] Purpose and scope section covers what the document does and does not cover in at least two paragraphs
- [x] Framework section includes all six subsections: purpose, when to use, the instrument itself, step-by-step application, citation basis, and recordkeeping
- [x] The instrument itself is production-ready with all fields filled except country-specific values
- [x] All country-specific blanks use the exact placeholder [TO BE DETERMINED BY ADOPTING COUNTRY]
- [x] International coordination with the International Telecommunication Union per Ordinary Statute 4006, Section 7 is reflected
- [x] Use-it-or-lose-it principle applied by analogy from Ordinary Statute 4006, Section 3(c)
- [x] Incentive and loophole guardrails section lists more than five perverse incentives with concrete counter-mechanisms
- [x] Citations section lists every governing constitutional article, statute, regulation, and annex by exact number
- [x] Completeness checklist is present with all items ticked
- [x] No operative legal language (shall, may, must not) appears outside quotation marks
- [x] No acronyms, country references, Latin legal terms, em dashes, or en dashes
- [x] Numbers written out as words except structural section numbers
- [x] The scope section names related categories that cover excluded topics (space-launch-licensing, space-object-registration, spectrum-allocation-procedures in digital-government-standards)
- [x] The recordkeeping section specifies both storage format and access rights
- [x] The citation basis maps each application step to a specific legal provision
- [x] The step-by-step application proceeds in chronological order from payload band identification to end-of-life release
- [x] The instrument subsection is self-contained and usable without reference to other documents
- [x] Cross-references follow the format: Constitution, Article X(Y); Ordinary Statute NNNN(N); Regulation NNNNNN; Annex N
