# Beneficial Ownership Verification

**Category**: anti-corruption-toolkit
**Governing provisions**: Ordinary Statute 7001, Section 5(b) (beneficial ownership registry); Constitution, Article 2(16) (transparency and publication); Organic Statute 711 (Business Entities and Registration Act)
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This tool traces the natural Persons who ultimately own or control any corporation that contracts with the government, seeks a regulatory decision from the government, or appears on a conflict-of-interest disclosure. It implements the beneficial ownership registry in Ordinary Statute 7001, Section 5(b) and the corporate-registration backbone in Organic Statute 711. It covers every corporation that meets the ten-percent threshold in Section 2(a) of the registry, plus any lower-threshold owner identified through risk-based review. It does not cover privately held natural-person sole proprietorships, which have no intermediary layer to pierce. It does not adjudicate corporate fraud; that flows through the Anti-Corruption Commission and the criminal courts. The conflict-of-interest disclosure, foreign agent registration, and lobby meeting logging tools in this directory consume the registry data to identify the real Persons behind corporate counterparties.

## Tool structure

### Role and responsibilities

The beneficial ownership registry is maintained by the corporate registrar operating under Organic Statute 711 and is published as a public dataset under Ordinary Statute 7001, Section 5(b). Every corporation updates its disclosure annually under the same Section and within ten business days of any change exceeding the ten-percent threshold.

The Anti-Corruption Commission under Ordinary Statute 7001, Section 11 performs verification. It cross-checks registry disclosures against independent data sources, flags discrepancies, and refers apparent falsehood to the Attorney General under Section 11(c). The Audit Office samples verification work for quality under Constitution, Article 4(8)(a).

The corporate counterparty (the reporting entity) submits the disclosure, signs the verification declaration, and is liable for material omissions or falsehoods. Natural Persons identified as beneficial owners are responsible for the accuracy of their personal identification data; corporations may not shift that responsibility by attributing errors to nominee arrangements.

### Prerequisites and access

The registry is a public dataset under Constitution, Article 2(16)(a). It is available in machine-readable form under Constitution, Article 2(16) and Ordinary Statute 7001, Section 7(d), with no authentication required to read it. Bulk download is supported.

Data sources required for verification include the corporate registry under Organic Statute 711; the land and property register under Ordinary Statute 7004; the conflict-of-interest disclosure records under Ordinary Statute 7001, Section 5(a); the lobby meeting registry under Section 5(c); the foreign agent registration records under Section 10; and published procurement awards under Section 3(d). Where a beneficial owner is a foreign Person, verification also draws on the reciprocal-jurisdiction framework under Ordinary Statute 2001, Section 6.

Access to the underlying identity-verification records (identity document numbers, residency data) is restricted. The published registry shows name, date of birth, country of residence, and ownership percentage for each beneficial owner. Identity-document numbers and residential addresses are withheld under Constitution, Article 2(16)(b) and are accessible only to the Anti-Corruption Commission, the Audit Office, and law enforcement on a need-to-know basis.

### Numbered workflow with statutory deadlines

1. Annual disclosure filing. Every corporation files its updated beneficial ownership disclosure with the corporate registrar by the anniversary of its registration. Output: registry update record. Deadline: registration anniversary.
2. Change-of-circumstances filing. The reporting entity files within ten business days of any change in beneficial ownership exceeding the ten-percent threshold, of any change in the identity of a beneficial owner, or of any new nominee or trust arrangement. Output: change-of-circumstances record. Deadline: ten business days from the change.
3. Pre-contract verification. Before any government contract above the threshold in Organic Statute 716 is awarded, the procuring agency pulls the current registry entry for the candidate contractor and each named beneficial owner. Output: pre-contract verification record. Deadline: before contract award.
4. Pre-decision verification. Before any regulatory decision above the same threshold, the deciding agency pulls the registry entry for the affected entity and cross-checks against the conflict-of-interest disclosure records of any official in the decision chain. Output: pre-decision verification record. Deadline: before the decision is taken.
5. Risk-based selection. The Anti-Corruption Commission selects a sample of registry entries for substantive verification each quarter, weighting selection toward entities with high procurement exposure, complex ownership chains, recent ownership transfers, or foreign beneficial owners in non-reciprocal jurisdictions. Output: quarterly verification sample record. Deadline: by the fifteenth day of the first month of each quarter.
6. Substantive verification. For each sampled entry, the Anti-Corruption Commission pierces the ownership chain through the data sources listed under Prerequisites and access, documents the chain in a verification memorandum, and produces a verified beneficial-ownership map. Output: verification memorandum. Deadline: forty-five business days from selection.
7. Discrepancy handling. Where the verified map differs materially from the registry disclosure, the Anti-Corruption Commission issues a discrepancy notice to the reporting entity and requires correction within ten business days. Output: discrepancy notice and correction record. Deadline: ten business days from the entity receiving the notice.
8. Referral for falsehood. Where the Anti-Corruption Commission finds a knowing or reckless falsehood, the Commission refers the matter for prosecution under Ordinary Statute 7001, Section 11(c) and Organic Statute 716. Output: referral record. Deadline: ten business days from the finding.
9. Publication of verified maps. The verified beneficial-ownership map for each sampled entry is published in the transparency portal, replacing the unverified disclosure as the authoritative record. Output: published verified map. Deadline: five business days from completion, under Constitution, Article 2(16)(e).

### Decision points and criteria

Decision point one is the threshold-determination at the filing stage. The criteria follow Ordinary Statute 7001, Section 2(a). A natural Person is a beneficial owner where that Person directly or indirectly owns or controls ten percent or more of any corporation. Indirect ownership is traced through every intermediate entity until a natural Person is reached. Control through nominee arrangements, voting agreements, or other means is treated as ownership for these purposes.

Decision point two is the risk-based sample selection at step five. The criteria weight toward: entities receiving more than five percent of an agency budget; entities with ownership chains of three or more layers; entities with recent ownership transfers within twelve months before contract award; entities with beneficial owners in non-reciprocal jurisdictions under Ordinary Statute 2001, Section 6; entities appearing in three or more conflict-of-interest disclosures across officials; and entities whose disclosed beneficial owners also appear in the foreign agent registration records under Section 10. The Audit Office reviews the sample selection.

Decision point three is the discrepancy determination at step seven. A discrepancy is material where it changes the identity of any beneficial owner above the ten-percent threshold, changes the ownership percentage by more than five percentage points, or reveals a nominee or trust arrangement not previously disclosed. The reporting entity may explain the discrepancy; the Anti-Corruption Commission accepts the explanation only with written reasons and only where the explanation is consistent with the independent data.

Decision point four is the falsehood determination at step eight. A knowing falsehood requires awareness of the truth. A reckless falsehood requires failure to take reasonable verification steps. Inadvertent errors corrected within the ten-business-day correction window do not constitute a falsehood.

Each determination is reviewable by the Administrative Court under Constitution, Article 7. The reporting entity may appeal within thirty business days.

### Escalation paths

Escalation is triggered by: refusal to file; a second material discrepancy within a rolling twenty-four-month period; a discrepancy that reveals an undisclosed foreign beneficial owner in a non-reciprocal jurisdiction; a discrepancy that links to an active conflict-of-interest disclosure; or any pattern of three or more discrepancies across entities sharing a common nominee or professional intermediary.

The escalation target for refusal to file is the corporate registrar, which may suspend the entity from the single electronic procurement system under Ordinary Statute 7001, Section 3, and from the corporate registry itself under Organic Statute 711. The escalation target for cross-border discrepancies is the Financial Intelligence Unit under Constitution, Article 4(8)(e). The escalation target for probable knowing falsehood is the Anti-Corruption Commission referral to the Attorney General under Section 11(c). Each escalation must occur within ten business days of the trigger. The person who reports the concern retains the protections of Ordinary Statute 7001, Section 9.

### Records to create and retain

- Registry update and change-of-circumstances records. Created by the reporting entity. Stored by the corporate registrar. Retained permanently. Public except for the restricted identity-verification fields.
- Pre-contract and pre-decision verification records. Created by the procuring or deciding agency. Stored in the agency records system and copied to the Audit Office. Retained for the life of the contract or decision plus ten years. Public.
- Quarterly verification sample record. Created by the Anti-Corruption Commission. Stored in the secure repository. Retained for fifteen years. Public.
- Verification memoranda and verified beneficial-ownership maps. Created by the Anti-Corruption Commission. Stored in the official transparency portal. Retained permanently. Public.
- Discrepancy notices and correction records. Created by the Anti-Corruption Commission and the reporting entity. Stored in the official transparency portal. Retained permanently. Public.
- Referral records. Created by the Anti-Corruption Commission. Stored in the secure repository. Retained for twenty years. Sealed until prosecution is concluded, then public.

### Independence and anti-capture safeguards

The structural safeguards protecting this tool are five. First, the registry is public by default and machine-readable under Constitution, Article 2(16) and Ordinary Statute 7001, Section 7(d); any Citizen or civil society organization may inspect ownership chains and report discrepancies. Second, the verification sample is selected by the Anti-Corruption Commission, not by the entities being verified, and the sample criteria are published in advance so changes are visible. Third, the Audit Office samples the Anti-Corruption Commission verification work under Constitution, Article 4(8)(a), creating oversight of the overseer. Fourth, the corporate registrar and the Anti-Corruption Commission are separate institutions, so a capture of one does not capture the other; the registrar holds the disclosed data, the Commission verifies it. Fifth, the foreign agent registration records under Section 10 are cross-referenced automatically, so attempts to obscure foreign influence through domestic corporate shells are flagged at the verification step rather than discovered later.

## Incentive and loophole guardrails

- Risk: reporting entities may use layered nominee trusts across multiple jurisdictions to push beneficial ownership below the ten-percent threshold at each layer. Counter-mechanism: the threshold-determination traces indirect ownership through every intermediate entity until a natural Person is reached, and the risk-based sample deliberately over-weights ownership chains of three or more layers for substantive verification.
- Risk: a beneficial owner may be a domestic nominee fronting for an undisclosed foreign principal. Counter-mechanism: pre-decision and pre-contract verification automatically cross-reference the foreign agent registration records under Ordinary Statute 7001, Section 10, and discrepancies that reveal undisclosed foreign principals escalate to the Financial Intelligence Unit under Constitution, Article 4(8)(e).
- Risk: reporting entities may file technically accurate but practically misleading disclosures, naming minor owners while omitting the controlling Person behind a voting agreement. Counter-mechanism: the threshold-determination expressly treats control through voting agreements and nominee arrangements as ownership, and the Anti-Corruption Commission verification memorandum must trace every identified control arrangement, not only registered equity.
- Risk: corrupt officials may pressure the Anti-Corruption Commission to drop a sampled entity from verification. Counter-mechanism: the sample is published in advance in the quarterly verification sample record, removal of an already-selected entity requires written reasons and Audit Office concurrence under Constitution, Article 4(8)(a), and the original sample remains visible in the transparency portal after any removal.
- Risk: corporations may correct a discrepancy within the ten-business-day window to launder a knowing falsehood into an inadvertent error. Counter-mechanism: the Anti-Corruption Commission preserves the original disclosure alongside the correction in the transparency portal, and a pattern of repeated late corrections across related entities triggers a presumption of recklessness rebuttable only by clear and convincing evidence.
- Risk: professional intermediaries (lawyers, accountants, company formation agents) may act as recurring nominees for corrupt networks without themselves crossing the ten-percent line. Counter-mechanism: the risk-based sample flags any professional intermediary appearing as nominee or trustee for three or more reporting entities, and the Commission refers such intermediaries to their competing-certification accreditation body for review of fitness under the framework described in the education-frameworks directory.

## Citations

- Constitution, Article 2(16) (transparency, default public access, machine-readable data, proactive publication)
- Constitution, Article 4(8)(a) (independent Audit Office oversight)
- Constitution, Article 4(8)(e) (Financial Intelligence Unit)
- Constitution, Article 7 (due process and Administrative Court)
- Ordinary Statute 7001, Section 2(a) (definition of beneficial ownership registry and ten-percent threshold)
- Ordinary Statute 7001, Section 3 (single electronic procurement system, exclusion of corrupt contractors under subsection (e))
- Ordinary Statute 7001, Section 5(a) (conflict-of-interest disclosures, cross-reference)
- Ordinary Statute 7001, Section 5(b) (beneficial ownership registry)
- Ordinary Statute 7001, Section 5(c) (lobby meeting registry, cross-reference)
- Ordinary Statute 7001, Section 7(d) (machine-readable data)
- Ordinary Statute 7001, Section 8 (freedom of information)
- Ordinary Statute 7001, Section 9 (whistleblower protection)
- Ordinary Statute 7001, Section 10 (foreign agent registration)
- Ordinary Statute 7001, Section 11 (Anti-Corruption Commission and referral to Attorney General)
- Organic Statute 711 (Business Entities and Registration Act, corporate registry)
- Organic Statute 716 (Public Integrity and Anti-Corruption Act, thresholds and falsehood offenses)
- Ordinary Statute 2001, Section 6 (reciprocal-jurisdiction framework for foreign suppliers)
- Ordinary Statute 7004 (property registration)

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
