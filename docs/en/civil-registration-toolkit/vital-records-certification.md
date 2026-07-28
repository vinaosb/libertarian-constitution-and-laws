# Vital Records Certification

**Category**: Civil Registration Toolkit
**Governing provisions**: Constitution, Article 5(11)(i); Constitution, Article 2(7); Ordinary Statute 3004 (Data Protection and Privacy Act, in `en/national/statutes/03-commercial-and-business.md`)
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This document provides the operational instrument for issuing certified copies of civil registry entries (birth, death, partnership, name change, and corrected records) and for issuing certified extracts of those entries. It covers the application, the identity verification, the two extract tiers (full and public), the timeline, the fees, the safeguards against fraud, and the safeguards against extract misuse. It does not cover apostille or consular legalization of certified copies for use abroad, which belong in `docs/en/international-relations-toolkit/consular-services-procedures.md` and `docs/en/notarial-authentication-toolkit/`. It collects only the data needed to identify the record and verify the entitlement of the requester.

## Toolkit framework

### Purpose

A certified copy or certified extract is the official proof that a civil status event was recorded in the civil registry, on a specific date, with specific content. It supports passport application, school enrolment, employment verification, inheritance claims, pension and insurance claims, marriage or partnership registration in another jurisdiction, and any other transaction that requires proof of a vital event. This record upholds the citizen access right under Constitution, Article 2(7) while protecting sensitive fields from disclosure to parties without entitlement under Ordinary Statute 3004.

### When to use

Use this instrument whenever a Person, a parent or guardian, a personal representative, or a person with a documented legal need requests a certified copy or certified extract of a civil registry entry. Use the full extract variant only where the requester is entitled to one under the rules below. Use the public extract variant where the requester is not entitled to the full extract or does not need the sensitive fields.

### The instrument

- Instrument type: certified copy (a complete reproduction of the entry as held in the civil registry) or certified extract (a selected subset of fields from the entry, with the registry's certification that the extract is faithful to the entry).
- Registrant (the person filing): the Person to whom the record relates; a parent or guardian of a minor child to whom the record relates; the personal representative of a deceased person to whom the record relates; a person authorized in writing by any of the foregoing; or a person with a documented legal need (a court order, a contract evidencing a legitimate interest, a regulator's request within the scope of Ordinary Statute 3004).
- Event type: certified copy issuance (variants: full extract; public extract; machine-readable extract under Constitution, Article 2(7)).
- Event date and location: date of issue; civil registry office for the district that holds the original record, or the central certification desk of the national civil registry database.
- Data fields collected from the requester (minimal set, no others collected):
    - Identifier of the record requested (registration number, name on the record, date of the event)
    - Identifier of the requester, with the relationship to the person to whom the record relates
    - The tier requested (full extract or public extract)
    - For a third-party requester: the documentary basis of the entitlement (written authorization, court order, contract, regulator's request)
    - The format requested (paper certified copy, digitally signed certified copy, machine-readable extract under Constitution, Article 2(7))
- Two extract tiers:
    - Full extract: contains every field on the entry, including sensitive fields (parentage, sex recorded at birth, medical cause of death, witness protection annotations). Available only to the persons entitled to a full copy under the rules below.
    - Public extract: contains the non-sensitive fields (name, date and place of the event, registration number, date of registration). Available to any requester who can identify the record, subject to the volume limits below.
- Sensitive field protection: full extract issuance is logged separately under Ordinary Statute 3004, with the requester identity, the date, the purpose declared, and the field set released. Public extracts never contain sensitive fields.
- Citizen access rights: the Person to whom the record relates has an unconditional right to a full copy or a machine-readable extract under Constitution, Article 2(7). Other persons entitled to a full copy include a parent or guardian of a minor child, the personal representative of a deceased person, and a person authorized in writing by the foregoing.
- Correction rights: an extract that misrepresents the underlying entry is re-issuable without charge through the procedure in `civil-status-correction.md`.
- Certification authority: [TO BE DETERMINED BY ADOPTING COUNTRY] civil registry office for the district that holds the original record; or the central certification desk of the national civil registry database for digital requests.
- Issuance deadline: within five business days of receipt of a complete application for paper certified copies; within one business day for digitally signed certified copies; within one business day for machine-readable extracts under Constitution, Article 2(7).
- Record format: machine-readable per Constitution, Article 2(7), with a digital signature that meets the standard in Constitution, Article 2(7)(a).
- Retention period: the issuance log is retained permanently. Each certified copy and extract is registered in the issuance log with a unique certificate number.

### Step-by-step application

1. The requester identifies the record and confirms the tier required (full extract or public extract).
2. The requester submits the certified copy or extract application form, in person or through the digital identity portal, with the minimal data listed above.
3. Registry staff verify the identity of the requester and confirm the entitlement: an unconditional right for the Person to whom the record relates; a derived right for parents, guardians, personal representatives, and authorized persons; a documented legal need for any other third party.
4. Registry staff apply field-level access controls: the full extract is released only to entitled requesters; the public extract omits sensitive fields for any other requester.
5. Registry staff issue the certified copy or extract in the requested format, with a digital signature that meets the standard in Constitution, Article 2(7)(a) and a unique certificate number recorded in the issuance log.
6. Registry staff log every release of a full extract in the separate access log under Ordinary Statute 3004, with the requester identity, the date, the purpose declared, and the field set released.
7. Registry staff apply volume limits to public extract requests from any requester who is not the Person to whom the record relates: no more than ten public extracts of any one record in any rolling twelve-month period, with higher volume referred to the audit office under `docs/en/anti-corruption-toolkit/agency-audit-checklist.md`.

### Citation basis

The civil registration function derives from Constitution, Article 5(11)(i). The data access and portability rights derive from Constitution, Article 2(7). The digital signature standard derives from Constitution, Article 2(7)(a): "A digital signature that meets the standards prescribed by statute shall have the same legal effect as a handwritten signature for all purposes under law." The data portability right derives from Constitution, Article 2(7)(c). The privacy protections for sensitive fields and the access logging derive from Ordinary Statute 3004.

### Recordkeeping

The civil registry office for the district that holds the original record retains the issuance application, the entitlement verification, and the issuance log. The national civil registry database maintains a replicated copy of the issuance log in machine-readable format, including the unique certificate number, the requester identity, the date of issue, the tier issued, and the field set released. Retention is permanent. Each access is logged for the period specified in Ordinary Statute 3004. The Person to whom the record relates may request a list of all issuances of their own record at any time under Constitution, Article 2(7)(c).

## Incentive and loophole guardrails

| Risk | Counter-mechanism |
|---|---|
| Full extract issued to a requester without entitlement | Identity and entitlement verification at step three; field-level access control at step four; refusal is reviewable by the ombudsman |
| Sensitive fields (parentage, medical cause of death) exposed on public extracts | Two-tier extract structure; public extracts omit sensitive fields by design |
| Volume harvesting of public extracts to build a population dossier | Volume limit of ten public extracts of any one record in a rolling twelve-month period for third-party requesters; higher volume referred to the audit office |
| Issuance log incomplete, breaking the audit trail | Permanent retention of the issuance log with a unique certificate number per copy issued |
| Person denied access to their own record or to a list of who has requested it | Unconditional access right under Constitution, Article 2(7)(c); reviewable by the ombudsman |
| Fees set to exclude low-income applicants from obtaining proof of their own vital events | First certified copy and first machine-readable extract free of charge for the Person to whom the record relates; additional copies at cost-based fees published in the fee schedule |
| Counterfeit certified copies accepted as genuine | Digital signature standard under Constitution, Article 2(7)(a); paper certified copies carry the registry's seal and a verifiable certificate number |
| Registry staff access issuance logs without a logged purpose | Mandatory access logging under Ordinary Statute 3004; audit under `docs/en/anti-corruption-toolkit/agency-audit-checklist.md` |
| Certificates priced as a revenue stream rather than a cost-recovery service | Fee schedule published and capped at cost-recovery; fee increases subject to the consultation process in `docs/en/anti-corruption-toolkit/agency-audit-checklist.md` |
| Machine-readable extracts issued without the citizen's authorization | Machine-readable extracts of full records issued only to the Person to whom the record relates or to a person authorized in writing |

## Citations

- Constitution, Article 5(11)(i) (civil registration as administrative record)
- Constitution, Article 2(7)(a) (digital signatures with the same legal effect as handwritten signatures)
- Constitution, Article 2(7)(c) (data portability right for personal data held by government)
- Ordinary Statute 3004 (Data Protection and Privacy Act, in `en/national/statutes/03-commercial-and-business.md`)

## Completeness checklist

- [ ] Title block complete with category, governing provisions, and jurisdiction
- [ ] Purpose and scope section written with one paragraph minimum
- [ ] Toolkit framework section includes all six subsections (purpose, when to use, instrument, step-by-step, citation basis, recordkeeping)
- [ ] Instrument fields filled with [TO BE DETERMINED BY ADOPTING COUNTRY] for country-specific values
- [ ] Citizen correction right and minimal data collection affirmed
- [ ] Two extract tiers (full and public) and the access logging for full extracts affirmed
- [ ] Incentive and loophole guardrails section enumerates risks with counter-mechanisms
- [ ] Citations section lists every governing provision by exact number
- [ ] No operative legal language outside quotation marks
- [ ] No acronyms, country references, Latin terms, em dashes, or en dashes
- [ ] Numbers written out as words in narrative text
