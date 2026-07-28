# Civil Status Correction

**Category**: Civil Registration Toolkit
**Governing provisions**: Constitution, Article 2(7); Ordinary Statute 3004 (Data Protection and Privacy Act, in `en/national/statutes/03-commercial-and-business.md`); Constitution, Article 5(11)(i)
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This document provides the operational instrument for correcting an error in a civil status record held by the civil registry. It covers the correction application, the evidence standard, the procedure for both administrative and court-supervised corrections, the timeline, the safeguards, and the downstream notifications. It applies to corrections of birth, death, partnership, and name records held in the civil registry. It does not cover substantive family-law matters (parental responsibility, adoption, annulment of a partnership) that require a court order in the first instance; where such an order exists, the registry records the correction upon receipt of the order. It collects only the data needed to identify the record, identify the error, and verify the correction.

## Toolkit framework

### Purpose

A civil status correction produces the official administrative record that an entry in the civil registry has been amended because the original entry contained a factual error, the original entry has been overtaken by a later event, or a court has ordered a change. The correction preserves the original entry with a cross-reference to the corrected entry, so the audit trail is never broken. This record supports the citizen's access right under Constitution, Article 2(7) and the correction right under Ordinary Statute 3004, and it triggers downstream notifications to any registry that relied on the original entry (property registry, financial accounts, education records).

### When to use

Use this instrument when a Person, a parent, a personal representative, or a registrant identifies an error in a civil status record, or when a court order requires a civil status record to be amended. Common examples include a misspelled name, a wrong date of birth, a wrong date of death, a wrong parent identifier, or an outdated address after a name change. Use the court-supervised variant in step six below where the correction concerns parentage, sex recorded at birth, or any field that affects the legal status of a third party.

### The instrument

- Instrument type: civil status correction application form, paired with an annotated civil registry entry that retains the original text and adds the corrected text with a date stamp.
- Registrant (the person filing): the Person to whom the record relates, a parent or guardian of a minor child to whom the record relates, the personal representative of a deceased person to whom the record relates, or a registry staff member initiating an internal correction of a typographical error.
- Event type: administrative correction (variant: court-supervised correction).
- Event date and location: date of filing; civil registry office for the district that holds the original record.
- Data fields collected (minimal set, no others collected):
    - Identifier of the record being corrected (registration number, name on the record, date of the event)
    - Identifier of the applicant, with the relationship to the person to whom the record relates
    - The specific field or fields to be corrected
    - The corrected text for each field
    - Supporting evidence: a sworn statement from the applicant, and one or more of the following as applicable (a medical certificate, a court order, a property registry extract, a contemporaneous document predating the original entry)
    - For an internal typographical correction initiated by staff: a brief written explanation of how the error arose
- Sensitive field protection: any correction that affects parentage, sex recorded at birth, or a witness protection annotation receives field-level access control under Ordinary Statute 3004. Public extracts list only the corrected text; the original text remains accessible only to the persons entitled to a full copy.
- Citizen access rights: the Person to whom the record relates, and the other persons entitled to a full copy of the underlying record, may obtain a full copy of the corrected entry and the original entry at any time under Constitution, Article 2(7).
- Correction rights: the right to obtain correction of inaccurate personal data is set out in Ordinary Statute 3004: "A data subject shall have the right to obtain the correction of inaccurate personal data held by any government entity or government-licensed entity. The data controller shall complete the correction within thirty days of receiving the request and supporting evidence."
- Certification authority: [TO BE DETERMINED BY ADOPTING COUNTRY] civil registry office for the district that holds the original record; for court-supervised corrections, the court of competent jurisdiction described in the Civil Procedure Act (Ordinary Statute 2001).
- Correction deadline: within thirty days of receipt of a complete application and supporting evidence, in line with Ordinary Statute 3004. Complex corrections requiring court action follow the court's timeline.
- Record format: machine-readable per Constitution, Article 2(7), with the original and corrected text both retained in the same entry.
- Retention period: permanent. The original text is never deleted.

### Step-by-step application

1. The applicant identifies the error in the civil status record and gathers the supporting evidence listed above.
2. The applicant submits the correction application form, in person or through the digital identity portal, to the civil registry office for the district that holds the original record.
3. Registry staff verify the identity of the applicant, confirm the form is complete, and confirm that the supporting evidence is attached.
4. Registry staff assess whether the correction is administrative (typographical error, date or address update) or court-supervised (parentage, sex recorded at birth, status of a third party). Administrative corrections proceed at step five. Court-supervised corrections proceed at step six.
5. For an administrative correction, registry staff record the correction within thirty days of receipt, retain the original text with a cross-reference to the corrected text, and apply field-level access controls to any sensitive field.
6. For a court-supervised correction, registry staff refer the applicant to the court of competent jurisdiction under Ordinary Statute 2001. Upon receipt of the court order, registry staff record the correction, retain the original text with a cross-reference, and apply field-level access controls.
7. Registry staff transmit a notification of the correction to any other registry that relied on the original entry, including the property registry under Ordinary Statute 7004 where the corrected person is a registered owner of a parcel.
8. Registry staff issue a certified copy of the corrected entry to the applicant, free of charge, and provide a machine-readable extract under Constitution, Article 2(7).

### Citation basis

The data access and portability rights derive from Constitution, Article 2(7)(c): "Every Person has the right to obtain a copy of all personal data held by any government authority in a structured, commonly used, and machine-readable format." The correction right derives from Ordinary Statute 3004. The civil registration function within which corrections operate derives from Constitution, Article 5(11)(i). The privacy protections for sensitive fields derive from Ordinary Statute 3004. The downstream notification to the property registry derives from Ordinary Statute 7004.

### Recordkeeping

The civil registry office for the district that holds the original record retains the original entry, the correction application, the supporting evidence, and the annotated corrected entry, with all items retained permanently in machine-readable format. The original text is never deleted. The national civil registry database maintains a replicated copy. Each access is logged for the period specified in Ordinary Statute 3004. The applicant and the other persons entitled to a full copy of the underlying record may request a full copy or a machine-readable extract of both the original and the corrected text at any time under Constitution, Article 2(7)(c).

## Incentive and loophole guardrails

| Risk | Counter-mechanism |
|---|---|
| Correction refused to suppress a citizen's access right | Mandatory thirty-day completion deadline in Ordinary Statute 3004; refusal is reviewable by the ombudsman described in `docs/en/branch-operations-manuals/ombudsman.md` |
| Sensitive field correction (parentage, sex recorded at birth) processed administratively without court oversight | Step six routes status-affecting corrections to the court of competent jurisdiction under Ordinary Statute 2001 |
| Original text overwritten or deleted, breaking the audit trail | Permanent retention of both the original and corrected text with a cross-reference; no deletion of historical entries |
| Correction used to defraud a creditor or a third party who relied on the original entry | Downstream notification to every registry that relied on the original entry; full audit trail searchable by either version |
| Property title held under the original entry not updated, breaking indefeasibility under Ordinary Statute 7004 | Mandatory notification from the civil registry to the property registry under step seven |
| Correction of a third party's record by an applicant with no relationship to that person | Applicant identity and relationship verification at step three; only the Person, a parent or guardian, or a personal representative may file |
| Registry staff access correction records without a logged purpose | Mandatory access logging under Ordinary Statute 3004; audit under `docs/en/anti-corruption-toolkit/agency-audit-checklist.md` |
| Applicant charged a fee that excludes low-income applicants | First certified copy of the corrected entry free of charge; additional copies at cost-based fees published in the fee schedule |
| Witness protection annotation exposed through a correction filing | Field-level access control under Ordinary Statute 3004; the annotation is visible only to the protected person and authorized staff |
| Internal staff correction used to alter records without external review | Step one requires a written explanation of how the error arose; the audit trail records the staff member who initiated the correction |

## Citations

- Constitution, Article 2(7)(c) (data portability right for personal data held by government)
- Constitution, Article 5(11)(i) (civil registration as administrative record)
- Ordinary Statute 3004 (Data Protection and Privacy Act, in `en/national/statutes/03-commercial-and-business.md`)
- Ordinary Statute 2001 (Civil Procedure Act, cross-referenced for court-supervised corrections, in `en/national/statutes/02-criminal-civil-procedural.md`)
- Ordinary Statute 7004 (Property Registration Act, cross-referenced for title update on correction, in `en/national/statutes/07-property-transport-admin.md`)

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
