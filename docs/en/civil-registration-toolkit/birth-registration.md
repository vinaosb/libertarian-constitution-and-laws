# Birth Registration

**Category**: Civil Registration Toolkit
**Governing provisions**: Constitution, Article 5(11)(i); Constitution, Article 2(7); Ordinary Statute 3004 (Data Protection and Privacy Act)
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This document provides the operational instrument for registering a live birth under the constitutional designation of civil registration as a collective function. It covers the form, the procedure, the record fields, the timeline, and the safeguards that govern birth registration. It does not cover parental duty enforcement (handled under the Family Law Act, Ordinary Statute 5004), nor does it cover adoption recording, citizenship determination, or immigration registration, which belong in their respective toolkits. It collects only the data the constitution and the Data Protection and Privacy Act permit for an administrative record of birth.

## Toolkit framework

### Purpose

Birth registration produces the official administrative record that a Person was born, on a specific date, in a specific place, to specific parents. This record supports later identity transactions the citizen chooses to undertake (passport application, school enrolment, inheritance claims, access to own records under Constitution, Article 2(7)). The record is administrative only. The constitution forbids benefits or penalties based on family composition, so the record itself creates no entitlement and imposes no disability.

### When to use

Use this instrument after every live birth that occurs within the territory of the adopting country. A stillbirth above the gestational threshold set by the adopting country also triggers a recording procedure, but on a separate register entry that this document addresses as a variant. A birth aboard a vessel or aircraft registered to the adopting country follows the same instrument with a location annotation.

### The instrument

- Instrument type: birth registration form, filed in person or through the digital identity portal described in `docs/en/digital-government-standards/digital-identity-implementation.md`.
- Registrant (the person filing): a parent, a guardian, a person present at the birth, or the attending healthcare practitioner.
- Event type: live birth (variant: stillbirth above the gestational threshold).
- Event date and location: date of birth; facility name or street address; district; region.
- Data fields collected (minimal set, no others collected):
    - Child's name (or marker if unnamed at filing)
    - Child's sex recorded at birth (field protected as sensitive under Ordinary Statute 3004)
    - Date, time, and location of birth
    - Name and identifier of each parent (if known and disclosed)
    - Name and identifier of the registrant, where the registrant is not a parent
    - Name and identifier of the attending practitioner, if any
    - Type of facility (hospital, home, other)
- Sensitive field protection: parentage, sex recorded at birth, and any health annotation receive field-level access control under Ordinary Statute 3004. Public extracts omit these fields.
- Citizen access rights: the registered person, upon reaching the age of capacity defined in Article 3 of the constitution, and each parent named on the record, may obtain a full copy of their own record under Constitution, Article 2(7).
- Correction rights: any error in a birth record is correctable through the procedure in `civil-status-correction.md`.
- Certification authority: [TO BE DETERMINED BY ADOPTING COUNTRY] civil registry office for the district of birth.
- Registration deadline: within thirty days of the birth. Late registration is accepted with a brief written reason and no penalty.
- Record format: machine-readable per Constitution, Article 2(7), stored in the national civil registry database described in `docs/en/records-and-standards/`.
- Retention period: permanent.

### Step-by-step application

1. The registrant identifies the birth event and gathers the minimal data listed above.
2. The registrant submits the birth registration form, in person or through the digital identity portal, to the civil registry office for the district of birth.
3. Registry staff verify identity of the registrant and confirm the form is complete. No investigation of family composition, income, or status is performed.
4. Registry staff record the entry in machine-readable format and assign a registration number.
5. Registry staff apply field-level access controls to the sensitive fields (parentage, sex recorded at birth, health annotations) per Ordinary Statute 3004.
6. Registry staff issue a certified copy of the registration to a parent or to the registrant, free of charge for the first copy, with cost-based fees for additional copies.
7. Registry staff log every access to the record, including the accessing party, the date, and the purpose, in the access log maintained under Ordinary Statute 3004.

### Citation basis

The civil registration function derives from Constitution, Article 5(11)(i): "The legislature may provide by statute for civil registration of marriages, births, and deaths. Such registration serves as an administrative record." The data access right of the citizen derives from Constitution, Article 2(7)(c). The privacy protections for sensitive fields derive from Ordinary Statute 3004.

### Recordkeeping

The civil registry office for the district of birth holds the original entry. The national civil registry database maintains a replicated copy in machine-readable format. Retention is permanent. Each access is logged for the period specified in Ordinary Statute 3004. Each parent named on the record and the registered person, once they reach the age of capacity, may request a full copy or a machine-readable extract at any time under Constitution, Article 2(7)(c).

## Incentive and loophole guardrails

| Risk | Counter-mechanism |
|---|---|
| Registry collects more than the minimal data set, building a population dossier | Form fields fixed at the minimal set above; any addition requires statutory amendment and a fresh data protection assessment |
| Parentage or sex field exposed on public extracts | Field-level access control under Ordinary Statute 3004; public extracts omit sensitive fields by default |
| Registration denied to a child because a parent lacks documents | Acceptance of alternative identity verification, including a sworn statement from a person present at the birth |
| Late registration refused, leaving a child without an administrative record | Late registration accepted with a written reason and no penalty; the constitutional function is administrative recording, not gatekeeping |
| Registry staff access records without a logged purpose | Mandatory access logging under Ordinary Statute 3004; audit by the office described in `docs/en/anti-corruption-toolkit/agency-audit-checklist.md` |
| Registration used to confer or deny benefits based on family composition | Constitution, Article 5(11)(i) prohibits benefits or penalties based on family composition; staff training and audit enforce this limit |
| Child named on a record is later denied access to their own data | Citizen access right under Constitution, Article 2(7)(c) is enforceable on request from the age of capacity |
| Certificates priced to exclude low-income families | First certified copy free; additional copies at cost-based fees published in the fee schedule |

## Citations

- Constitution, Article 5(11)(i) (civil registration of births as administrative record)
- Constitution, Article 2(7)(c) (data portability right for personal data held by government)
- Ordinary Statute 3004 (Data Protection and Privacy Act, in `en/national/statutes/03-commercial-and-business.md`)

## Completeness checklist

- [ ] Title block complete with category, governing provisions, and jurisdiction
- [ ] Purpose and scope section written with one paragraph minimum
- [ ] Toolkit framework section includes all six subsections (purpose, when to use, instrument, step-by-step, citation basis, recordkeeping)
- [ ] Instrument fields filled with [TO BE DETERMINED BY ADOPTING COUNTRY] for country-specific values
- [ ] Citizen correction right and minimal data collection affirmed
- [ ] Incentive and loophole guardrails section enumerates risks with counter-mechanisms
- [ ] Citations section lists every governing provision by exact number
- [ ] No operative legal language outside quotation marks
- [ ] No acronyms, country references, Latin terms, em dashes, or en dashes
- [ ] Numbers written out as words in narrative text
