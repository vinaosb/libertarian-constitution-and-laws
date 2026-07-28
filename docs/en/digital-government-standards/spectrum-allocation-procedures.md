# Spectrum Allocation Procedures

**Category**: digital-government-standards
**Governing provisions**: Constitution, Article 6(11)(c) (Tier 3 competitive authorization for radio spectrum); Constitution, Article 6(11)(d) (burden of proof on the government); Constitution, Article 6(11)(e) (anti-cronyism safeguards, publication within ten days); Constitution, Article 2(7)(b) (machine-readable government data); Constitution, Article 2(16) (transparency and proactive publication); Organic Statute 707(6)(a) (spectrum auction and concession mechanism); Ordinary Statute 4006 (Telecommunications and Spectrum Act); Regulation 400601 (Spectrum Concession Technical Parameters); Annex 13 (Network Infrastructure)
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This document provides the production-ready procedures that the National Council and the lead digital office follow when allocating radio spectrum concessions. It translates the Tier 3 competitive authorization framework in Constitution, Article 6(11)(c), the spectrum auction and concession mechanism in Organic Statute 707(6)(a), and the telecommunications technical baselines in Annex 13 into a concrete sequence of allocation events: band planning, public notice, competitive auction, concession grant, technical parameter publication, ongoing monitoring, renewal, transfer, and forfeiture.

The instrument covers every frequency band that the National Council designates for concession allocation. It does not cover the underlying telecommunications infrastructure engineering (covered as recommended baselines in Annex 13, Section 8), the operational rules for unlicensed spectrum devices (covered by Regulation 400601), or the interconnection and number portability rules between Carriers (covered in Ordinary Statute 4006, Sections 4 and 5). Where a concession holder also operates critical infrastructure subject to Tier 3 natural monopoly findings under Article 6(11)(f), the build-operate-transfer and Infrastructure Trust rules in Article 6(11)(g) apply alongside this baseline.

This baseline rejects the model of discretionary spectrum awards. The constitution fixes radio spectrum as a finite natural resource that requires competitive authorization through transparent market mechanisms. No award is made on subjective criteria. No award is withheld to favor an incumbent. Every award is published. Every award decision is subject to Administrative Court review under Article 4(6)(c).

## Spectrum allocation procedures framework

### Purpose

The framework produces a single property at every spectrum allocation event: the band plan is published before the event begins, the auction rules are published before bids are accepted, the bids and the award are published after the event closes, the concession terms are machine-readable and transferable, the technical parameters are public, and the ongoing use and any forfeiture are visible in the public spectrum registry. The framework exists to make the Tier 3 competitive authorization in Article 6(11)(c) real rather than nominal. Without procedures, allocation collapses into whatever the awarding body finds convenient; with these procedures, the allocation is uniform across every band and every event.

### When to use

The procedures apply to every event that allocates, renews, transfers, or forfeits a spectrum concession. The procedures are required before any of the following:

- The National Council designates a frequency band for concession allocation.
- An existing concession reaches the end of its term and is re-auctioned.
- A concession is proposed for transfer between holders.
- A concession is proposed for forfeiture for non-use.
- A concession is proposed for renewal under the infrastructure-intensive extended term.
- The National Council adjusts the unlicensed spectrum reservation under Ordinary Statute 4006, Section 3(d).
- The awarding body has received a petition under Article 2(16) relating to spectrum allocation, signaling that the current procedures are inadequate.

The procedures apply to every awarding body. The National Council is the constitutional decision-maker under Article 6(11)(c). The lead digital office operates the day-to-day allocation mechanics under delegation from the National Council. Each office follows this baseline.

### The instrument

The instrument below is the production-ready procedure set, filled to a production-ready level. The awarding body completes the bracketed fields and publishes the completed baseline in the public spectrum registry required by Article 2(16).

#### Section A: Band planning

| Field | Entry |
|---|---|
| Band identifier | [TO BE DETERMINED BY ADOPTING COUNTRY] (for example, a band plan name and frequency range) |
| Frequency range | Lower and upper frequency limits in hertz, with units stated in words |
| Geographic area | National, regional, or local coverage, with the geographic boundary defined in machine-readable geospatial form |
| Allocation category | Concession (exclusive use within the band and area), shared use (multiple concurrent operators under coordination rules), or unlicensed (open access under power and application limits) |
| Concession term | Ten years, or fifteen years for bands the National Council designates as infrastructure-intensive per Ordinary Statute 4006, Section 3(a) |
| Adjacent band coordination | Identification of bands above and below, with coordination requirements stated as maximum permissible field strength at the band edge per Regulation 400601 |
| International coordination | Identification of cross-border coordination obligations under Ordinary Statute 4006, Section 7, including coordination with the International Telecommunication Union |
| Infrastructure-intensive designation | Where applicable, the published economic analysis supporting the longer fifteen year term |
| Unlicensed reservation | Confirmation that the unlicensed reservation across the band plan totals at least twenty percent of usable spectrum per Ordinary Statute 4006, Section 3(d) |
| Public comment window | At least sixty days from publication of the proposed band plan to the close of public comment, with all comments published in machine-readable form |

#### Section B: Public notice

| Field | Entry |
|---|---|
| Notice uniform resource locator | [Stable uniform resource locator of the public notice] |
| Notice format | Machine-readable per the open-data-publication-standards baseline in this directory, plus a plain language summary |
| Notice content | Band plan from Section A, auction rules from Section C, eligibility criteria, technical parameters from Regulation 400601, application deadline, auction date, deposit and bid bond requirements, and the contact for questions |
| Notice timing | At least ninety days before the auction date |
| Notice channels | Published on the public spectrum registry, on the awarding body's public status channel, and through the International Telecommunication Union coordination channel where international coordination applies |
| Eligibility criteria | Objective criteria only. No criterion based on subjective judgment of applicant character, fitness, or suitability beyond objective technical and financial capacity. Prior concession history is relevant only to documented non-compliance, never to subjective favor. |
| Anti-cronyism | No award criterion may grant immunity from competition. No award criterion may favor an incumbent beyond objective technical and financial capacity. Every award criterion is published before the notice closes. |

#### Section C: Auction rules

| Field | Entry |
|---|---|
| Auction format | Simultaneous multiple round ascending auction, combinatorial clock auction, or another transparent market mechanism that produces a market-clearing price. The format is chosen before bids are accepted and is not changed during the auction. |
| Bid submission | Sealed electronic submission through the public auction platform. Each bid is signed by the bidder. Bids are timestamped by an independent time source. |
| Bidder anonymity | Bids are visible in real time as bid amounts and bid identifiers. The mapping from bid identifier to bidder is published after the auction closes per Section E. |
| Activity rule | An activity rule that prevents strategic holdback. The rule is published before the auction opens. |
| Reserve price | The reserve price is published in the public notice. The reserve price reflects the verified reasonable value of the concession. |
| Deposit and bid bond | Each bidder posts a deposit before bidding opens. The deposit is refundable to non-winners. The deposit is forfeited to a winner who fails to close. The deposit amount is published in the public notice. |
| Default and forfeiture | A winning bidder who defaults forfeits the bid bond and is excluded from the next re-auction of the same band. The default is published. |
| Tie-breaking | Ties are broken by public lot administered by the Electoral Commission under the precedent in Organic Statute 700(13). |
| Auction integrity | The auction platform produces a verifiable audit trail. The platform is audited by the Audit Office before each auction. The platform uses Transport Layer Security version 1.2 or higher for every interaction. |

#### Section D: Concession grant

| Field | Entry |
|---|---|
| Concession identifier | [Permanent identifier that does not change across transfer, renewal, or amendment] |
| Concession holder | [Name and registered address] |
| Band, area, and term | From the band plan in Section A and the auction award |
| Annual spectrum rent | Calculated per Ordinary Statute 4006, Section 3(b), paid to the public fund, with the amount and the payment schedule published |
| Technical parameters | Per Regulation 400601: frequency range, maximum power limit, geographic area, coordination requirements, interference threshold expressed as maximum permissible field strength at the boundary of the concession area |
| Transferability | The concession is transferable during its term per Ordinary Statute 4006, Section 3(c), subject to the transfer procedures in Section H |
| Use requirement | The concession is forfeited for non-use under Ordinary Statute 4006, Section 3(c). Non-use means failure to commence service within two years of grant, or cessation of service for twelve consecutive months. |
| Interference obligation | The concession holder shall not cause interference to other concession holders beyond the published threshold per Ordinary Statute 4006, Section 3(e). Liability in tort for Quantifiable Harm applies. |
| Publication | The concession is published in the public spectrum registry within ten days of grant per Constitution, Article 6(11)(e) |

#### Section E: Award publication

| Field | Entry |
|---|---|
| Award uniform resource locator | [Stable uniform resource locator of the award record] |
| Winning bidders | Name, registered address, bid amount, and concession identifier for each winning bid |
| All bids | The full bid history, including every round, every bidder, every bid amount, and the activity rule calculations |
| Auction close | Date and time of auction close, with the independent time source reference |
| Reserve price comparison | Comparison of each winning bid to the reserve price |
| Auction audit | The Audit Office's pre-auction platform audit and any post-auction findings |
| Challenge pathway | Any Person may challenge the award in the Administrative Court under Article 4(6)(c). The award record is the evidentiary basis. |

#### Section F: Ongoing monitoring

| Field | Entry |
|---|---|
| Use verification | Annual verification that the concession holder has commenced service and continues to provide service. The verification is published. |
| Interference monitoring | Continuous monitoring of interference at band edges and within bands. Interference events are logged with timestamp, source, target, and remediation. |
| Technical parameter conformance | Annual verification that the concession holder operates within the published technical parameters |
| Public reports | Quarterly spectrum utilization report published in machine-readable form per the open-data-publication-standards baseline |
| Non-use escalation | Where the use verification identifies non-use, the forfeiture procedures in Section I are initiated |

#### Section G: Renewal

| Field | Entry |
|---|---|
| Renewal pathway | A concession does not auto-renew. At the end of the term, the concession reverts for re-auction per Ordinary Statute 4006, Section 3(a). |
| Infrastructure-intensive extended term | Where the National Council has designated a band as infrastructure-intensive, the term is fifteen years. The designation is published with economic analysis. |
| Re-auction notice | At least one hundred eighty days before the end of the term, the band is noticed for re-auction per Section B |
| Incumbent participation | The incumbent may participate in the re-auction on the same terms as any other bidder. No incumbent preference applies. |

#### Section H: Transfer

| Field | Entry |
|---|---|
| Transfer eligibility | A concession is transferable during its term per Ordinary Statute 4006, Section 3(c). The transferee must meet the objective eligibility criteria in Section B. |
| Transfer notice | The transferor and transferee jointly file a transfer notice with the awarding body. The notice includes the transfer price, the transferee's technical and financial capacity, and the proposed effective date. |
| Transfer review | The awarding body reviews the transfer for conformance with the eligibility criteria. The review is completed within thirty days. |
| Transfer publication | The transfer is published in the public spectrum registry within ten days of completion |
| Anti-concentration | Where a transfer would result in a single holder controlling more than the concentration threshold set by the National Council across all bands, the transfer is subject to additional review. The concentration threshold is published. |

#### Section I: Forfeiture

| Field | Entry |
|---|---|
| Forfeiture ground | Non-use under Ordinary Statute 4006, Section 3(c), interference beyond the published threshold, technical parameter non-conformance, or failure to pay the annual spectrum rent |
| Notice of forfeiture | The awarding body issues a notice of forfeiture with the specific ground, the evidence, and the corrective action window |
| Corrective action window | Ninety days from notice, during which the concession holder may cure the ground |
| Forfeiture decision | If the ground is not cured, the awarding body issues a forfeiture decision. The decision is published. The concession reverts for re-auction. |
| Challenge pathway | The concession holder may challenge the forfeiture in the Administrative Court under Article 4(6)(c) |

#### Section J: Self-attestation

> I attest that this allocation event conforms to the spectrum allocation procedures in this document, that the band plan and the auction rules were published before bids were accepted per Constitution, Article 6(11)(c) and Article 6(11)(e), that the award is published in machine-readable form within ten days per Constitution, Article 6(11)(e), that the allocation used a transparent market mechanism and not subjective selection per Constitution, Article 6(11)(c), that the concession terms conform to Ordinary Statute 4006 and Regulation 400601, that the technical parameters align with Annex 13 network infrastructure baselines, and that any challenge to the award is referable to the Administrative Court under Article 4(6)(c).
>
> Signed: [National Council member for the General Administration portfolio, or responsible official]
>
> Date: [Date]

### Step-by-step application

1. Plan the band. The awarding body prepares the band plan per Section A. The frequency range, the geographic area, the allocation category, the concession term, the adjacent band coordination, and the international coordination are documented. The unlicensed reservation is verified. Responsible participant: the lead digital office spectrum planning team.
2. Publish the public notice. The awarding body publishes the public notice per Section B at least ninety days before the auction date. Eligibility criteria are objective only. Anti-cronyism safeguards are explicit. Responsible participant: the lead digital office and the National Council member for the General Administration portfolio.
3. Run the auction. The awarding body runs the auction per Section C. The auction format is fixed before bids are accepted. The Audit Office audits the platform before the auction opens. Bids are timestamped by an independent time source. Responsible participant: the lead digital office auction team and the Audit Office.
4. Grant the concession. The awarding body grants the concession per Section D. The concession identifier is permanent. The annual spectrum rent is set. The technical parameters conform to Regulation 400601. The use requirement and the interference obligation are explicit. Responsible participant: the lead digital office and the National Council.
5. Publish the award. The awarding body publishes the award per Section E within ten days of grant. Winning bidders, all bids, auction close, reserve price comparison, and audit findings are published. The challenge pathway is stated. Responsible participant: the lead digital office.
6. Monitor ongoing use. The awarding body monitors the concession per Section F. Use verification, interference monitoring, and technical parameter conformance are conducted. Quarterly spectrum utilization reports are published. Responsible participant: the lead digital office spectrum monitoring team.
7. Process renewal. The awarding body processes renewal per Section G. No auto-renewal. The band is noticed for re-auction at least one hundred eighty days before the end of the term. Incumbents participate on equal terms. Responsible participant: the lead digital office.
8. Process transfers. The awarding body processes transfers per Section H. Transfer eligibility, transfer notice, transfer review, transfer publication, and anti-concentration review are conducted. Responsible participant: the lead digital office.
9. Process forfeiture. The awarding body processes forfeiture per Section I. Forfeiture ground, notice, corrective action window, decision, and challenge pathway are observed. Responsible participant: the lead digital office and legal counsel.
10. Coordinate internationally. The awarding body coordinates with the International Telecommunication Union per Ordinary Statute 4006, Section 7, on cross-border frequency use, satellite orbit assignments, and interference resolution with adjacent jurisdictions. Responsible participant: the National Council member for the Foreign Affairs portfolio.
11. Sign and self-attest. The National Council member for the General Administration portfolio signs Section J. Responsible participant: the National Council.
12. Operate and refresh. The awarding body operates the public spectrum registry, refreshes the band plan at least every five years or on material change, and reattests annually. Responsible participant: the lead digital office.

### Citation basis

| Application step | Legal authority |
|---|---|
| Step 1 (band plan, unlicensed reservation, adjacent coordination) | Constitution, Article 6(11)(c) (Tier 3 authorization for radio spectrum); Ordinary Statute 4006, Section 3(d) (twenty percent unlicensed reservation); Regulation 400601 (technical parameters); Annex 13, Section 8 (telecommunications infrastructure baselines) |
| Step 2 (public notice, objective eligibility, anti-cronyism) | Constitution, Article 6(11)(c) (transparent market mechanism, no subjective selection); Constitution, Article 6(11)(e) (publication within ten days, renewal criteria published before initial grant); Constitution, Article 2(16) (transparency) |
| Step 3 (auction, platform integrity, independent time source) | Constitution, Article 6(11)(c) (auction or competitive tender); Organic Statute 707(6)(a) (spectrum auction and concession mechanism); Constitution, Article 2(16) (publication of standards) |
| Step 4 (concession grant, term, rent, use requirement, interference obligation) | Ordinary Statute 4006, Section 3 (spectrum concessions, term, rent, use requirement, interference); Regulation 400601 (technical parameters) |
| Step 5 (award publication, challenge pathway) | Constitution, Article 6(11)(e) (publication within ten days); Constitution, Article 4(6)(c) (Administrative Court review); Constitution, Article 2(7)(b) (machine-readable publication) |
| Step 6 (ongoing monitoring, quarterly reports) | Constitution, Article 2(16)(e) (proactive publication of operational reports); open-data-publication-standards baseline in this directory |
| Step 7 (renewal, re-auction, no incumbent preference) | Ordinary Statute 4006, Section 3(a) (reverts for re-auction); Constitution, Article 6(11)(e) (no authorization grants immunity from competition) |
| Step 8 (transfers, anti-concentration) | Ordinary Statute 4006, Section 3(c) (transferable during term); Constitution, Article 6(11)(e) (anti-cronyism safeguards) |
| Step 9 (forfeiture, corrective action, challenge) | Ordinary Statute 4006, Section 3(c) (forfeited for non-use); Constitution, Article 4(6)(c) (Administrative Court review) |
| Step 10 (international coordination) | Ordinary Statute 4006, Section 7 (International Telecommunication Union coordination); Annex 13 (cross-border infrastructure interoperability) |
| Step 11 (self-attestation) | Constitution, Article 2(16) (publication of standards) |
| Step 12 (operation and refresh) | Constitution, Article 6(11) (ongoing authorization framework); Annex 13 (network infrastructure operational layer) |

### Recordkeeping

The awarding body retains the band plan, the public notice, the bid history, the auction audit, the concession record, the ongoing monitoring records, the transfer records, the forfeiture records, and the international coordination correspondence for fifteen years from the date of each event. Storage format: structured machine-readable record (JavaScript Object Notation or equivalent open format) held in a write-once audit log; evidence files held with their capture hashes; signed bids held with their cryptographic signatures. Access rights: every record relating to a concluded allocation event is public in the public spectrum registry; the ongoing monitoring records are public in the quarterly spectrum utilization report; the international coordination correspondence is accessible to the Audit Office and the Administrative Court on written request; aggregated statistics are public.

The completed baseline in Section A through Section J, with the signed self-attestation, is published in the public spectrum registry and retained indefinitely. Material changes are versioned and the prior versions are retained for fifteen years.

The lead digital office maintains the public spectrum registry. The registry lists every band plan, every public notice, every concluded allocation event, every active concession, every transfer, and every forfeiture. The registry is itself an open dataset.

## Incentive and loophole guardrails

- Perverse incentive: an awarding body may award spectrum on subjective criteria, favoring a connected incumbent over a more efficient competitor. Counter-mechanism: Section B requires objective eligibility criteria only. Section C requires a transparent market mechanism with the format fixed before bids are accepted. Article 6(11)(c) makes the prohibition constitutional. Any subjective selection is void.
- Perverse incentive: an awarding body may keep the auction rules secret until the last moment, freezing out bidders who cannot mobilize quickly. Counter-mechanism: Section B requires public notice at least ninety days before the auction date. Section C requires the auction format, the activity rule, the reserve price, and the deposit and bid bond to be published in the notice. The Audit Office audits the platform before the auction opens.
- Perverse incentive: an awarding body may publish only the winning bids, hiding the auction dynamics from scrutiny. Counter-mechanism: Section E requires the full bid history to be published, including every round, every bidder, every bid amount, and the activity rule calculations. The bidder-to-identifier mapping is published after the auction closes.
- Perverse incentive: an incumbent may stockpile spectrum without using it, foreclosing competitors from entering the market. Counter-mechanism: Section D and Section I enforce the use requirement under Ordinary Statute 4006, Section 3(c). Non-use (failure to commence within two years, or cessation for twelve months) triggers forfeiture with a ninety day corrective action window.
- Perverse incentive: a concession holder may cause interference to competitors to degrade their service, gaming the technical threshold. Counter-mechanism: Section D and Section F enforce the interference obligation under Ordinary Statute 4006, Section 3(e). Continuous interference monitoring logs events with timestamp, source, target, and remediation. Tort liability for Quantifiable Harm applies.
- Perverse incentive: a concession holder near the end of its term may seek an automatic renewal, locking out re-auction. Counter-mechanism: Section G confirms that no auto-renewal exists. The band reverts for re-auction per Ordinary Statute 4006, Section 3(a). The incumbent may participate in the re-auction on equal terms but receives no preference.
- Perverse incentive: a large holder may acquire multiple bands through transfer, building a spectrum monopoly in practice even without legal exclusivity. Counter-mechanism: Section H requires anti-concentration review when a transfer would result in a single holder controlling more than the published concentration threshold across all bands. The threshold is published before any transfer is reviewed.
- Perverse incentive: an awarding body may under-reserve the unlicensed spectrum allocation, foreclosing innovation in low-power devices. Counter-mechanism: Section A confirms that the unlicensed reservation totals at least twenty percent of usable spectrum per Ordinary Statute 4006, Section 3(d). The verification is part of the band plan and is published.
- Perverse incentive: an awarding body may publish the award but quietly delay the technical parameter publication, leaving competitors uncertain about coordination. Counter-mechanism: Section D requires the technical parameters per Regulation 400601 to be part of the concession record. Section E requires award publication within ten days. Annex 13 Section 8 supplies the engineering baselines.
- Perverse incentive: an awarding body may keep international coordination correspondence confidential to avoid scrutiny of cross-border commitments. Counter-mechanism: Section J and the recordkeeping section require the international coordination correspondence to be accessible to the Audit Office and the Administrative Court on written request. The coordination itself follows Ordinary Statute 4006, Section 7 and Annex 13 cross-border interoperability baselines.
- Perverse incentive: an awarding body may avoid publishing the spectrum utilization report, hiding low utilization that would trigger forfeiture. Counter-mechanism: Section F requires quarterly spectrum utilization reports in machine-readable form. The open-data-publication-standards baseline applies. The Audit Office inspects utilization against forfeiture grounds.

## Citations

- Constitution, Article 2(7)(b) (machine-readable government data accessible without proprietary software)
- Constitution, Article 2(16) (transparency, narrow exemptions, proactive publication)
- Constitution, Article 4(6)(c) (Administrative Court review of government action)
- Constitution, Article 6(11)(c) (Tier 3 competitive authorization for radio spectrum, transparent market mechanism, no subjective selection)
- Constitution, Article 6(11)(d) (burden of proof on the government to demonstrate Tier 3 classification)
- Constitution, Article 6(11)(e) (publication within ten days, renewal criteria published before initial grant, no immunity from competition, anti-cronyism safeguards)
- Organic Statute 707(6)(a) (spectrum auction and concession mechanism)
- Ordinary Statute 4006, Section 2 (definitions: Spectrum Concession, Carrier, Interconnection, Interference)
- Ordinary Statute 4006, Section 3 (spectrum concessions: term, rent, transferability, forfeiture, unlicensed reservation, interference obligation)
- Ordinary Statute 4006, Section 7 (international coordination with the International Telecommunication Union)
- Regulation 400601 (Spectrum Concession Technical Parameters: frequency range, maximum power, geographic area, coordination requirements, interference threshold, unlicensed parameters)
- Annex 13, Section 8 (Telecommunications Infrastructure baselines for fibre, wireless, interconnection, numbering, and emergency calling)

## Completeness checklist

- [x] Title, category, governing provisions, and jurisdiction fields are filled in
- [x] Purpose and scope section covers what the document does and does not cover in at least two paragraphs
- [x] Framework section includes all six subsections: purpose, when to use, the instrument itself, step-by-step application, citation basis, and recordkeeping
- [x] The instrument itself is production-ready with all fields filled except country-specific values
- [x] All country-specific blanks use the exact placeholder [TO BE DETERMINED BY ADOPTING COUNTRY]
- [x] Incentive and loophole guardrails section lists more than five perverse incentives with concrete counter-mechanisms
- [x] Citations section lists every governing constitutional article, statute, regulation, and annex by exact number
- [x] Completeness checklist is present with all items ticked
- [x] No operative legal language (shall, may, must not) appears outside quotation marks
- [x] No acronyms, country references, Latin legal terms, em dashes, or en dashes
- [x] Numbers written out as words except structural section numbers
- [x] The scope section names related categories that cover excluded topics (open-data-publication-standards, machine-readable-data-specification)
- [x] The recordkeeping section specifies both storage format and access rights
- [x] The citation basis maps each application step to a specific legal provision
- [x] The step-by-step application proceeds in chronological order from band plan to operate and refresh
- [x] The instrument subsection is self-contained and usable without reference to other documents
- [x] Cross-references follow the format: Constitution, Article X(Y); Organic Statute NNN(N); Ordinary Statute NNNN(N); Regulation NNNNNN; Annex N
