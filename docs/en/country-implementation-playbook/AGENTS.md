# docs/en/country-implementation-playbook/

Practical implementation guidance for adopting countries. Translates constitutional mandates and statute requirements into actionable steps across fourteen framework areas and three adoption tiers.

## What this directory is for

The Playbook answers "how does a country actually adopt and operate this framework?" It bridges the gap between the legal text (what the law says) and operational reality (what a government must do). Each area guide provides tier-specific checklists, resource estimates, and dependency maps.

This is NOT legal text. It does not use operative language. It uses normal prose with practical guidance.

## Structure

```
docs/en/country-implementation-playbook/
├── coverage-matrix.md       Master acceptance artifact (14 areas × 3 tiers = 42 cells)
├── _template.md             Template for new area guides
├── 01-identity.md           Identity and civil registry implementation
├── 02-tax.md                Tax and revenue system
├── 03-currency.md           Currency board operations
├── 04-property.md           Property and land administration
├── 05-courts.md             Court system establishment
├── 06-police.md             Police and law enforcement
├── 07-prisons.md            Prison and incarceration
├── 08-military.md           Military and defense
├── 09-pensions.md           Pension system
├── 10-healthcare.md         Healthcare savings system
├── 11-customs.md            Customs and trade
├── 12-procurement.md        Procurement and transparency
├── 13-environment.md        Environmental monitoring
└── 14-infrastructure.md     Infrastructure and utilities
```

## The three adoption tiers

Every area guide covers three tiers of adoption:

| Tier | Label | Meaning |
|---|---|---|
| 1 | Foundational | Minimum viable implementation required to begin operating |
| 2 | Operational | Full implementation meeting all statutory requirements |
| 3 | Advanced | Optimized implementation exceeding minimums |

The coverage matrix tracks completion across all 42 cells (14 areas times 3 tiers).

## Conventions

- Area guides use normal prose, not operative legal language. No "shall," "may," or "must not."
- Each guide references specific statutes and articles by number (for example, "Organic Statute 701, Section 15").
- Checklists are practical, not legal. They describe what to do, not what the law requires.
- Resource estimates (staff, budget, timeline) are approximate ranges, not binding commitments.
- The `_template.md` file defines the structure that all area guides follow.

## What lives elsewhere

- Legal text that the Playbook implements: `en/national/`
- Technology catalog mapping statutes to software: `software/`
- Reference specifications (numbering, conventions): `docs/`
- Software module design documents: `software/docs/`
- Reference deployment configuration: `software/press-configs/`

## Gotchas

- The coverage matrix is the acceptance artifact. All 42 cells must be marked "covered" before the Playbook is complete. The `gate-coverage-matrix` gate validates this.
- Area guides reference the software catalog (`software/README.md`) for technology implementation. If a software module is renamed, update the Playbook reference.
- The Playbook was created in Wave 18 of the follow-on-implementation plan. Decision rationale is in `.sisyphus/notepads/drafting/learnings.md` under the Wave 18 section.
- When adding a new area guide, use `_template.md` as the starting structure and update `coverage-matrix.md` with the new area row.
