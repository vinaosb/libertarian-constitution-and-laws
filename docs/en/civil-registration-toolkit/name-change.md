# Legal Name Change

**Category**: Civil Registration Toolkit
**Governing provisions**: Constitution, Article 5(11)(i); Constitution, Article 2(7); Ordinary Statute 7004 (Property Registration Act, in `en/national/statutes/07-property-transport-admin.md`); Ordinary Statute 3004 (Data Protection and Privacy Act)
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This document provides the operational instrument for recording a legal change of personal name in the civil registry under the constitutional designation of civil registration as a collective function. It covers the application form, the procedure, the timeline, the record fields, the safeguards, and the downstream notifications that follow a name change. It does not cover name changes imposed by court order in adoption or parental responsibility matters (handled under the Family Law Act, Ordinary Statute 5004), nor does it cover the underlying property title mechanics (handled by the property registry under Ordinary Statute 7004). The record produced here is the authoritative civil source of the new name, against which other registries are updated.

## Toolkit framework

### Purpose

A legal name change produces the official administrative record that a Person has chosen a new name, with effect from a specific date. This record supports updates to birth records, partnership records, property titles under Ordinary Statute 7004, contracts, financial accounts, and any other instrument recorded under the old name. The framework treats a name as a personal identifier chosen by the Person, not as a state assignment. The civil registry records the change and notifies downstream registries; it does not approve or veto the new name on substantive grounds.

### When to use

Use this instrument when an Adult chooses to change the Adult's personal name, or when a parent or guardian changes the name of a minor child in circumstances set out in the Family Law Act. Use the court-ordered variant when a court directs a name change as part of an adoption order, a parental responsibility order, or a witness protection arrangement, in which case the civil registry records the change upon receipt of the order.

### The instrument

- Instrument type: name change application form, paired with an updated civil registry entry that shows both the prior name and the new name.
- Registrant (the person filing): the Adult changing the Adult's own name, in person or through the digital identity portal. For a minor child, the parent or guardian with authority under the Family Law Act. For a court-ordered change, the court that issued the order transmits the order directly to the registry.
- Event type: voluntary name change by an Adult (variants: parental name change for a minor child; court-ordered name change).
- Event date and location: date of filing; civil registry office for the district of the applicant's current residence.
- Data fields collected (minimal set, no others collected):
    - Full current name of the applicant
    - Full new name of the applicant, in the same script and language conventions used for civil records in the adopting country
    - Identifier of the applicant (civil registry identifier on the existing birth or other primary record)
    - A declaration, signed or digitally authenticated by the applicant, that the applicant is changing the applicant's name voluntarily and not for the purpose of fraud or evasion of a legal obligation
    - For a minor child: identifier of the child and the consent of each parent or guardian with authority under the Family Law Act, or a court order substituting for that consent
    - For a court-ordered change: reference to the court order
- Sensitive field protection: any witness protection annotation or parental consent conflict annotation receives field-level access control under Ordinary Statute 3004. Public extracts list the new name and the effective date only.
- Citizen access rights: the applicant may obtain a full copy of the name change record at any time under Constitution, Article 2(7).
- Correction rights: any error in a name change record is correctable through the procedure in `civil-status-correction.md`. A subsequent reversal of a name change follows the same instrument as the original change.
- Certification authority: [TO BE DETERMINED BY ADOPTING COUNTRY] civil registry office for the district of the applicant's current residence.
- Registration deadline: registration is recorded within five business days of receipt of a complete application. No investigation or publication waiting period is required, except that the registry notifies the property registry under Ordinary Statute 7004 of any change affecting a registered owner of a parcel.
- Record format: machine-readable per Constitution, Article 2(7), stored in the national civil registry database and indexed against the applicant's existing records.
- Retention period: permanent. The prior name remains on the register with a cross-reference to the new name.

### Step-by-step application

1. The applicant confirms the new name, ensures it is recordable in the script and language conventions used by the civil registry, and gathers the minimal data listed above.
2. The applicant submits the name change application form, in person or through the digital identity portal, to the civil registry office for the district of current residence.
3. Registry staff verify the identity of the applicant and confirm the form is complete. No investigation of the new name's content, meaning, or social acceptability is performed.
4. Registry staff record the change in machine-readable format, retain the prior name with a cross-reference, and apply field-level access controls to any sensitive annotation.
5. Registry staff issue a certificate of name change to the applicant, free of charge, and provide a machine-readable extract under Constitution, Article 2(7).
6. Registry staff transmit a notification, with the applicant's new name and the cross-reference to the prior name, to the property registry under Ordinary Statute 7004, so that any certificate of title held under the prior name is updated to reflect the new name.
7. Registry staff log the change and every downstream notification in the access log maintained under Ordinary Statute 3004.

### Citation basis

The civil registration function derives from Constitution, Article 5(11)(i). The data access right of the applicant derives from Constitution, Article 2(7)(c). The privacy protections for sensitive annotations derive from Ordinary Statute 3004. The downstream notification to the property registry derives from Ordinary Statute 7004, which provides that "a Person whose name is recorded on the certificate of title as the owner of a parcel is the legal owner of that parcel, and the title shall be indefeasible." To preserve that indefeasibility after a name change, the certificate of title is updated on notification from the civil registry.

### Recordkeeping

The civil registry office for the district of current residence holds the original application and the updated entry, with both the prior name and the new name retained and cross-referenced. The national civil registry database maintains a replicated copy in machine-readable format. Retention is permanent. Each access is logged for the period specified in Ordinary Statute 3004. The applicant may request a full copy or a machine-readable extract at any time under Constitution, Article 2(7)(c).

## Incentive and loophole guardrails

| Risk | Counter-mechanism |
|---|---|
| Registry refuses a name change on substantive grounds (social acceptability, political content) | Framework treats names as personal identifiers chosen by the Person; staff review is limited to script and language recordability; refusal is reviewable by the ombudsman |
| Name change used to evade a legal obligation or defraud a creditor | Declaration of voluntary, non-fraudulent purpose required at filing; the cross-reference between prior and new name is permanent and searchable by either name; creditors and the court retain access under Constitution, Article 2(7) and Ordinary Statute 3004 |
| Property title held under prior name not updated, breaking indefeasibility | Mandatory notification from the civil registry to the property registry under Ordinary Statute 7004 within the five-business-day recording window |
| Sensitive witness protection annotation exposed on public extracts | Field-level access control under Ordinary Statute 3004; public extracts list the new name and the effective date only |
| Minor child's name changed without the consent of a parent or guardian | Both-parent or guardian consent required at filing, or a court order substituting for that consent; absence of consent blocks recording |
| Applicant charged a fee that excludes low-income applicants | Certificate of name change issued free of charge; any additional copies at cost-based fees published in the fee schedule |
| Registry staff access name change records without a logged purpose | Mandatory access logging under Ordinary Statute 3004; audit under `docs/en/anti-corruption-toolkit/agency-audit-checklist.md` |
| Prior name purged, breaking audit trails | Permanent retention of the prior name with a cross-reference to the new name; no deletion of historical entries |
| Multiple name changes used to obscure identity | Full chain of cross-references retained permanently; a single search by any prior name returns the full chain |

## Citations

- Constitution, Article 5(11)(i) (civil registration as administrative record)
- Constitution, Article 2(7)(c) (data portability right for personal data held by government)
- Ordinary Statute 7004 (Property Registration Act, cross-referenced for title update on name change, in `en/national/statutes/07-property-transport-admin.md`)
- Ordinary Statute 3004 (Data Protection and Privacy Act, in `en/national/statutes/03-commercial-and-business.md`)
- Ordinary Statute 5004 (Family Law Act, cross-referenced for parental consent in minor child name changes, in `en/national/statutes/05-social-law.md`)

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
