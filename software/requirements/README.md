# Software Stack Requirements

A requirements specification that translates the Government Documentation Suite (246 production-ready documents across 35 categories under `docs/en/`) into the scope brief for the next plan: the government software stack build.

This directory does **not** contain software. It contains requirements. The next plan reads these five documents and produces custom Frappe modules, Frappe product configurations, integration adapters, and deployment artifacts under `software/modules/`, `software/frappe-product-configs/`, `software/adapters/`, and `software/press-configs/`.

## Relationship to the existing software catalog

The existing catalog at `software/README.md` (940 lines) maps the technology architecture to constitutional mandates. It defines the four-layer stack (platform infrastructure, deployment orchestration, the Frappe application suite, and specialized standalone tools) and the twenty custom enterprise-resource-planning modules plus ten Frappe products plus three specialized tools.

These requirements extend that catalog. They do not replace it. Where the catalog already covers a need, the requirements cite it. Where the catalog has a gap, the requirements propose a specific free and open-source project with a one-line justification and its license. No proprietary software appears anywhere in this directory.

## Files

| File | Purpose |
|---|---|
| `README.md` | This index |
| `AGENTS.md` | Purpose, conventions, what lives elsewhere, gotchas |
| `document-workflow-inventory.md` | For every one of the 246 documents across the 35 categories, records the data entities, workflow, record produced, and the owning enterprise-resource-planning module from `software/README.md` |
| `foss-software-options.md` | For each of the 35 categories, maps the best free and open-source software option or options to manage it, extending the existing catalog |
| `cross-branch-visibility-system.md` | Requirements for a national situational-awareness capability serving the executive, legislative, and judicial branches, with built-in anti-surveillance-state guardrails |
| `integration-requirements.md` | Requirements for how the documents, workflows, registries, and visibility system connect (single sign-on, shared database, machine-readable data endpoints, open-data pipeline, inter-branch data-sharing) |
| `requirements-summary.md` | Executive summary that frames these five documents as the scope brief for the next plan, with priority order and constitutional mandates satisfied |

## How to read these requirements

Read in this order:

1. `requirements-summary.md` for the executive framing, priority order, and constitutional mandate mapping.
2. `document-workflow-inventory.md` for the comprehensive scope: every document, every workflow, every owning module.
3. `foss-software-options.md` for the tool selection per category.
4. `cross-branch-visibility-system.md` for the situational-awareness layer that sits above the registries.
5. `integration-requirements.md` for the connection rules that bind everything into one platform.

## Source documents

These requirements synthesize four inputs:

| Input | Location | Role |
|---|---|---|
| Government Documentation Suite | `docs/en/` (35 category directories, 246 production-ready documents) | The operational surface area the software must support |
| Software catalog | `software/README.md` | The existing technology architecture and module list |
| Constitutional transparency and digital-rights mandates | `Constitution, Article 2(7)` (digital rights) and `Constitution, Article 2(16)` (transparency) | The non-negotiable requirements for machine-readable data, proactive publication, and public-by-default access |
| Legal text | `en/national/` (constitution, annexes, statutes, treaties, regulations) | The authoritative source every workflow implements |

## What this directory is not

- It is not legal text. It uses normal prose, not operative language.
- It is not a build artifact. It produces no code, no configuration, no deployment.
- It is not a substitute for the existing catalog. It extends the catalog with the documentation-driven requirements the catalog did not need before the Government Documentation Suite existed.
- It is not a closed specification. The next plan will resolve ambiguities, sequence the work, and produce the build tasks.
