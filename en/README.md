# Libertarian Legal Framework (English)

## Overview

This repository contains a complete legal framework for a hypothetical libertarian country. It is not a commentary or a proposal sketch. It is a set of operative legal texts ready for adoption by any adopting country that fills in the bracketed placeholders.

The framework comprises a constitution with thirteen articles, twelve annexes, sixty-three national statutes, and guidance for forty-two international treaties. Below the national level, it provides model regional legislation (education, healthcare, transport, watershed management, fire response) and model local ordinances (governance, waste, streets, fire coordination, zoning, privatization transition). Executive regulations cover tax procedures, water and air quality standards, food labeling, spectrum parameters, and customs valuation.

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

The foundation of the entire framework is the non-aggression principle: no person or institution may initiate force or fraud against another. All criminal law, property law, and government authority derive from this single principle. Government exists to protect against aggression, not to direct the lives of citizens.

### Two Governance Configurations

The framework supports two configurations. The standard configuration uses three levels: national, regional, and local. The compact configuration uses two levels: national and local. The compact configuration is intended for small countries where a regional layer adds overhead without benefit. Configuration files for both are in [configs/](configs/).

## Legal Code System

The numbering system is self-documenting. The number of digits in a legal code tells you its rank in the hierarchy. Fewer digits always prevail in conflicts.

| Digits | Range | Level |
|--------|-------|-------|
| 1-2 | Articles I-XIII, Annexes A-L | Constitutional |
| 3 | 100-699 | Treaties |
| 3 | 700-999 | Organic Statutes |
| 4 | 1001-7999 | Ordinary Statutes |
| 5 | 10001+ | Regional laws, local ordinances, future ordinary laws |
| 6 | 100001+ | National executive regulations |
| 7 | 1000001+ | Regional and local regulations |

Organic statutes (700-999) require a supermajority to enact and amend, and have a higher amendment threshold than ordinary statutes. See [docs/LEGAL-NUMBERING.md](../docs/LEGAL-NUMBERING.md) for the full reference.

## Document Structure

`
en/
  national/
    constitution/       Constitution (Articles I-XIII)
    annexes/            Annexes A-L
    statutes/           Statutes 1-68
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

The root directory also contains flat-file drafts of the national-level texts. The en/ directory is the canonical location for the structured English version.

## Known Issues

Statute numbers 59 through 63 are referenced elsewhere in the legal text but have no drafted content. This gap is intentional. The numbers are reserved for statutes that the adopting country will need to write to fill regulatory areas that this framework intentionally leaves open. The references exist so that cross-references from other statutes and annexes remain valid once those statutes are added.