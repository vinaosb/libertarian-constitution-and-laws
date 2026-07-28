# docs/

Foundational reference specifications. These files define the structural logic the entire framework depends on.

## Files

| File | Purpose |
|---|---|
| `CONVENTIONS.md` | Six core design principles. Volume-to-category mapping for statutes (Section 6). |
| `LEGAL-NUMBERING.md` | Digit-count hierarchy. Conflict resolution rules. Governance matrix (who enacts, amends, reviews, sunsets each level). |
| `FRAMEWORK-ARCHITECTURE.md` | Modular composition model. Template engine spec. Parameter reference. Assembly order for charters and ordinances. |
| `GLOSSARY.md` | Defined terms and their canonical definitions. Maps to Article 1(1) of the constitution. |
| `TRANSLATION-GUIDE.md` | Instructions for adapting the framework to other languages. Terminology consistency rules. |
| `RATIFICATION-GUIDE.md` | Adoption procedure. Referendum thresholds. Entry-into-force timeline. |
| `MIGRATION-ROADMAP.md` | Phased transition from existing legal systems. Privatization timelines. |
| `en/` | English-language documentation including the Country Implementation Playbook and the Government Documentation Suite (35 categories, 246 production-ready documents). |
| `en/country-implementation-playbook/` | Practical implementation guidance for adopting countries. Fourteen framework areas across three adoption tiers. |

## Critical files

`CONVENTIONS.md` Section 6 and `LEGAL-NUMBERING.md` are referenced by every other AGENTS.md in the repository. Changing statute category ranges or the digit-count hierarchy requires cross-reference validation across all seven document groups.

The volume-to-category mapping in `CONVENTIONS.md` Section 6 has been corrected to match the actual statute numbers in the volume files. Verify the mapping against actual statute numbers if statutes are added, removed, or renumbered.

## What lives elsewhere

- Universal drafting rules (no acronyms, no country references, no Latin, no dashes, numbers as words, modal verbs, defined terms, Flesch-Kincaid target): root `AGENTS.md`.
- Legal operative text: `en/`.
- Build scripts and PDF pipeline: `tools/`.

## Gotchas

- These are reference documents, not legal text. The drafting conventions in root `AGENTS.md` apply to legal documents, not to these docs. Maintain terminology consistency with legal text but use normal prose.
- Changing the statute category ranges in `CONVENTIONS.md` Section 6 requires updating the table in `en/national/statutes/AGENTS.md` AND the category description in root `AGENTS.md`.
- `GLOSSARY.md` definitions must match Article 1(1) exactly. If a defined term is added or modified in the constitution, update the glossary.
