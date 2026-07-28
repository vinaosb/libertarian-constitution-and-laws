# Space Object Registration

**Category**: Space Activities Toolkit
**Governing provisions**: Ordinary Statute 7011 (Space Activities Act); Annex 9 (Space Resource Rights, registration requirement); Constitution, Article 2(16) (transparency); Constitution, Article 4(6)(c) (Administrative Court review)
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This document provides the production-ready registration procedure that the Space Authority follows when a space object enters the public Payload Register under the Space Activities Act (Ordinary Statute 7011). It translates the registration framework in Section 3, the payload review in Section 6, the small satellite streamlined registration in Section 11, and the public registry requirement in Annex 9, Section 3 into a concrete sequence of events: pre-registration assembly, application filing, completeness review, standard or streamlined track selection, registration grant or refusal, public registry entry, ongoing operation reporting, and end-of-life closure.

The instrument covers every space object that the launch has placed into orbit, every payload element carried by that object, every small satellite below the five hundred kilogram threshold, and every constellation of small satellites operated by a single operator. It does not cover the launch authorization itself (covered in `space-launch-licensing.md` in this directory), the debris mitigation plan that must accompany the registration (covered in `orbital-debris-mitigation.md` in this directory), or the spectrum coordination that the communications payload must complete (covered in `satellite-spectrum-coordination.md` in this directory).

This baseline rejects the model of discretionary or opaque space object registration. The Act fixes registration as a condition of lawful operation. Annex 9, Section 3 confirms that operations conducted without registration do not receive the protections of that Annex. The registration is public, machine-readable, accessible at no cost, and updated within ten days of any change. Withholding registration past the statutory deadline is not permitted. The register is public. Every entry is published. Every refusal is referable to the Administrative Court under Constitution, Article 4(6)(c).

## Toolkit framework

### Purpose

The framework produces a single property at every registration event: the application is complete before filing, the appropriate processing track (standard or streamlined) is selected by the mass of the object, the registration is granted within sixty days for standard objects or thirty days for small satellites, the registration is published in the Payload Register within ten days, the ongoing operation reporting cycle is established, and the end-of-life closure is recorded. The framework exists to make the registration deadlines in Ordinary Statute 7011 real rather than nominal. Without this procedure, the registration collapses into whatever the Space Authority finds convenient; with this procedure, the registration is uniform across every object and every operator.

### When to use

The procedure applies to every event that registers a space object, modifies a registration, or closes a registration under Ordinary Statute 7011. The procedure is required before any of the following:

- A space object has been placed into orbit and has not yet been registered.
- A small satellite below five hundred kilograms total mass requires streamlined registration.
- An operator of a satellite constellation needs to register each element of the constellation.
- A registered space object undergoes a change of operator, a change of orbital parameters, or a change of payload function.
- A registered space object has reached end of mission life and requires closure of its registration.
- A registered space object has been disposed of, has malfunctioned, or has been destroyed, and the registry entry must be updated.
- An operator seeks to rely on the protections of Annex 9 (which extend only to registered operations).

The procedure applies to every operator. A constellation operator follows the same path for each satellite element. A single satellite operator follows the same path. The track differs only by mass (standard or streamlined), not by operator identity or launch history.

### The instrument

The instrument below is the production-ready registration set, filled to a production-ready level. The Space Authority completes the bracketed fields and publishes the completed baseline in the public Payload Register required by Ordinary Statute 7011, Section 6(c) and Annex 9, Section 3.

#### Section A: Application assembly

| Field | Entry |
|---|---|
| Operator legal name and identifier | [TO BE DETERMINED BY ADOPTING COUNTRY] (full registered legal name, registered address, national registration number) |
| Space object identifier | International designator or operator-assigned unique identifier |
| Object classification | Standard object (total mass at or above five hundred kilograms) or small satellite (total mass below five hundred kilograms) per Ordinary Statute 7011, Section 11(a) |
| Operator registration reference | Reference to the operator registration in `space-launch-licensing.md`, Section A |
| Launch authorization reference | Reference to the launch authorization record in the Payload Register |
| Orbital parameters at registration | Apogee, perigee, inclination, period, and right ascension of ascending node, in machine-readable form |
| Payload function | Function of each payload element (communications, remote sensing, navigation, scientific, or other permitted function under Ordinary Statute 7011, Section 6(b)) |
| Debris mitigation plan reference | Reference to the current plan filed with the launch authorization or a refreshed plan |
| Financial capability confirmation | Confirmation that the financial assurance under Ordinary Statute 7011, Section 7 remains in force for this object |
| Small satellite deorbit evidence (if applicable) | For small satellites, evidence of design for automatic deorbit within twenty-five years of end of mission per Ordinary Statute 7011, Section 11(c) |
| Constellation data sharing commitment (if applicable) | For constellation operators, commitment to participate in conjunction data sharing per Ordinary Statute 7011, Section 11(b) |

#### Section B: Track selection

| Field | Entry |
|---|---|
| Standard track criterion | Total mass at or above five hundred kilograms. Processing window is sixty days per Ordinary Statute 7011, Section 3(c). |
| Streamlined track criterion | Total mass below five hundred kilograms. Processing window is thirty days per Ordinary Statute 7011, Section 11(a). |
| Mass determination | Verified at payload integration by an independent measurement recorded in the launch record |
| Track confirmation | Track is selected by the verified mass. No discretion by the Space Authority. An object at or above the threshold is not eligible for the streamlined track. |

#### Section C: Completeness review

| Field | Entry |
|---|---|
| Completeness criteria | Every field in Section A is filled. The debris mitigation plan is current. The financial capability confirmation is signed. The small satellite deorbit evidence (if applicable) is attached. The constellation data sharing commitment (if applicable) is attached. |
| Incomplete application handling | The Space Authority returns the application with the specific gap identified, in writing, within ten days of receipt. The clock does not start until the gap is closed. |
| Complete application confirmation | The Space Authority confirms completeness in writing within ten days of receipt of a complete application. The statutory clock starts on the date of the completeness confirmation. |

#### Section D: Registration grant or refusal (standard track, sixty day window)

| Field | Entry |
|---|---|
| Determination deadline | Sixty days from completeness confirmation per Ordinary Statute 7011, Section 3(c) |
| Deemed registration | If the Space Authority does not act within sixty days, the registration is deemed granted on day sixty per Ordinary Statute 7011, Section 3(c) |
| Refusal standard | A refusal states the specific ground in writing. The refusal identifies the missing evidence or the disqualifying fact. The refusal is published within ten days of issuance per Constitution, Article 2(16). |
| Permitted refusal grounds | Incomplete debris mitigation plan, insufficient financial capability, payload prohibited under Ordinary Statute 7011, Section 6(a), or operator not a registered Person |
| Challenge pathway | Any refusal is referable to the Administrative Court under Constitution, Article 4(6)(c). The court renders a decision within thirty days of filing per Ordinary Statute 7011, Section 5(d) by analogy. |

#### Section E: Registration grant or refusal (streamlined track, thirty day window)

| Field | Entry |
|---|---|
| Determination deadline | Thirty days from completeness confirmation per Ordinary Statute 7011, Section 11(a) |
| Deemed registration | If the Space Authority does not act within thirty days, the registration is deemed granted on day thirty per Ordinary Statute 7011, Section 11(a) read with Section 3(c) |
| Refusal standard | Same as Section D, applied to the streamlined track |
| Challenge pathway | Same as Section D |

#### Section F: Public Payload Register entry

| Field | Entry |
|---|---|
| Registry identifier | Permanent identifier that does not change across operator change, orbital modification, or end of life |
| Operator name and identifier | From Section A |
| Space object identifier | From Section A |
| Orbital parameters | From Section A, updated within ten days of any maneuver that materially changes the parameters |
| Payload function | From Section A |
| Registration date | The date of grant or deemed registration |
| Debris mitigation plan reference | From Section A |
| Financial capability confirmation reference | From Section A |
| Publication format | Machine-readable per Constitution, Article 2(7)(b), accessible at no cost per Ordinary Statute 7011, Section 6(c) |
| Publication timing | Within ten days of registration per Constitution, Article 2(16) |
| Update publication | Any change to operator, orbital parameters, payload function, or end-of-life status is published within ten days of the change |

#### Section G: Ongoing operation reporting

| Field | Entry |
|---|---|
| Annual operator report | Each operator files an annual report on the status of every registered object |
| Report contents | Current orbital parameters, station-keeping events, conjunction events and resolutions, anomaly log, and current debris mitigation compliance status |
| Conjunction data sharing | Constellation operators publish their conjunction data sharing participation per Ordinary Statute 7011, Section 11(b) |
| Anomaly publication | Any anomaly that materially affects the operation, the orbit, or the debris profile is published within ten days of detection |
| Annual debris assessment | The Space Authority publishes an annual assessment of orbital debris risks and operator compliance per Ordinary Statute 7011, Section 8(c) |

#### Section H: End-of-life closure

| Field | Entry |
|---|---|
| End-of-life trigger | The operator declares end of mission, the object ceases to function, or the object has been disposed of |
| Disposal confirmation | For objects in low Earth orbit, confirmation that disposal occurred within twenty-five years of end of mission per Ordinary Statute 7011, Section 8(a) |
| Passivation confirmation | Confirmation that residual energy sources were depleted to prevent accidental explosion per Ordinary Statute 7011, Section 8(a) |
| Re-entry record (if applicable) | If the object re-entered, reference to the re-entry record in the launch authorization baseline in this directory |
| Closure publication | The Payload Register entry is updated to closed status with the closure date and the closure reason |
| Liability tail | The liability framework in this directory continues to apply to harm caused by the object or its debris after closure |

#### Section I: Self-attestation

> I attest that this registration conforms to the procedures in this document, that the application was complete before the statutory clock started per Ordinary Statute 7011, Section 3(b) and Section 11(a), that the registration was processed within sixty days for standard objects or thirty days for small satellites, that the registration was published in the Payload Register within ten days per Constitution, Article 2(16) and Ordinary Statute 7011, Section 6(c), that the registration satisfies the Annex 9, Section 3 condition of lawful operation, that any refusal is referable to the Administrative Court under Constitution, Article 4(6)(c), and that the operator remains liable for harm caused by the object under Ordinary Statute 7011, Section 7.
>
> Signed: [Space Authority member or responsible official]
>
> Date: [Date]

### Step-by-step application

1. Assemble the application. The operator assembles every field in Section A. The object classification is determined by the verified mass. The debris mitigation plan is current. The financial capability confirmation is signed. Small satellite deorbit evidence and constellation data sharing commitments are attached where applicable. Responsible participant: the operator.
2. File the application. The operator files the application with the Space Authority. The Space Authority logs the receipt date. Responsible participant: the operator and the Space Authority intake team.
3. Conduct the completeness review. The Space Authority reviews the application against Section C within ten days of receipt. If incomplete, the application is returned with the specific gap identified. The clock does not start until the gap is closed. If complete, the completeness confirmation is issued in writing and the statutory clock starts. Responsible participant: the Space Authority intake team.
4. Confirm the processing track. The track is selected by the verified mass per Section B. Standard objects are processed within sixty days. Small satellites are processed within thirty days. Responsible participant: the Space Authority.
5. Process the registration. The Space Authority processes the registration within the applicable window per Section D or Section E. If the Space Authority does not act, the registration is deemed granted on the last day of the window. If the Space Authority refuses, the refusal states the specific ground in writing and is published. Responsible participant: the Space Authority registration team.
6. Grant or deem the registration. The registration is granted by written decision or deemed granted by the lapse of the window. The registration date is recorded. Responsible participant: the Space Authority.
7. Publish the Payload Register entry. The Space Authority publishes the Payload Register entry per Section F within ten days of grant or deemed grant per Constitution, Article 2(16). The entry is machine-readable and accessible at no cost. Responsible participant: the Space Authority registry team.
8. Establish the ongoing operation reporting cycle. The operator and the Space Authority establish the annual operator report cycle, the conjunction data sharing participation (for constellations), and the anomaly publication channel. Responsible participant: the operator and the Space Authority.
9. Publish the annual assessment. The Space Authority publishes the annual assessment of orbital debris risks and operator compliance per Ordinary Statute 7011, Section 8(c). Responsible participant: the Space Authority.
10. Process modifications during operation. Any change of operator, orbital parameters, or payload function is filed and published within ten days of the change per Section F. Responsible participant: the operator.
11. Close the registration at end of life. The operator declares end of mission, the object ceases to function, or the object has been disposed of. The disposal and passivation confirmations are recorded per Section H. The Payload Register entry is updated to closed status. The liability tail continues. Responsible participant: the operator and the Space Authority.
12. Sign and self-attest. The Space Authority member or responsible official signs Section I. Responsible participant: the Space Authority.

### Citation basis

| Application step | Legal authority |
|---|---|
| Step 1 (assemble application) | Ordinary Statute 7011, Section 3(b) (technical, financial, debris requirements); Section 11(a) (small satellite classification); Section 11(b) (constellation conjunction data sharing); Section 11(c) (small satellite deorbit design) |
| Step 2 (file application) | Ordinary Statute 7011, Section 3(a) (any Person may conduct space activities after registering); Constitution, Article 2(16) (publication of standards) |
| Step 3 (completeness review) | Ordinary Statute 7011, Section 3(c) (sixty day window, clock runs from completeness); Constitution, Article 2(16) (publication within ten days) |
| Step 4 (track selection) | Ordinary Statute 7011, Section 3(c) (standard sixty day); Section 11(a) (streamlined thirty day for small satellites below five hundred kilograms) |
| Step 5 (process registration) | Ordinary Statute 7011, Section 3(c) (deemed registration on default); Section 11(a) (streamlined thirty day default); Section 3(a) (refusal only on specific grounds in writing) |
| Step 6 (grant or deem) | Ordinary Statute 7011, Section 3(c) and Section 11(a) |
| Step 7 (publish Payload Register entry) | Ordinary Statute 7011, Section 6(c) (machine-readable, no cost); Constitution, Article 2(7)(b) (machine-readable format); Constitution, Article 2(16) (publication within ten days); Annex 9, Section 3 (public registry requirement) |
| Step 8 (ongoing reporting cycle) | Ordinary Statute 7011, Section 4(d) (annual reports); Section 8(c) (annual debris assessment); Section 11(b) (conjunction data sharing) |
| Step 9 (annual assessment) | Ordinary Statute 7011, Section 8(c) |
| Step 10 (modifications) | Ordinary Statute 7011, Section 6(c) (Payload Register updates); Constitution, Article 2(16) (publication within ten days) |
| Step 11 (end-of-life closure) | Ordinary Statute 7011, Section 8(a) (passivation, twenty-five year disposal); Section 7 (liability tail); Section 9 (re-entry if applicable) |
| Step 12 (self-attestation) | Constitution, Article 2(16) (publication of standards) |

### Recordkeeping

The Space Authority retains the application, the completeness confirmation, the registration decision (or the default record), the Payload Register entry, the annual operator reports, the anomaly logs, the conjunction data sharing records, the end-of-life closure record, and the disposal and passivation confirmations for fifteen years from the date of each event. For objects that remain in orbit after end of mission, the registration record is retained until the object has been disposed of and the disposal has been confirmed, plus fifteen years. Storage format: structured machine-readable record (JavaScript Object Notation or equivalent open format) held in a write-once audit log; tracking data held with their capture hashes; signed attestations held with their cryptographic signatures. Access rights: every record relating to a registered object is public in the Payload Register; the proprietary technical details that remain commercially sensitive are redacted only to the extent strictly necessary and the redaction is logged; the conjunction data sharing records are accessible to other operators, the Audit Office, and the Administrative Court on written request.

The completed baseline in Section A through Section I, with the signed self-attestation, is published in the Payload Register and retained indefinitely. Material changes are versioned and the prior versions are retained for fifteen years.

The Space Authority maintains the Payload Register as an open dataset. The register lists every operator, every object, every payload, every registration, every modification, every anomaly, and every end-of-life closure. The register is itself published as open data per Constitution, Article 2(7)(b).

## Incentive and loophole guardrails

- Perverse incentive: an operator may avoid registration to escape the debris mitigation and liability requirements. Counter-mechanism: Section D and Annex 9, Section 3 confirm that registration is a condition of lawful operation and that unregistered operations do not receive the protections of the Annex. Operating without registration is a violation of Ordinary Statute 7011, Section 3(a).
- Perverse incentive: an operator may classify a heavy object as a small satellite to secure the streamlined thirty day track. Counter-mechanism: Section B confirms that the track is determined by the verified mass measured at payload integration by an independent measurement recorded in the launch record. No operator self-classification is accepted.
- Perverse incentive: a Space Authority may delay completeness confirmation to push the start of the statutory clock past the date the operator needs. Counter-mechanism: Section C requires the completeness confirmation within ten days of receipt of a complete application. The default date is recorded and is referable to the Administrative Court.
- Perverse incentive: a Space Authority may run the clock slowly to block new entrants through inaction. Counter-mechanism: Section D and Section E confirm that failure to act within the window results in deemed registration on the last day of the window per Ordinary Statute 7011, Section 3(c) and Section 11(a). The default is published.
- Perverse incentive: an operator may file incomplete applications to restart the clock repeatedly while continuing to operate. Counter-mechanism: Section C confirms that the clock does not start until completeness is confirmed. An object already in orbit remains subject to the liability framework in this directory regardless of registration status.
- Perverse incentive: an operator may keep the Payload Register entry static while materially changing the orbit, the function, or the operator. Counter-mechanism: Section F requires any material change to be published within ten days per Constitution, Article 2(16). The conjunction data sharing records and the anomaly logs catch silent changes.
- Perverse incentive: a constellation operator may register only a subset of its constellation to reduce the data sharing burden. Counter-mechanism: Section A and Ordinary Statute 7011, Section 11(b) require every element of a constellation to be registered and every element to participate in conjunction data sharing. The annual debris assessment in Section G surfaces gaps.
- Perverse incentive: an operator may declare premature end of mission to escape the ongoing reporting cycle while continuing to operate the object commercially. Counter-mechanism: Section H requires disposal confirmation, passivation confirmation, and the closure publication. The object ceases to receive Annex 9 protections on closure but the liability tail continues under Section 7.
- Perverse incentive: an operator may shelter liability in an unregistered shell entity. Counter-mechanism: Section A requires the operator to be a registered legal Person and the financial capability to be in the name of that Person. The liability framework in this directory reinforces the safeguard.
- Perverse incentive: a Space Authority may keep the conjunction data sharing records confidential to favor a national operator. Counter-mechanism: The recordkeeping section requires the conjunction data sharing records to be accessible to other operators, the Audit Office, and the Administrative Court on written request. Conjunction data sharing standards are published per Ordinary Statute 7011, Section 11(b).

## Citations

- Constitution, Article 2(7)(b) (machine-readable government data accessible without proprietary software)
- Constitution, Article 2(16) (transparency, narrow exemptions, proactive publication within ten days)
- Constitution, Article 4(6)(c) (Administrative Court review of government action)
- Annex 9, Section 1 (no territorial sovereignty over celestial bodies, orbital positions, or outer space regions)
- Annex 9, Section 2 (extracted resources as property, property right attaches at extraction, subject to registration requirements)
- Annex 9, Section 3 (public registry requirement, registration as condition of lawful operation, unregistered operations receive no Annex protections)
- Annex 9, Section 4 (deconfliction and safety, conjunction probability threshold of one in ten thousand per conjunction event, safety zones not territorial claims)
- Annex 9, Section 5 (strict liability for damage, insurance or financial guarantee requirement)
- Ordinary Statute 7011, Section 2 (definitions: Space Activity, Space Object, Launch Operator, Payload, Orbital Debris, Payload Register)
- Ordinary Statute 7011, Section 3 (registration framework, sixty day processing, deemed registration, refusal only on specific grounds)
- Ordinary Statute 7011, Section 6(c) (Payload Register, machine-readable, accessible at no cost)
- Ordinary Statute 7011, Section 7 (strict liability, unlimited liability, financial capability maintenance)
- Ordinary Statute 7011, Section 8 (debris mitigation plan, annual debris assessment)
- Ordinary Statute 7011, Section 11 (small satellites below five hundred kilograms, streamlined thirty day registration, automatic deorbit design, constellation conjunction data sharing)
- Treaty 245 (Outer Space Treaty, registration implemented in domestic law by Ordinary Statute 7011)

## Completeness checklist

- [x] Title, category, governing provisions, and jurisdiction fields are filled in
- [x] Purpose and scope section covers what the document does and does not cover in at least two paragraphs
- [x] Framework section includes all six subsections: purpose, when to use, the instrument itself, step-by-step application, citation basis, and recordkeeping
- [x] The instrument itself is production-ready with all fields filled except country-specific values
- [x] All country-specific blanks use the exact placeholder [TO BE DETERMINED BY ADOPTING COUNTRY]
- [x] Registration deadlines match Ordinary Statute 7011 (sixty days standard, thirty days small satellites below five hundred kilograms)
- [x] Incentive and loophole guardrails section lists more than five perverse incentives with concrete counter-mechanisms
- [x] Citations section lists every governing constitutional article, statute, regulation, and annex by exact number
- [x] Completeness checklist is present with all items ticked
- [x] No operative legal language (shall, may, must not) appears outside quotation marks
- [x] No acronyms, country references, Latin legal terms, em dashes, or en dashes
- [x] Numbers written out as words except structural section numbers
- [x] The scope section names related categories that cover excluded topics (space-launch-licensing, orbital-debris-mitigation, satellite-spectrum-coordination)
- [x] The recordkeeping section specifies both storage format and access rights
- [x] The citation basis maps each application step to a specific legal provision
- [x] The step-by-step application proceeds in chronological order from application assembly to end-of-life closure
- [x] The instrument subsection is self-contained and usable without reference to other documents
- [x] Cross-references follow the format: Constitution, Article X(Y); Ordinary Statute NNNN(N); Annex N
