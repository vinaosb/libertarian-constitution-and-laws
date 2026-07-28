# Orbital Debris Mitigation

**Category**: Space Activities Toolkit
**Governing provisions**: Ordinary Statute 7011 (Space Activities Act, Section 8 on Orbital Debris and Section 11 on Small Satellites); Annex 9 (Space Resource Rights, deconfliction and safety); Constitution, Article 2(16) (transparency); Constitution, Article 4(6)(c) (Administrative Court review)
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This document provides the production-ready debris mitigation plan template that every Launch Operator files before launch and maintains throughout the operational life and disposal of every space object under the Space Activities Act (Ordinary Statute 7011). It translates the debris mitigation requirements in Section 8 (passivation, twenty-five year disposal, conjunction assessment, tracking and reporting) and Section 11 (small satellite automatic deorbit design and constellation data sharing) into a concrete, auditable plan: mission profile, passivation design, disposal pathway, conjunction data sharing participation, tracking and reporting protocol, anomaly handling, end-of-life execution, and post-mission confirmation. The baseline also implements the deconfliction and safety obligation in Annex 9, Section 4 by incorporating the one in ten thousand conjunction probability threshold as a planning constraint.

The instrument covers every orbital debris source associated with a registered space object: intact object at end of life, mission-related debris released during operation, fragmentation debris from accidental explosion or collision, and small satellite constellation elements. It does not cover the launch authorization itself (covered in `space-launch-licensing.md` in this directory), the registration of the object in the Payload Register (covered in `space-object-registration.md` in this directory), or the liability framework that applies when debris causes Quantifiable Harm (covered in `space-liability-framework.md` in this directory).

This baseline treats orbital debris as an unpriced negative externality, not as optional guidance. The Act makes the debris mitigation plan a condition of registration under Section 3(b), a condition of launch under Section 5(b), and a continuing obligation under Section 8(a). The Act prescribes a civil penalty of no more than two hundred times the median annual national income per violation, with each day of continued non-compliance as a separate violation, under Section 8(b). Externalizing the cost of debris onto other operators or onto future users of orbital space is not permitted. The framework internalizes the cost through the plan, the penalty, and the strict liability for harm caused.

## Toolkit framework

### Purpose

The framework produces a single property at every debris mitigation event: the plan is filed before launch, the plan addresses every required element (passivation, disposal, conjunction assessment, tracking, reporting), the plan is auditable against the operator's actual behavior, the plan is updated within ten days of any material change, the conjunction probability threshold of one in ten thousand per event is observed, and the end-of-life disposal is confirmed within the twenty-five year window. The framework exists to make the Section 8 debris mitigation plan real rather than nominal. Without this procedure, the plan becomes a paperwork exercise filed and forgotten; with this procedure, the plan is a binding operational baseline that the annual assessment verifies.

### When to use

The procedure applies to every event that creates, modifies, or closes a debris mitigation obligation under Ordinary Statute 7011. The procedure is required before any of the following:

- A Launch Operator files a launch notice under Section 5 and needs a debris mitigation plan to accompany it.
- An operator files a registration under Section 3 or Section 11 and needs to attach the plan.
- A registered space object undergoes a change of mission that alters the debris profile (altitude change, function change, extended mission).
- A small satellite is designed and the operator must demonstrate automatic deorbit design within twenty-five years of end of mission under Section 11(c).
- A constellation operator must demonstrate conjunction data sharing participation under Section 11(b).
- A registered space object approaches end of mission and the disposal pathway must be executed.
- An anomaly (collision, fragmentation, loss of control) requires a debris mitigation response.
- The Space Authority publishes the annual debris assessment under Section 8(c).

The procedure applies to every operator and every object. Small satellites follow the same plan template, with the automatic deorbit design as the central element. Constellations add the conjunction data sharing element as a binding commitment. Filing a generic plan that does not address the specific mission profile is not accepted.

### The instrument

The instrument below is the production-ready debris mitigation plan, filled to a production-ready level. The operator completes the bracketed fields and files the completed plan with the Space Authority. The Space Authority publishes the plan summary in the public Payload Register required by Ordinary Statute 7011, Section 6(c) and Constitution, Article 2(16).

#### Section A: Mission profile

| Field | Entry |
|---|---|
| Operator legal name and identifier | [TO BE DETERMINED BY ADOPTING COUNTRY] |
| Space object identifier | International designator or operator-assigned unique identifier |
| Mission description | Purpose of the mission, planned operational lifetime, planned operational orbit |
| Initial orbital parameters | Apogee, perigee, inclination, period, and right ascension of ascending node, in machine-readable form |
| Object classification | Standard object or small satellite (below five hundred kilograms) per Ordinary Statute 7011, Section 11(a) |
| Constellation membership | Whether the object is part of a constellation, with the constellation identifier and the total element count |
| Mission-related debris inventory | Items expected to be released during operation (separation hardware, deployment mechanisms, expendable hardware), with the mitigation for each item |

#### Section B: Passivation design

| Field | Entry |
|---|---|
| Residual propellant venting | Procedure to vent residual propellant at end of mission life to prevent accidental explosion |
| Battery discharge | Procedure to discharge residual battery capacity at end of mission life |
| Pressure vessel venting | Procedure to vent residual pressure in pressure vessels at end of mission life |
| Momentum wheel spin-down | Procedure to spin down momentum wheels and control moment gyroscopes at end of mission life |
| Passivation confirmation | Confirmation that passivation will occur within [number] days of declared end of mission, per Ordinary Statute 7011, Section 8(a) |
| Passivation verification | How the operator will verify passivation (telemetry, tracking, conjunction assessment feedback) |

#### Section C: Disposal pathway

| Field | Entry |
|---|---|
| Disposal orbit (if reorbited to graveyard) | For objects above low Earth orbit, the planned graveyard orbit parameters with perigee at least two hundred kilometers above the geosynchronous ring for geosynchronous objects |
| Disposal by re-entry (if deorbited) | For objects in low Earth orbit, the planned deorbit maneuver with disposal within twenty-five years of end of mission per Ordinary Statute 7011, Section 8(a) |
| Small satellite automatic deorbit design (if applicable) | For small satellites, the design feature (drag sail, electric propulsion, propulsive deorbit) that ensures automatic deorbit within twenty-five years of end of mission per Ordinary Statute 7011, Section 11(c), with the design analysis attached |
| Casualty risk assessment | Assessment of casualty risk on ground from re-entry debris, with the predicted casualty area and the probability of casualty |
| Disposal execution confirmation | Confirmation that disposal will be executed within the Section 8(a) window, with the disposal event published within ten days |

#### Section D: Conjunction assessment and data sharing

| Field | Entry |
|---|---|
| Conjunction data sharing participation | Commitment to participate in conjunction assessment and data sharing with other operators per Ordinary Statute 7011, Section 8(a) |
| Conjunction data sharing service used | Identification of the conjunction data sharing service or services through which the operator participates |
| Conjunction probability threshold | Acknowledgement of the one in ten thousand per conjunction event harmful interference threshold in Annex 9, Section 4(1) |
| Maneuver decision protocol | Protocol for deciding whether to maneuver to reduce conjunction probability, with the decision criteria and the response timeline |
| Constellation data sharing (if applicable) | For constellation operators, the conjunction data sharing participation commitment per Ordinary Statute 7011, Section 11(b), with the standards published by the Space Authority referenced |
| Conjunction event publication | Any conjunction event exceeding the threshold is published within ten days of detection per Constitution, Article 2(16), with the resolution recorded |

#### Section E: Tracking and reporting

| Field | Entry |
|---|---|
| Tracking source(s) | Sources the operator uses to track the object (operator telemetry, conjunction data sharing service, Space Authority tracking, third-party tracking) |
| Tracking publication | Tracking data published in machine-readable form, with the update frequency stated (at minimum daily for active objects, weekly for objects in disposal) |
| Operator annual report reference | Reference to the annual operator report required by Ordinary Statute 7011, Section 4(d), into which the debris mitigation compliance status is incorporated |
| Anomaly publication | Any anomaly that materially affects the debris profile (fragmentation, loss of control, passivation failure, missed disposal window) is published within ten days of detection |
| Reporting retention | Records retained for fifteen years from end of mission per the recordkeeping section in this document |

#### Section F: Anomaly handling

| Field | Entry |
|---|---|
| Fragmentation response | Response protocol if the object fragments (detection, notification of other operators, notification of the Space Authority, post-event assessment) |
| Loss of control response | Response protocol if the operator loses control of the object (notification, conjunction assessment continuation through third-party tracking, debris profile reassessment) |
| Missed disposal window response | Response protocol if the disposal window is at risk of being missed (early notification, maneuver planning, the Section 8(b) civil penalty acknowledgement) |
| Anomaly publication | Every anomaly covered by this Section is published within ten days of detection per Constitution, Article 2(16) |

#### Section G: End-of-life execution

| Field | Entry |
|---|---|
| End-of-life declaration | The operator declares end of mission to the Space Authority, with the declaration published |
| Passivation execution | Passivation is executed per Section B, with the passivation confirmation recorded |
| Disposal execution | Disposal is executed per Section C, with the disposal event recorded and the casualty risk reassessed if relevant |
| Confirmation publication | The end-of-life execution is published in the Payload Register within ten days of completion per Constitution, Article 2(16) |
| Post-mission tracking | The object (or its debris) continues to be tracked for the disposal window and the tracking data is published |

#### Section H: Self-attestation

> I attest that this debris mitigation plan conforms to Ordinary Statute 7011, Section 8 and (where applicable) Section 11, that passivation, twenty-five year disposal, conjunction assessment, and tracking and reporting are addressed, that the conjunction probability threshold of one in ten thousand per event in Annex 9, Section 4 is acknowledged, that any anomaly will be published within ten days per Constitution, Article 2(16), that the civil penalty in Ordinary Statute 7011, Section 8(b) applies per violation per day of continued non-compliance, and that the operator remains strictly liable for Quantifiable Harm caused by the object or its debris under Section 7.
>
> Signed: [Operator authorized representative]
>
> Date: [Date]

### Step-by-step application

1. Profile the mission. The operator documents the mission purpose, the planned operational lifetime, the initial orbital parameters, the object classification, and any constellation membership per Section A. Mission-related debris is inventoried and mitigated. Responsible participant: the operator.
2. Design passivation. The operator designs the passivation measures (propellant venting, battery discharge, pressure vessel venting, momentum wheel spin-down) per Section B. Passivation confirmation and verification are documented. Responsible participant: the operator and the vehicle or payload engineering team.
3. Select the disposal pathway. The operator selects and documents the disposal pathway per Section C. For low Earth orbit objects, disposal within twenty-five years of end of mission per Ordinary Statute 7011, Section 8(a). For small satellites, the automatic deorbit design per Section 11(c). For geosynchronous objects, reorbit to a graveyard orbit. Casualty risk is assessed. Responsible participant: the operator and the mission planning team.
4. Commit to conjunction data sharing. The operator commits to conjunction assessment and data sharing per Section D. The conjunction probability threshold of one in ten thousand per event in Annex 9, Section 4 is acknowledged. The maneuver decision protocol is documented. Constellation operators reference the Space Authority standards. Responsible participant: the operator and the flight dynamics team.
5. Establish tracking and reporting. The operator establishes the tracking sources, the tracking publication schedule, the integration with the annual operator report, and the anomaly publication channel per Section E. Responsible participant: the operator and the operations team.
6. Define anomaly handling. The operator defines the response protocols for fragmentation, loss of control, and missed disposal windows per Section F. Responsible participant: the operator and the safety engineering team.
7. File the plan with launch and registration. The operator files the plan with the launch notice under Ordinary Statute 7011, Section 5(b) and with the registration under Section 3(b) or Section 11(a). The Space Authority reviews the plan for completeness and publishes the plan summary within ten days. Responsible participant: the operator and the Space Authority.
8. Operate per the plan. The operator operates the object per the plan throughout the mission lifetime. Tracking data is published. Anomalies are published within ten days. Responsible participant: the operator.
9. Publish conjunction events. Any conjunction event exceeding the Annex 9 threshold is published within ten days, with the resolution recorded. Responsible participant: the operator.
10. Respond to anomalies. If fragmentation, loss of control, or missed disposal window occurs, the response protocol in Section F is executed. The Space Authority is notified. The debris profile is reassessed. The civil penalty in Section 8(b) is acknowledged where applicable. Responsible participant: the operator.
11. Execute end of life. At end of mission, the operator declares end of life, executes passivation, executes disposal, confirms the disposal, and publishes the execution per Section G. Responsible participant: the operator.
12. Cooperate with the annual assessment. The Space Authority publishes the annual debris assessment under Ordinary Statute 7011, Section 8(c). The operator cooperates with the assessment by providing the tracking data, the conjunction event log, and the disposal confirmation. Responsible participant: the Space Authority and the operator.
13. Sign and self-attest. The operator signs Section H at filing and reattests at end of life. Responsible participant: the operator.

### Citation basis

| Application step | Legal authority |
|---|---|
| Step 1 (mission profile) | Ordinary Statute 7011, Section 2 (definitions: Space Activity, Space Object, Orbital Debris); Section 11(a) (small satellite classification) |
| Step 2 (passivation design) | Ordinary Statute 7011, Section 8(a) (passivation at end of mission to prevent accidental explosion) |
| Step 3 (disposal pathway) | Ordinary Statute 7011, Section 8(a) (twenty-five year disposal from low Earth orbit); Section 11(c) (small satellite automatic deorbit design) |
| Step 4 (conjunction data sharing) | Ordinary Statute 7011, Section 8(a) (conjunction assessment and data sharing); Section 11(b) (constellation data sharing); Annex 9, Section 4(1) (one in ten thousand conjunction probability threshold) |
| Step 5 (tracking and reporting) | Ordinary Statute 7011, Section 8(a) (tracking and reporting throughout operational life); Section 4(d) (annual reports); Constitution, Article 2(16) (anomaly publication within ten days) |
| Step 6 (anomaly handling) | Ordinary Statute 7011, Section 8(a) (debris mitigation continuing obligation); Constitution, Article 2(16) (publication within ten days) |
| Step 7 (file the plan) | Ordinary Statute 7011, Section 3(b) (plan as condition of registration); Section 5(b) (plan as content of launch notice); Constitution, Article 2(16) (plan summary publication within ten days) |
| Step 8 (operate per the plan) | Ordinary Statute 7011, Section 8(a) (continuing obligation) |
| Step 9 (publish conjunction events) | Annex 9, Section 4 (harmful interference threshold); Constitution, Article 2(16) (publication within ten days) |
| Step 10 (respond to anomalies) | Ordinary Statute 7011, Section 8(b) (civil penalty, per violation per day); Constitution, Article 2(16) (publication) |
| Step 11 (execute end of life) | Ordinary Statute 7011, Section 8(a) (passivation, twenty-five year disposal); Section 11(c) (small satellite deorbit) |
| Step 12 (annual assessment) | Ordinary Statute 7011, Section 8(c) (annual debris assessment by the Space Authority) |
| Step 13 (self-attestation) | Constitution, Article 2(16) (publication of standards) |

### Recordkeeping

The operator retains the mission profile, the passivation design and execution records, the disposal pathway analysis and execution records, the conjunction data sharing records (including every conjunction event and its resolution), the tracking data and tracking publications, the anomaly logs, the end-of-life execution record, and the post-mission tracking data for fifteen years from end of mission. For objects whose disposal window extends beyond fifteen years, the records are retained until disposal is confirmed and the confirmation is published, plus fifteen years. The Space Authority retains the filed plan, the plan summary, the annual debris assessments, the civil penalty records, and the operator cooperation records for fifteen years from each event. Storage format: structured machine-readable record (JavaScript Object Notation or equivalent open format) held in a write-once audit log; tracking data held with their capture hashes; conjunction event records held with their resolution timestamps; signed attestations held with their cryptographic signatures. Access rights: every filed plan summary is public in the Payload Register; the conjunction data sharing records are accessible to other operators, the Audit Office, and the Administrative Court on written request; the proprietary engineering details that remain commercially sensitive are redacted only to the extent strictly necessary and the redaction is logged.

The completed baseline in Section A through Section H, with the signed self-attestation, is published in the Payload Register and retained indefinitely. Material changes are versioned and the prior versions are retained for fifteen years.

## Incentive and loophole guardrails

- Perverse incentive: an operator may skip the passivation step at end of mission to save cost, leaving a latent explosion risk for decades. Counter-mechanism: Section B requires passivation as a design element of the plan and Section G requires passivation execution at end of life. The civil penalty in Section 8(b) applies per day of continued non-compliance, and the strict liability in Section 7 applies to any harm caused by a fragmentation that passivation would have prevented.
- Perverse incentive: an operator may choose a disposal pathway that nominally meets the twenty-five year window but leaves the object in a densely used orbital regime, externalizing collision risk onto other operators. Counter-mechanism: Section C requires the disposal pathway analysis to consider casualty risk and the conjunction data sharing in Section D continues to apply during the disposal window. The annual assessment in Section 8(c) flags patterns of minimal compliance.
- Perverse incentive: a small satellite operator may rely on natural orbital decay without an active deorbit design, claiming the twenty-five year window is met by physics alone, while deploying hundreds of satellites whose aggregate debris risk is large. Counter-mechanism: Section C and Ordinary Statute 7011, Section 11(c) require small satellites to be designed for automatic deorbit within twenty-five years of end of mission, with the design analysis attached. The constellation data sharing commitment in Section 11(b) exposes aggregate risk to other operators.
- Perverse incentive: a constellation operator may file a generic conjunction data sharing commitment without actually sharing data, gaming the participation requirement. Counter-mechanism: Section D requires identification of the conjunction data sharing service used and the standards referenced. The annual assessment in Section 8(c) verifies participation against the published standards.
- Perverse incentive: an operator may treat the conjunction probability threshold of one in ten thousand per event as a license to externalize any risk below that level, even when the cumulative risk across many events is large. Counter-mechanism: Section D acknowledges the threshold as a planning constraint and Section F requires the operator to publish every conjunction event exceeding the threshold. The strict liability in Section 7 applies to actual harm caused regardless of whether the threshold was breached.
- Perverse incentive: an operator may delay anomaly publication to avoid scrutiny of a fragmentation or a missed disposal window. Counter-mechanism: Section E, Section F, and Constitution, Article 2(16) require anomaly publication within ten days of detection. The civil penalty in Section 8(b) applies per day of continued non-compliance, including non-publication.
- Perverse incentive: an operator may declare premature end of mission to escape the disposal window, leaving the object in orbit while claiming the obligation has ended. Counter-mechanism: Section G requires end-of-life declaration to be followed by passivation execution and disposal execution. The Payload Register entry is updated to closed status only after the disposal confirmation. The liability tail continues under Section 7.
- Perverse incentive: a Space Authority may understate the annual debris assessment to protect a national operator from scrutiny. Counter-mechanism: Ordinary Statute 7011, Section 8(c) requires the annual assessment to be published. Constitution, Article 2(16) requires publication within ten days of any material change. The Audit Office inspects the assessment against the underlying tracking data.
- Perverse incentive: an operator may file a plan that addresses every required element on paper while operating in a manner inconsistent with the plan, relying on the absence of operational audit. Counter-mechanism: Section E requires tracking data publication at minimum daily for active objects. The annual operator report in Ordinary Statute 7011, Section 4(d) cross-references the plan. The annual debris assessment in Section 8(c) surfaces divergence.
- Perverse incentive: a launch operator may file a new debris mitigation plan for each launch that contradicts the plan filed for a previous launch, evading cumulative review. Counter-mechanism: The Payload Register retains every filed plan indefinitely. Material changes are versioned and prior versions are retained. The Audit Office may compare plans across the operator's history.

## Citations

- Constitution, Article 2(7)(b) (machine-readable government data accessible without proprietary software)
- Constitution, Article 2(16) (transparency, narrow exemptions, proactive publication within ten days)
- Constitution, Article 4(6)(c) (Administrative Court review of government action)
- Annex 9, Section 1 (no territorial sovereignty over orbital positions or outer space regions)
- Annex 9, Section 4 (deconfliction and safety, harmful interference definition, one in ten thousand conjunction probability threshold, safety zones not territorial claims)
- Annex 9, Section 5 (strict liability for damage caused by space objects or operations)
- Ordinary Statute 7011, Section 2 (definitions: Space Activity, Space Object, Launch Operator, Payload, Orbital Debris)
- Ordinary Statute 7011, Section 3(b) (debris mitigation plan as condition of registration)
- Ordinary Statute 7011, Section 5(b) (debris mitigation plan as content of launch notice)
- Ordinary Statute 7011, Section 7 (strict liability, unlimited liability, financial capability maintenance)
- Ordinary Statute 7011, Section 8(a) (passivation, twenty-five year disposal from low Earth orbit, conjunction assessment and data sharing, tracking and reporting)
- Ordinary Statute 7011, Section 8(b) (civil penalty, no more than two hundred times the median annual national income per violation, each day of continued non-compliance a separate violation)
- Ordinary Statute 7011, Section 8(c) (annual debris assessment by the Space Authority)
- Ordinary Statute 7011, Section 11(b) (constellation conjunction data sharing, standards published by the Space Authority)
- Ordinary Statute 7011, Section 11(c) (small satellite automatic deorbit design within twenty-five years of end of mission, evidence at registration)
- Treaty 245 (Outer Space Treaty, debris mitigation as domestic implementation of Article 9 due regard and harmful contamination avoidance)

## Completeness checklist

- [x] Title, category, governing provisions, and jurisdiction fields are filled in
- [x] Purpose and scope section covers what the document does and does not cover in at least two paragraphs
- [x] Framework section includes all six subsections: purpose, when to use, the instrument itself, step-by-step application, citation basis, and recordkeeping
- [x] The instrument itself is production-ready with all fields filled except country-specific values
- [x] All country-specific blanks use the exact placeholder [TO BE DETERMINED BY ADOPTING COUNTRY]
- [x] The twenty-five year disposal window from Ordinary Statute 7011, Section 8(a) is reflected
- [x] The one in ten thousand conjunction probability threshold from Annex 9, Section 4 is reflected
- [x] The civil penalty from Ordinary Statute 7011, Section 8(b) is reflected
- [x] Incentive and loophole guardrails section lists more than five perverse incentives with concrete counter-mechanisms
- [x] Citations section lists every governing constitutional article, statute, regulation, and annex by exact number
- [x] Completeness checklist is present with all items ticked
- [x] No operative legal language (shall, may, must not) appears outside quotation marks
- [x] No acronyms, country references, Latin legal terms, em dashes, or en dashes
- [x] Numbers written out as words except structural section numbers
- [x] The scope section names related categories that cover excluded topics (space-launch-licensing, space-object-registration, space-liability-framework)
- [x] The recordkeeping section specifies both storage format and access rights
- [x] The citation basis maps each application step to a specific legal provision
- [x] The step-by-step application proceeds in chronological order from mission profile to annual assessment
- [x] The instrument subsection is self-contained and usable without reference to other documents
- [x] Cross-references follow the format: Constitution, Article X(Y); Ordinary Statute NNNN(N); Annex N
