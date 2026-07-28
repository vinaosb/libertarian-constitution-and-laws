# Marriage and Partnership Registration

**Category**: Civil Registration Toolkit
**Governing provisions**: Constitution, Article 5(11)(i); Constitution, Article 2(7); Ordinary Statute 5004 (Family Law Act, in `en/national/statutes/05-social-law.md`); Ordinary Statute 3004 (Data Protection and Privacy Act)
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This document provides the operational instrument for registering a partnership (the framework's single legal form of registered union between two Adults) under the constitutional designation of civil registration as a collective function and under the Family Law Act, Ordinary Statute 5004. It covers the declaration of partnership, the registration procedure, the record fields, the safeguards, and the dissolution recording. It does not cover prenuptial agreements, custody, support, or property division, which belong in the Family Law Act itself and in the family-law documentation in `docs/en/court-justice-documents/`. It does not cover religious ceremonies, which the statute treats as having no legal effect unless a declaration of partnership is also filed. The constitution forbids any government definition of family structure and any benefits or penalties based on family composition, so registration produces an administrative record of a contract, not a status conferral.

## Toolkit framework

### Purpose

Partnership registration produces the official administrative record that two Adults have voluntarily entered into a registered partnership, on a specific date, with the legal consequences set out in Sections 4 through 9 of the Family Law Act. This record supports inheritance claims in the absence of a will, default property rules, hospital visitation, and access to records under Constitution, Article 2(7). The record is administrative only. The framework permits any two Adults to register, without regard to gender, religion, or any other characteristic, and the registry treats every application identically.

### When to use

Use this instrument when two Adults choose to register a partnership. Use the dissolution variant in step seven below when the parties dissolve a registered partnership by mutual written agreement. A petitioned dissolution (without mutual consent) follows the court procedure set out in the Family Law Act and is recorded in the civil registry upon receipt of the court order.

### The instrument

- Instrument type: declaration of partnership (single form, used both for formation and, with a different filing, for dissolution).
- Registrants (the persons filing): the two Adults entering the partnership, in person. Both parties appear, or both parties authenticate through the digital identity portal described in `docs/en/digital-government-standards/digital-identity-implementation.md`. No third-party proxy filing is accepted.
- Event type: formation of registered partnership (variant: dissolution by mutual agreement).
- Event date and location: date and place of filing; date of intended effect, which is the date of filing.
- Data fields collected (minimal set, no others collected):
    - Full name and identifier of each party
    - Date of birth of each party (age verification against the Adult threshold in Constitution, Article 3)
    - Current address of each party
    - A declaration, signed or digitally authenticated by each party, that the party enters the partnership voluntarily, that the party is not currently in a registered partnership with another person, and that the party has reached the age of capacity (with proof of parental consent or court order if either party is aged sixteen or seventeen)
    - Reference to any prenuptial agreement filed with the property registry under Ordinary Statute 7004
- Sensitive field protection: any health, prior-relationship, or parental-consent annotation receives field-level access control under Ordinary Statute 3004. Public extracts list only the names of the parties and the date of registration.
- Citizen access rights: each party may obtain a full copy of the partnership record under Constitution, Article 2(7).
- Correction rights: any error in a partnership record is correctable through the procedure in `civil-status-correction.md`.
- Certification authority: [TO BE DETERMINED BY ADOPTING COUNTRY] civil registry office for the district where the parties choose to file.
- Registration deadline: registration is recorded upon receipt of the declaration. The Family Law Act provides that "no government approval, waiting period, or blood test shall be required."
- Record format: machine-readable per Constitution, Article 2(7), stored in the national civil registry database and indexed against the property registry where a prenuptial agreement is referenced.
- Retention period: permanent. A dissolved partnership remains on the register with a dissolution annotation.

### Step-by-step application

1. The two parties confirm they meet the capacity requirements in Constitution, Article 3 and Section 5 of the Family Law Act. A party aged sixteen or seventeen obtains the written consent of each parent or legal guardian, or, if a parent refuses, a court order.
2. The parties appear together at a civil registry office, or both authenticate through the digital identity portal, and submit the declaration of partnership.
3. Registry staff verify the identity and age of each party and check the existing register to confirm that neither party is currently in an undissolved partnership.
4. Registry staff record the entry in machine-readable format, assign a registration number, and apply field-level access controls to any sensitive field.
5. Registry staff issue a certified copy of the registration to each party, free of charge.
6. For dissolution by mutual agreement, the parties file a joint written agreement to dissolve. Registry staff record the dissolution and note that it takes effect after the thirty-day waiting period set by Section 3(d) of the Family Law Act.
7. For dissolution without mutual consent, registry staff record the dissolution upon receipt of a court order issued under Section 3(e) of the Family Law Act and provide a certified copy to each party.

### Citation basis

The civil registration function derives from Constitution, Article 5(11)(i). The substantive rules on capacity, formation, and dissolution derive from Sections 3, 5, and 6 of the Family Law Act, Ordinary Statute 5004. The data access right of each party derives from Constitution, Article 2(7)(c). The privacy protections for sensitive fields derive from Ordinary Statute 3004.

The constitution states: "No government definition of family structure shall exist. No benefits or penalties based on family composition shall exist." The Family Law Act states: "Any two Adults may register a partnership by filing a declaration of partnership with the civil registry. The registry shall record the partnership upon receipt of the declaration and verification of the identities and ages of the parties. No government approval, waiting period, or blood test shall be required."

### Recordkeeping

The civil registry office for the district of filing holds the original declaration and any later dissolution filing. The national civil registry database maintains a replicated copy in machine-readable format, cross-referenced to the property registry entry for any prenuptial agreement and to the birth records of the parties. Retention is permanent, including after dissolution. Each access is logged for the period specified in Ordinary Statute 3004. Each party may request a full copy or a machine-readable extract at any time under Constitution, Article 2(7)(c).

## Incentive and loophole guardrails

| Risk | Counter-mechanism |
|---|---|
| Registry refuses to register a partnership based on the gender, religion, or status of the parties | Constitution, Article 5(11)(i) forbids benefits or penalties based on family composition; Family Law Act permits any two Adults to register; refusal is reviewable by the ombudsman and the Constitutional Court |
| Registry imposes a waiting period, blood test, or approval step not authorized by the Family Law Act | Family Law Act, Section 3(a) explicitly removes these requirements; staff training and audit enforce the limit |
| Sensitive data (health, prior relationships) exposed on public extracts | Field-level access control under Ordinary Statute 3004; public extracts list only names and date of registration |
| A party enters a second partnership without dissolving the first | Mandatory check of the existing register at filing; a false declaration is actionable under the fraud provisions of the criminal law |
| One party trapped in a partnership by the refusal of the other to consent to dissolution | Section 3(e) of the Family Law Act permits court-ordered dissolution after six months of separation, with no showing of fault |
| Children of the parties lose identity or inheritance rights because the partnership is recorded only administratively | Birth registration under `birth-registration.md` records parentage independently; inheritance in the absence of a will follows Section 6 of the Family Law Act |
| Third-party proxy filing used to register a partnership without the genuine consent of one party | Both parties appear in person or both authenticate through the digital identity portal; no third-party proxy filing accepted |
| Registry staff access partnership records without a logged purpose | Mandatory access logging under Ordinary Statute 3004; audit under `docs/en/anti-corruption-toolkit/agency-audit-checklist.md` |

## Citations

- Constitution, Article 5(11)(i) (civil registration of marriages as administrative record; prohibition on government definition of family structure and on benefits or penalties based on family composition)
- Constitution, Article 2(7)(c) (data portability right for personal data held by government)
- Ordinary Statute 5004 (Family Law Act, in `en/national/statutes/05-social-law.md`)
- Ordinary Statute 3004 (Data Protection and Privacy Act, in `en/national/statutes/03-commercial-and-business.md`)
- Ordinary Statute 7004 (Property Registration Act, cross-referenced for prenuptial agreement filing, in `en/national/statutes/07-property-transport-admin.md`)

## Completeness checklist

- [ ] Title block complete with category, governing provisions, and jurisdiction
- [ ] Purpose and scope section written with one paragraph minimum
- [ ] Toolkit framework section includes all six subsections (purpose, when to use, instrument, step-by-step, citation basis, recordkeeping)
- [ ] Instrument fields filled with [TO BE DETERMINED BY ADOPTING COUNTRY] for country-specific values
- [ ] Citizen correction right and minimal data collection affirmed
- [ ] Non-discriminatory application affirmed (any two Adults, without regard to gender, religion, or status)
- [ ] Incentive and loophole guardrails section enumerates risks with counter-mechanisms
- [ ] Citations section lists every governing provision by exact number
- [ ] No operative legal language outside quotation marks
- [ ] No acronyms, country references, Latin terms, em dashes, or en dashes
- [ ] Numbers written out as words in narrative text
