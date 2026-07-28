# docs/en/civil-registration-toolkit/

Production-ready documents for birth registration, death registration, marriage and partnership registration, name changes, civil status corrections, and vital records certification. Civil registry staff, local officials, and citizens use these to manage vital events under the constitutional framework.

## What this directory is for

Civil registration is among the most common citizen-state interactions. The framework enumerates it as a collective function and pairs it with data access and correction rights. This directory provides the operational documents that administer vital events registration.

Each document covers a specific vital event or procedure. The documents enforce minimal data collection, citizen access to their own records, correction rights, and privacy of sensitive fields. Registration procedures are straightforward and accessible, with clear timelines and documentation requirements.

## Structure

```
docs/en/civil-registration-toolkit/
├── _template.md                          Structural skeleton for all documents here
├── birth-registration.md                 Birth recording procedures
├── death-registration.md                 Death recording procedures
├── marriage-partnership-registration.md  Marriage and partnership recording
├── name-change.md                        Legal name change procedures
├── civil-status-correction.md            Record correction and amendment
└── vital-records-certification.md        Certified copy issuance
```

## Conventions

Follow the parent `docs/en/AGENTS.md` conventions. Additional rules for this category:

- Every document affirms citizen access to their own records and correction rights.
- Data collection is minimal, limited to what the registration requires.
- Sensitive fields (parentage, gender, medical cause of death) receive privacy protection.
- Each document cites its governing provisions: civil registration (Constitution, Article 5(11)(i)), family and partnership law (family-law statute in `en/national/statutes/05-social-law.md`), data access and correction (Constitution, Article 2(7) and Ordinary Statute 3004).
- Use `[TO BE DETERMINED BY ADOPTING COUNTRY]` for all country-specific values (registry office locations, form numbers, fee amounts).

## What lives elsewhere

- Legal text governing civil registration: `en/national/` (constitution, statutes)
- Family-law statute: `en/national/statutes/05-social-law.md`
- Data protection operational tools: `docs/en/privacy-data-protection/`
- Parent index: `docs/en/README.md`
- Template skeleton: `_template.md` in this directory

## Gotchas

- Civil registration collects sensitive personal data. Coordinate privacy protections with `docs/en/privacy-data-protection/` to avoid contradictions.
- Marriage and partnership registration references the family-law statute. Verify the statute covers the partnership types the framework recognizes before listing them.
- Name change procedures interact with property and identity records. Coordinate with `docs/en/property-land-administration/` for title updates.
- Do not expand data collection beyond what registration requires. The framework favors minimal data, not comprehensive surveillance.
