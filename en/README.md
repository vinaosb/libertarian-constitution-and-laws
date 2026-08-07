# Libertarian Legal Framework (English)

## Overview

This repository contains a complete legal framework for a hypothetical libertarian country. It is not a commentary or a proposal sketch. It is a set of operative legal texts ready for adoption by any adopting country that fills in the bracketed placeholders.

The framework comprises a constitution with thirteen articles, fourteen annexes, ninety-eight national statutes (nineteen organic and seventy-nine ordinary), and guidance for seventy-six international conventions. Below the national level, it provides model regional legislation (education, healthcare, transport, watershed management, fire response) and model local ordinances (governance, waste, streets, fire coordination, zoning, privatization transition). Executive regulations cover tax procedures, water and air quality standards, food labeling, spectrum parameters, and customs valuation.

The approach is minimalist codified law. Public law is kept as small and specific as possible. Private law is left free. Every provision uses precise operative language with specific thresholds, timelines, and penalties. No aspirational clauses, no philosophical preambles in the operative text.

The entire text is dedicated to the public domain under [CC0 1.0 Universal](../LICENSE).

## Legal System Approach

### Minimalist Codified Law

This framework does not follow the common law tradition of judge-made precedent, nor does it follow the traditional civil law approach of broad general principles. Instead, it uses a codified system where every rule is written out in objective, precisely-drafted provisions. A provision has exactly one possible reading.

### Role of Judges

Judges apply the law. They do not create it. The constitution contains an explicit anti-precedent clause: prior judicial decisions are persuasive at most and never binding on future cases. This prevents the gradual expansion of state power through judicial interpretation that accumulates over time.

### Floor but No Ceiling

Subordinate levels of government (regional, local) may set standards that exceed national minimums but must not fall below them. This applies to rights protections, environmental standards, and all areas where national law sets a floor. Where national law is silent, subordinate levels are free to act or to leave the matter to private ordering.

### Non-Aggression Principle

The foundation of the entire framework is the non-aggression principle: no person or institution may initiate force or fraud against another. All criminal law, property law, and government authority derive from this single principle. Government exists to protect against aggression, not to direct the lives of Citizens.

### Two Governance Configurations

The framework supports two configurations. The standard configuration uses three levels: national, regional, and local. The compact configuration uses two levels: national and local. The compact configuration is intended for small countries where a regional layer adds overhead without benefit. Configuration files for both are in [configs/](configs/).

## Legal Code System

The numbering system is self-documenting. The number of digits in a legal code tells you its rank in the hierarchy. Fewer digits always prevail in conflicts.

| Digits | Range | Level |
|--------|-------|-------|
| 1-2 | Articles 1-13, Annexes 1-14 | Constitutional |
| 3 | 100-699 | Treaties |
| 3 | 700-999 | Organic Statutes |
| 4 | 1001-7999 | Ordinary Statutes |
| 5 | 10001+ | Regional laws, local ordinances, future ordinary laws |
| 6 | 100001+ | National executive regulations |
| 7 | 1000001+ | Regional and local regulations |

Organic statutes (700-999) require a supermajority to enact and amend, and have a higher amendment threshold than ordinary statutes. See [docs/LEGAL-NUMBERING.md](../docs/LEGAL-NUMBERING.md) for the full reference.

## Drafting Conventions

All legal texts in this framework follow strict style rules to ensure consistency and readability:

- **No acronyms.** Every term is spelled out on every use ("non-aggression principle", not "NAP").
- **No country references.** Mechanisms are described in full prose, never by country name.
- **No Latin legal terms.** Plain English equivalents only ("void from inception", not "void ab initio").
- **No em dashes or en dashes.** Commas, parentheses, or restructured sentences instead.
- **Numbers written as words.** "Fifteen percent", "ninety days" (section numbers may use digits).
- **Readability target: Grade 12 or below** (Flesch-Kincaid Grade Level).
- **Operative language only.** "Shall" = mandatory, "may" = permissive, "must not" = prohibition.
- **Cross-reference format:** `Article 5(3)`, `Annex 2(2)`, `Organic Statute 701(15)`, `Ordinary Statute 1001(3)`.

For the complete reference, see [AGENTS.md](../AGENTS.md).

## Key Documentation

| File | Description |
|------|-------------|
| [docs/CONVENTIONS.md](../docs/CONVENTIONS.md) | Six core design principles and volume-to-category mapping |
| [docs/LEGAL-NUMBERING.md](../docs/LEGAL-NUMBERING.md) | Digit-count hierarchy, conflict resolution, governance matrix |
| [docs/FRAMEWORK-ARCHITECTURE.md](../docs/FRAMEWORK-ARCHITECTURE.md) | Modular composition model for regional charters and ordinances |
| [docs/TRANSLATION-GUIDE.md](../docs/TRANSLATION-GUIDE.md) | Translation instructions for adapting the framework to other languages |
| [docs/GLOSSARY.md](../docs/GLOSSARY.md) | Defined terms and their canonical definitions |
| [AGENTS.md](../AGENTS.md) | Agent workspace guidance, full drafting rules, and operational notes |

## Document Structure

`
en/
  national/
    constitution/       Constitution (Articles 1-13)
    annexes/            Annexes 1-14
    statutes/           98 national statutes (19 organic, 79 ordinary)
    treaties/           Treaty implementation guide
    regulations.md      Executive regulations
  regional/
    Model regional legislation for education, healthcare,
    transport, watershed management, and fire response
  local/
    Model local ordinances for governance, waste, streets,
    fire coordination, zoning, and privatization transition
  modules/
    Parameterized content modules used to generate
    regional charters and local ordinances
  configs/
    Governance configuration files (standard and compact)
`

The `en/` directory is the canonical location for all English legal texts.

## Suggested Reading Order

For first-time readers, this sequence provides the best introduction to the full framework:

1. **Constitution (consolidated):** [`00-full-constitution.md`](national/constitution/00-full-constitution.md): read the entire constitution in one file
2. **This README**: understand the legal system approach and document structure
3. **Annexes:** [`en/national/annexes/`](national/annexes/): detailed implementation frameworks that flesh out constitutional provisions
4. **Numbering system:** [`docs/LEGAL-NUMBERING.md`](../docs/LEGAL-NUMBERING.md): understand how the digit-count hierarchy works
5. **Statutes:** [`en/national/statutes/`](national/statutes/): browse by subject area (7 volumes)
6. **Model regional and local legislation:** [`en/regional/`](regional/) and [`en/local/`](local/): see how subnational governance works in practice
7. **Generate PDFs** for offline review (see below)

## Generating PDFs

The framework includes a build script that converts all Markdown sources to print-ready PDFs.

```powershell
# Generate all PDFs (consolidated + per-group)
pwsh -File tools/build-pdfs.ps1

# Generate only the consolidated single-file PDF
pwsh -File tools/build-pdfs.ps1 -Target consolidated

# Clean (remove all generated PDFs)
pwsh -File tools/build-pdfs.ps1 -Target clean
```

Requires pandoc 3.0+ and typst 0.10+ (or xelatex as an alternative). Output goes to `output/en/files/`. See [`output/README.md`](../output/README.md) for the full list of generated files.