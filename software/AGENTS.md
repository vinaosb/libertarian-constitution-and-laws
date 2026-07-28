# software/

Government technology stack catalog. Maps open-source software to constitutional mandates and statute requirements. This is a **technology domain**, not legal text.

## What this directory is for

The catalog in `README.md` (940 lines) covers four layers: platform infrastructure, deployment orchestration, the Frappe application suite, and specialized tools. Every software component traces to specific constitutional articles and statutes. The primary platform is ERPNext with twenty custom modules.

## Structure

```
software/
  README.md          Full catalog (940 lines). Single comprehensive file.
  docs/              Module design documents (3 design docs + template)
  adapters/          Integration adapter specifications (Keycloak, Decidim, CKAN)
  press-configs/     Reference deployment configuration (YAML)
```

The `modules/`, `e2ee-module/`, and `deployment/` directories are planned but not yet created. The `docs/`, `adapters/`, and `press-configs/` directories were added in Wave 18 of the follow-on-implementation plan.

## Conventions

- Component entries follow a standard structure: legal mandate citation, DocTypes, workflows, public features, integration points.
- License is AGPL-3.0 for government components.
- Data classification follows legal reference (tax data references Ordinary Statute 4401, healthcare data references Ordinary Statute 5005, etc.).
- No acronyms in convention names. Spell out product names in full on first use within each section.

## What lives elsewhere

- Legal text that components implement: `en/national/statutes/` and `en/national/constitution/`.
- Build infrastructure: `tools/`.
- Root `AGENTS.md` does not currently mention this directory. This AGENTS.md is the only agent guidance for the technology domain.

## Gotchas

- The catalog references specific statute numbers that must stay in sync with `en/national/statutes/`. If a statute is renumbered, update references here.
- ERPNext custom module names map to government functions (tax administration, property registry, etc.). Renaming a module requires updating the catalog.
- The four-phase build priority (platform first, then registry, then sector modules, then analytics) is a constraint on implementation order, not just a recommendation.
