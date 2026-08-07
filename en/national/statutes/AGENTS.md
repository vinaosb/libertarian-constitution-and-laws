# en/national/statutes/

Statutes of the national legal code. 98 statutes total: 19 organic (3-digit numbers 700 through 718) and 79 ordinary (4-digit numbers 1001 through 7999), grouped into 7 subject-organized volume files.

## Files

| File | Subject | Primary statute ranges |
|---|---|---|
| `01-constitutional-and-electoral.md` | Constitutional structure and elections | Organic 700-718, Ordinary 1002-1003 |
| `02-criminal-civil-procedural.md` | Criminal and civil procedure | 2001-2007 |
| `03-commercial-and-business.md` | Commerce, contracts, business formation | 3001-3013 |
| `04-financial-regulation.md` | Banking, securities, insurance, telecommunications | 4001-4012 |
| `05-social-law.md` | Family, education, healthcare, labor | 5001-5012 |
| `06-environmental-and-natural-resources.md` | Environment, water, land use | 6001-6019 |
| `07-property-transport-admin.md` | Property, transport, general administration | 1001, 6401, 7001-7007, 7010-7014 |
| `README.md` | Index of all statutes by number | All ranges |

## The dual organizing principle (READ BEFORE PLACING A NEW STATUTE)

Two organizing principles apply and they do not always align. Confusing them causes misplaced statutes.

- **Statute numbers follow functional category ranges** defined in `docs/CONVENTIONS.md` Section 6: 1001-1999 foundations, 2001-2999 criminal and civil procedural, 3001-3999 commercial and business, 4001-4999 financial regulation and regulated industries, 5001-5999 social law, 6001-6999 environmental and natural resources, 7001-7999 property, transport, and general administration. Organic statutes use 700-718.
- **Volume files group statutes by traditional legal subject** (criminal, commercial, financial, environmental, etc.).

A new statute number is dictated by its functional category. Its file placement is dictated by its subject. A statute numbered 4501 (commerce range) about insurance regulation goes in `04-financial-regulation.md`, not `03-commercial-and-business.md`. Always verify both: number against `docs/CONVENTIONS.md`, file placement against the table above and `README.md`.

## File naming

Volume files use 2-digit subject prefixes (`01-` through `07-`). Statute numbers do NOT appear in filenames. The number is internal to the file as a section header: `### Organic Statute 701: ...` or `### Ordinary Statute 1001: ...`.

## Cross-reference format

- To an organic statute: `Organic Statute 701(15)` (never `OS 701 §15`).
- To an ordinary statute: `Ordinary Statute 1001(3)`.
- From another document to a statute here: same format, fully spelled out.

## Reserved and special ranges

- 8000-8999: reserved for future expansion. Do not assign.
- 9000-9999: emergency-only statutes with mandatory sunset clauses. Assignment requires explicit constitutional authorization.

## What lives elsewhere

- Universal drafting rules (no acronyms, no country references, no Latin, no dashes, numbers as words, modal verbs, defined terms, Flesch-Kincaid target): root `AGENTS.md`. Read it before drafting any clause.
- Functional category definitions and volume-to-category mapping: `docs/CONVENTIONS.md` Section 6.
- Legal code digit-count hierarchy and conflict resolution: `docs/LEGAL-NUMBERING.md`.
- Decision log per drafting wave (why a clause is worded a certain way): `.sisyphus/notepads/drafting/learnings.md`. Read the relevant wave before amending.
- Cross-reference validation: `.sisyphus/drafts/gates/gate-xref-count.ps1` and `.sisyphus/evidence/`.

## Gotchas

- After adding, removing, or renumbering a statute, run a cross-reference check across all seven document groups. The `evidence/` folder shows the format of past validation passes.
- Two files (`01-constitutional-and-electoral.md`, `06-environmental-and-natural-resources.md`) carry the highest cross-reference density in the framework (200-plus references each). Edit carefully.
- When inserting a statute between existing numbers, also update `README.md` index.
