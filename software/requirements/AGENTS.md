# software/requirements/

Requirements specification for the government software stack. Synthesizes the 246 production-ready documents in `docs/en/` (35 categories) with the existing software catalog in `software/README.md` to produce the scope brief for the next plan (the stack build).

This is a **requirements domain**, not legal text and not software code. It produces five documents plus its own README and AGENTS.

## What this directory is for

The Government Documentation Suite describes **what** a government operating under this legal framework must do: contracts to sign, procedures to follow, forms to file, records to keep, reports to publish. The existing software catalog describes **how** the software stack is organized into modules and products. This directory bridges the two by asking, for every document and every workflow, which data entities it touches, what workflow it drives, what record it produces, and which existing module should own it.

The output is a requirements specification, not an implementation. The next plan reads this specification and produces the actual custom Frappe modules, Frappe product configurations, integration adapters, and deployment artifacts.

## Structure

```
software/requirements/
├── README.md                              This directory's index
├── AGENTS.md                              This file
├── document-workflow-inventory.md         Master table of 246 documents mapped to owning modules
├── foss-software-options.md               Per-category free and open-source software options
├── cross-branch-visibility-system.md      Situational-awareness requirements with anti-surveillance guardrails
├── integration-requirements.md            Single sign-on, shared database, open-data pipeline rules
└── requirements-summary.md                Executive scope brief for the next plan
```

## Conventions

These requirements follow the same drafting conventions as the rest of the repository, with the technology-domain exceptions already established by `software/AGENTS.md` and `software/README.md`.

- No acronyms. Spell out terms on every use. Write "application programming interface", not "API"; "single sign-on", not "SSO"; "free and open-source software", not "FOSS"; "role-based access control", not "RBAC"; "JavaScript Object Notation", not "JSON"; "Comma-Separated Values", not "CSV".
- No country references. Describe the mechanism in full prose.
- No Latin legal terms. Use plain English equivalents.
- No em dashes or en dashes. Use commas, parentheses, or restructure.
- Numbers written out as words in narrative text. Section, statute, article, and item numbers may use digits.
- Cross-reference format follows the repo standard: `Constitution, Article 4(7)`, `Ordinary Statute 7001`, `Annex 2(2)`, `Organic Statute 704`.
- Product names (ERPNext, Frappe, Keycloak, Decidim, PostGIS, CKAN, Wazuh, Press, PostgreSQL, Gameplan, Insights, Helpdesk, Builder, Drive, Wiki, Learning, Designer) are proper names of software projects, not acronyms. Spell them as the project spells them.
- Every requirement traces to a constitutional mandate, a statute, an annex, or an operational need expressed in `docs/en/`. Citations resolve against the actual legal text in `en/`.
- Where the existing catalog already covers a need, cite it. Where a gap exists, propose a specific free and open-source project with a one-line justification and its license. No proprietary software.
- Use `[TO BE DETERMINED BY ADOPTING COUNTRY]` for country-specific blanks consistent with the rest of the repository.

## What lives elsewhere

- The existing technology architecture and module catalog: `software/README.md` (940 lines). This is the primary reference for module names, DocTypes, workflows, and legal mandates. Read it first.
- The 246 production-ready operational documents: `docs/en/` (35 category directories). Read the category directory and its AGENTS.md before writing requirements that touch it.
- The legal text these requirements implement: `en/national/` (constitution, annexes, statutes, treaties, regulations). Authoritative for every factual claim.
- Language-neutral reference specifications: `docs/CONVENTIONS.md`, `docs/LEGAL-NUMBERING.md`, `docs/FRAMEWORK-ARCHITECTURE.md`, `docs/GLOSSARY.md`.
- Build pipeline and module design documents: `software/docs/`, `software/adapters/`, `software/press-configs/`, `tools/`.
- Universal drafting rules and operational notes: root `AGENTS.md`.

## Gotchas

- Do not contradict the existing `software/README.md` catalog. These requirements extend it. If a gap appears, the requirements flag it and propose a free and open-source option. They do not redefine modules, rename DocTypes, or change the four-layer architecture.
- The catalog uses some citations that predate later constitutional renumbering. Where a citation in the catalog does not resolve against `en/`, these requirements use the correct citation and note the discrepancy. The authoritative source is `en/`, not the catalog.
- The 246 documents in `docs/en/` are operational templates, not legal text. Requirements derived from them inherit the same drafting convention: normal prose, no operative language, every factual claim traces to a cited legal provision.
- A document category may map to more than one owning module. For example, the `transition-toolkit` category touches the Citizen Registry, Property and Land Administration, Tax and Revenue, Procurement and Contracts, and Frappe Insights all at once. The inventory records the primary owner and lists secondary owners.
- These requirements specify **what** and **why**, not **how**. Implementation choices (which Frappe DocType fields, which workflow states, which Press site topology) belong to the next plan, not here.
- Free and open-source license citations must match the actual project license at the time of writing. If a project changes license, the requirements must be updated. Common licenses referenced: GNU Affero General Public License version three, GNU General Public License version three, MIT License, Apache License version two, BSD licenses, Mozilla Public License version two.
- Anti-surveillance-state design is a hard constraint, not an aspiration. The cross-branch visibility system observes government operations, not private citizens. Aggregate views must not become mass individual surveillance. Every access is logged. Personal data is minimized and legally gated. This constraint overrides any efficiency argument.
