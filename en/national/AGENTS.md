# en/national/

National-level legal text. This directory contains the supreme law of the framework (constitution and annexes), all national statutes (organic and ordinary), the treaty implementation guide, and executive regulations.

## Structure

```
en/national/
├── constitution/    Thirteen articles plus consolidated copy (8 files)
├── annexes/         Fourteen annexes across five files
├── statutes/        Eighty-eight statutes across seven volumes (10 files)
├── treaties/        Treaty implementation guide, three tiers (6 files)
└── regulations.md   Executive regulations (single file)
```

Each subdirectory has its own AGENTS.md with domain-specific guidance. Read the relevant one before working in that area.

## Subdirectory cross-references

| Subdirectory | AGENTS.md | Key concern |
|---|---|---|
| `constitution/` | Yes (51 lines) | Dual-edit rule: modular files and consolidated copy must stay synchronized |
| `annexes/` | Yes (42 lines) | Annexes are co-supreme with constitution. Protected annexes cannot be amended. |
| `statutes/` | Yes (54 lines) | Dual organizing principle: category ranges vs subject volumes. Easy to misplace. |
| `treaties/` | Yes (38 lines) | Three priority tiers. Implementation guide format, not ratification text. |

## Legal hierarchy within national/

1. Constitution and Annexes (supreme, 1-2 digit numbers)
2. Treaties (3 digit, 100-699)
3. Organic Statutes (3 digit, 700-999)
4. Ordinary Statutes (4 digit, 1001-7999)
5. Regulations (6 digit, 100001+)

## Statute volume mapping

Ordinary statutes are organized into seven volume files under `statutes/`. The volume number (first digit of the 4-digit statute number) maps to a functional category. See `docs/CONVENTIONS.md` Section 6 for the authoritative mapping.

The volume files in `statutes/` group statutes by traditional legal subject. The statute NUMBERS follow functional category ranges. These two organizing principles do not always align. When placing a new statute, verify the number against the category range in `CONVENTIONS.md` AND place the file in the matching subject volume.

## What lives elsewhere

- Universal drafting rules: root `AGENTS.md`
- Numbering system specification: `docs/LEGAL-NUMBERING.md`
- Volume-to-category mapping: `docs/CONVENTIONS.md` Section 6
- Regional and local model legislation: `en/regional/` and `en/local/`
- Framework composition modules: `en/modules/`

## Gotchas

- The `regulations.md` file sits directly in this directory, not in a subdirectory. It is a single file covering tax procedures, water quality, air quality, food labeling, spectrum parameters, and customs valuation.
- The consolidated constitution file (`constitution/00-full-constitution.md`) must be updated whenever ANY modular constitution file changes. The `gate-roundtrip` gate catches byte-count drift.
- Organic statutes (700-999) require a supermajority to enact and amend. Ordinary statutes (1001-7999) require a standard majority plus referendum. This distinction matters for drafting because organic statutes are harder to change.
- Cross-references from statutes to the constitution use the format `Constitution, Article 5(3)`. References within the constitution use `Article 5(3)` without the document prefix.
