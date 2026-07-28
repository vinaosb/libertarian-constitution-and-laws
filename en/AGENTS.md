# en/

Canonical location for all English legal text. Every deliverable in the framework lives under this directory. The content here is the product. Everything else in the repository exists to support, validate, build, or document what lives here.

## Structure

```
en/
├── national/          Constitution, annexes, statutes, treaties, regulations
├── regional/          Model regional legislation and charter template
├── local/             Model local ordinances and charter template
├── modules/           Parameterized content modules for framework composition
└── configs/           Governance configuration files (standard 3-level, compact 2-level)
```

## What each subdirectory is for

| Subdirectory | Purpose | Has own AGENTS.md |
|---|---|---|
| `national/` | Supreme law (constitution, annexes), treaties, organic and ordinary statutes, executive regulations | No (subdirectories do) |
| `regional/` | Model regional legislation that adopting regions may enact. Includes charter template. | Yes |
| `local/` | Model local ordinances that adopting localities may enact. Includes charter template. | Yes |
| `modules/` | Parameterized fragments assembled into charters by the framework generator. Not standalone legal text. | Yes |
| `configs/` | YAML configurations that supply parameter values to the framework generator. | No (see README.md) |

## Legal hierarchy (descending authority)

Annex 10(2) defines the hierarchy. Each level overrides the levels below it.

1. Constitution and Annexes (supreme)
2. Treaties
3. Organic Statutes
4. Ordinary Statutes
5. Regional Legislation
6. Regulations
7. Local Ordinances

The digit-count numbering system reinforces this. See `docs/LEGAL-NUMBERING.md` for the full specification.

## Universal drafting rules

ALL text under `en/` follows the drafting conventions in root `AGENTS.md`. These apply to every deliverable group. The most frequently violated rules:

- No acronyms (spell out on every use)
- No country references (describe the mechanism, do not name the country)
- No Latin legal terms (plain English equivalents)
- No em dashes or en dashes (commas, parentheses, or restructure)
- Numbers written as words (except structural section numbers)
- Operative language only ("shall" mandatory, "may" permissive, "must not" prohibition)
- Flesch-Kincaid Grade 12 target

Read root `AGENTS.md` in full before drafting or amending any clause.

## What lives elsewhere

- Universal drafting rules, deliverables overview, operational notes: root `AGENTS.md`
- Reference specifications (numbering system, conventions, framework architecture): `docs/`
- Build pipeline (PDF generation, framework composition): `tools/`
- QA gates and drafting workspace: `.sisyphus/`
- Technology catalog mapping statutes to software: `software/`

## Gotchas

- The `modules/` directory uses `{{parameter}}` template syntax. This is the ONLY place double-brace placeholders are legitimate. The `gate-no-placeholders` gate excludes `modules/` from its scan for this reason.
- The `configs/` directory contains YAML files, not Markdown. Do not apply drafting conventions to configuration values.
- When a statute is added, removed, or renumbered, update cross-references across ALL document groups. The `gate-xref-count` gate catches drift but only counts, it does not validate correctness.
- The `national/` subdirectory has no parent AGENTS.md. Each subdirectory (`constitution/`, `annexes/`, `statutes/`, `treaties/`) has its own AGENTS.md with domain-specific guidance.
