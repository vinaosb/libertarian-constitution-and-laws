# docs/en/records-and-standards/

Production-ready documents for records retention scheduling, weights and measures metrology, official forms library indexing, plain-language drafting guidance, and document classification. Records managers, standards officers, and drafting staff across all government institutions use these cross-cutting standards under the constitutional framework.

## What this directory is for

Every other category in the documentation suite depends on shared standards for records, measurement, forms, language, and classification. This directory provides those cross-cutting standards. Without them, each category would reinvent retention rules, measurement baselines, and classification schemes independently.

The framework sets specific retention periods (for example, statistical data is retained for one hundred years per Ordinary Statute 7013) and a data-classification model tied to specific legal exemptions. These documents translate those requirements into operational schedules, indexes, and guides that every government institution applies consistently.

## Structure

```
docs/en/records-and-standards/
├── _template.md                        Structural skeleton for all documents here
├── records-retention-schedule.md       Retention periods by record type
├── weights-measures-metrology.md       Measurement standards and calibration
├── official-forms-library-index.md     Master index of government forms
├── plain-language-drafting-guide.md    Readability and clarity standards
└── document-classification-guide.md    Classification tied to legal exemptions
```

## Conventions

Follow the parent `docs/en/AGENTS.md` conventions. Additional rules for this category:

- Retention schedules balance minimalism with statutory mandates. No record is kept longer than the law requires, and no record is destroyed before its mandated period ends.
- Document classification maps to specific legal exemptions in Constitution, Article 2(16) and Ordinary Statute 3004. No classification level exists without a legal basis.
- Plain-language drafting targets the Flesch-Kincaid grade level specified in the root `AGENTS.md`.
- Each document cites its governing provisions: statistics and census retention (Ordinary Statute 7013), data classification (Constitution, Article 2(16) and Ordinary Statute 3004), transparency default (Constitution, Article 2(16)).
- Use `[TO BE DETERMINED BY ADOPTING COUNTRY]` for all country-specific values (form numbers, office names, local calibration references).

## What lives elsewhere

- Legal text governing records and standards: `en/national/` (constitution, statutes)
- Data protection operational tools: `docs/en/privacy-data-protection/`
- Drafting conventions and readability rules: root `AGENTS.md`
- Parent index: `docs/en/README.md`
- Template skeleton: `_template.md` in this directory

## Gotchas

- Retention periods are statutory, not discretionary. The one-hundred-year statistical data retention comes from Ordinary Statute 7013. Verify each period against its statute.
- Document classification has no default confidential tier. Every classification level traces to a specific legal exemption. Do not invent classification categories.
- The plain-language drafting guide applies to all documentation suite documents, not just legal text. Coordinate with the Flesch-Kincaid target in root `AGENTS.md`.
- The forms library index references forms across all thirty-five categories. Update the index when any category adds or removes a form.
