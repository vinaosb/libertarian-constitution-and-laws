# Death Registration

**Category**: Civil Registration Toolkit
**Governing provisions**: Constitution, Article 5(11)(i); Constitution, Article 2(7); Ordinary Statute 3004 (Data Protection and Privacy Act)
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This document provides the operational instrument for registering a death under the constitutional designation of civil registration as a collective function. It covers the death registration form, the medical certification step, the timeline, the record fields, and the safeguards that govern death registration. It does not cover criminal investigation of a suspicious death (handled under the Criminal Code, Ordinary Statute 2004), probate of the estate (handled under the Family Law Act, Ordinary Statute 5004), nor disposal permits, which belong in a separate end-of-life administration document. The record produced here is administrative only.

## Toolkit framework

### Purpose

Death registration produces the official administrative record that a Person has died. This record closes property and inheritance transactions, ends government mandates attached to the person (such as tax filing and jury service), and supports surviving family members in accessing records under Constitution, Article 2(7). The record is administrative only and creates no new entitlement.

### When to use

Use this instrument after every death of a Person within the territory of the adopting country. A death occurring aboard a vessel or aircraft registered to the adopting country follows the same instrument with a location annotation. A death occurring abroad of a citizen or resident follows a separate consular registration procedure described in `docs/en/international-relations-toolkit/consular-services-procedures.md`.

### The instrument

- Instrument type: death registration form, paired with a medical certificate of cause of death.
- Registrant (the person filing): the attending healthcare practitioner, the funeral service provider engaged by the family, the local registrar in a region without a practitioner, or a person who found the body.
- Event type: death (variant: presumed death, which requires a court order under Ordinary Statute 2003 before registration).
- Event date and location: date of death; facility name or street address; district; region. If the date is unknown, an estimated range with the basis for the estimate.
- Data fields collected (minimal set, no others collected):
    - Full name of the deceased
    - Date of birth of the deceased (if known)
    - Date, time, and location of death
    - Cause of death, classified in two fields: a public field for the manner of death (natural, accident, suicide, homicide, undetermined) and a protected medical field for the specific cause (the medical field receives field-level access control under Ordinary Statute 3004)
    - Name and identifier of the certifying practitioner, or a statement that no practitioner was available
    - Name and identifier of the registrant, where the registrant is not the practitioner
    - Disposition planned (burial, cremation, other), if known at filing
- Sensitive field protection: the specific medical cause of death, the manner-of-death classification when it indicates suicide or homicide, and the birth date of the deceased receive field-level access control under Ordinary Statute 3004. Public extracts list only the date, location, and name.
- Citizen access rights: the personal representative of the estate, a surviving spouse or registered partner, and a surviving parent or adult child may obtain a full copy under Constitution, Article 2(7). Other requesters receive the public extract only.
- Correction rights: any error in a death record is correctable through the procedure in `civil-status-correction.md`.
- Certification authority: [TO BE DETERMINED BY ADOPTING COUNTRY] civil registry office for the district of death.
- Registration deadline: within ten days of the death, or within ten days of the discovery of the body.
- Record format: machine-readable per Constitution, Article 2(7), stored in the national civil registry database.
- Retention period: permanent.

### Step-by-step application

1. The certifying practitioner examines the body (or, in regions without a practitioner, the local registrar records the available information and notes the absence of a practitioner).
2. The practitioner completes the medical certificate of cause of death, separating the manner of death (public) from the specific cause (protected).
3. The registrant submits the death registration form together with the medical certificate to the civil registry office for the district of death, in person or through the digital identity portal.
4. Registry staff verify that the form is complete and that the medical certificate is attached or that the absence of a practitioner is noted.
5. Registry staff record the entry in machine-readable format, assign a registration number, and apply field-level access controls to the sensitive fields.
6. Registry staff issue the burial or cremation permit to the funeral service provider, free of charge.
7. Registry staff issue a certified copy of the public extract to the personal representative or to the next of kin, free of charge for the first copy, with cost-based fees for additional copies.

### Citation basis

The civil registration function derives from Constitution, Article 5(11)(i): "The legislature may provide by statute for civil registration of marriages, births, and deaths. Such registration serves as an administrative record." The data access right of the personal representative and surviving family derives from Constitution, Article 2(7)(c). The privacy protections for the medical cause of death derive from Ordinary Statute 3004.

### Recordkeeping

The civil registry office for the district of death holds the original entry, including the medical certificate. The national civil registry database maintains a replicated copy in machine-readable format, with the medical cause of death stored in a separately access-controlled field. Retention is permanent. Each access is logged for the period specified in Ordinary Statute 3004. The personal representative of the estate and the close family members enumerated above may request a full copy or a machine-readable extract at any time under Constitution, Article 2(7)(c).

## Incentive and loophole guardrails

| Risk | Counter-mechanism |
|---|---|
| Specific medical cause of death exposed on public extracts | Two-field structure (public manner, protected cause); field-level access control under Ordinary Statute 3004 |
| Practitioner refuses to certify, leaving a body unregistered | Local registrar records the death and notes the absence of a practitioner; refusal does not block registration |
| Family conceals a death to retain a pension or benefit | Cross-reference with the periodic data matches described in `docs/en/financial-fiscal-instruments/`; mismatches flagged for verification, not for criminal action without due process |
| Death used to build a population health database without consent | Medical cause field restricted to authorized public health use under Ordinary Statute 3004; no commercial or unrelated government access |
| Disposition permit withheld to coerce payment | First permit and first certified copy free; fees for additional services published in the fee schedule |
| Homicide misclassified as natural death to evade criminal investigation | Manner-of-death field recorded by the practitioner; suspicious cases trigger the criminal procedure in Ordinary Statute 2004 |
| Family denied access to record of a deceased relative | Personal representative and close family access right under Constitution, Article 2(7)(c); appeal to the ombudsman described in `docs/en/branch-operations-manuals/ombudsman.md` |
| Late registration refused, blocking estate administration | Late registration accepted with a written reason; the constitutional function is administrative recording |

## Citations

- Constitution, Article 5(11)(i) (civil registration of deaths as administrative record)
- Constitution, Article 2(7)(c) (data portability right for personal data held by government)
- Ordinary Statute 3004 (Data Protection and Privacy Act, in `en/national/statutes/03-commercial-and-business.md`)
- Ordinary Statute 2004 (Criminal Code, cross-referenced for suspicious death handling, in `en/national/statutes/02-criminal-civil-procedural.md`)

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
