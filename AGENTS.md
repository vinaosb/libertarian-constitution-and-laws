# AGENTS.md

This is a **legal drafting repository**, not a codebase. The deliverables are Markdown documents forming a complete libertarian constitution and legal framework for a hypothetical country. A Typst and Pandoc PDF build pipeline exists under `tools/`. QA gates run under `.sisyphus/drafts/gates/`.

## Deliverables

| Directory / File | Contents |
|---|---|
| `en/national/constitution/` (8 files) | Preamble + Articles 1-13 split into 7 modular files + 00-full-constitution.md consolidated copy |
| `en/national/annexes/` (5 files) | Annexes 1-14 (detailed frameworks cross-referenced to the constitution, including Regional Governance Framework, Network Infrastructure, and Country Adoption Path) |
| `en/national/statutes/` (7 volumes) | 98 statutes (19 organic: 3-digit 700-718; 79 ordinary: 4-digit volume-prefixed 1001-7999) |
| `en/national/treaties/` (3 files) | Treaty implementation guide (76 international conventions across 3 priority tiers: 13 essential, 29 important, 34 beneficial) |
| `en/national/regulations.md` | Executive regulations implementing statutes (tax procedures, water quality standards, air quality thresholds, food labeling, spectrum parameters, customs valuation) |
| `en/regional/model-statutes/` (5 files) | Model regional legislation (education delivery, healthcare delivery, transport coordination, watershed management, fire response) |
| `en/local/model-ordinances/` (9 files) | Model local authority ordinances (governance, waste collection, streets, fire coordination, zoning, services transition, drinking water, wastewater, district heating) |

Legal hierarchy (Annex 10(2)): Constitution and Annexes are supreme. Below them, in descending order: treaties, organic statutes, ordinary statutes, regional legislation, regulations, and local ordinances.

## Where the truth lives

- **`.sisyphus/plans/libertarian-constitution.md`**, Master requirements spec. Contains the full interview summary, every user-approved design decision, and the Definition of Done. **Read this before any substantive question about intent.** Any conflict between this and a draft, the plan wins.
- **`.sisyphus/notepads/drafting/learnings.md`**, Decision log per drafting wave. Documents structure choices, style compliance, and key decisions for each Article/Statute/Annex. Check here before re-deriving why something is written a certain way.
- **`.sisyphus/boulder.json`**, Tracks the active plan and session history. Do not hand-edit.
- **`.sisyphus/evidence/`**, QA review outputs (cross-ref validation, numbering, definition audits) per task.
- **`.sisyphus/drafts/`**, QA-gated drafting workspace. `gates/` holds gate definitions and checks; `baselines/` holds snapshot references for comparison between drafting waves.
- **`docs/`**, Supporting documentation index (see `docs/README.md`). Key files: `CONVENTIONS.md` (six core design principles, volume-to-category mapping), `LEGAL-NUMBERING.md` (digit-count hierarchy, conflict resolution, governance matrix), `FRAMEWORK-ARCHITECTURE.md` (modular composition model), `TRANSLATION-GUIDE.md`, `GLOSSARY.md`, `RATIFICATION-GUIDE.md`, `MIGRATION-ROADMAP.md`. The `docs/en/` subdirectory contains the English-language Government Documentation Suite (35 category directories, 246 production-ready documents, plus the Country Implementation Playbook). See `docs/en/README.md` for the full category listing.

## Drafting conventions (MANDATORY, easy to violate silently)

These are repo-specific style rules, enforced across all seven document groups. Violations have been caught and fixed in every prior wave.

### Language rules
- **No acronyms.** Spell out on every use: "non-aggression principle" (never "NAP"), "build-operate-transfer" (never "BOT"), "United Nations Convention on the Law of the Sea" (never "UNCLOS"). International frameworks, act names, and tests are all spelled in full.
- **No country references.** Describe the mechanism in full prose. Do not write "Estonia model", "Chile AFP model", "Swiss optional referendum". Prior waves explicitly stripped these.
- **No Latin legal terms.** Use plain English equivalents: "void from inception" (not "void ab initio"), "no retroactive criminal laws" (not "nullum crimen"), "no bills of attainder" (stated in plain language).
- **No em dashes or en dashes.** Use commas, parentheses, or restructure the sentence.
- **Numbers written out as words.** "fifteen percent", "fifty thousand dollars", "twelve nautical miles", "ninety days". Structural section/item numbers may use digits.

### Operative language
- Operative legal text only. No aspirational language ("shall strive to", "ought to", "should"). No philosophical essays in the documents themselves.
- Every threshold, timeline, and penalty is a specific number.
- Every clause has exactly one possible reading.

### Readability target (Flesch-Kincaid)
- **Target: Grade 12 or below** across all seven document groups (Flesch-Kincaid Grade Level).
- This target is a goal, not an absolute ceiling. Single clauses may exceed it where legal precision demands long conditional sentences with multiple conditions, exceptions, or thresholds.
- Strategies to hit the target (in priority order): (1) split long sentences at natural clause boundaries into shorter separate sentences; (2) replace multi-syllable words with shorter synonyms where precision is preserved; (3) prefer active voice over passive; (4) remove redundant qualifiers ("shall be required to" becomes "shall"); (5) move lists of conditions into lettered or numbered subsections rather than inline chains.
- Do NOT achieve the target by: removing defined terms, dropping precision qualifiers, merging distinct rules into vague single sentences, or introducing ambiguity.
- Measurement script: `C:\Users\vsbb1\AppData\Local\Temp\opencode\fk_score.py` (per-document and per-section output). Re-run after revision passes to verify.

### Modal verbs (strict)
- **"shall"** = mandatory
- **"may"** = permissive
- **"must not"** = prohibition (especially for direct prohibitions on the state)
- **"No person shall..."** = universal prohibition
- **"No law shall..."** = prohibition on the legislature

### Defined terms
- Capitalize defined terms on every use after first definition in Article 1(1): Aggression, Person, Individual, Citizen, Property, Quantifiable Harm, Peaceful Activity, Adult, National Security, District, Vertical Property Extent, Reasonable Person, and institution names (Constitutional Court, National Council, Fiscal Council, Electoral Commission, etc.).
- The term "Reasonable Person" is capitalized on every use after first definition in Article 1(1)(l).
- When "non-aggression principle" is used, it is always spelled out and lowercased (it is a principle, not a defined Proper Noun term).

### Cross-reference format
- Within the constitution: `Article 5(3)` (never `Art 5` followed by a section sign and `3`).
- From another document to the constitution: `Constitution, Article 5(3)`.
- To an annex: `Annex 2(2)`.
- To an organic statute: `Organic Statute 701(15)`.
- To an ordinary statute: `Ordinary Statute 1001(3)`.

### Placeholders
- `[TO BE DETERMINED BY ADOPTING COUNTRY]` is the standard placeholder for country-specific blanks (preamble, land borders, official language, national capital, ratification procedure). Preserve this exact string; do not invent values.

## Operational notes

- **Files are LF-encoded** (Unix line endings). All tools work normally; no CRLF workarounds needed.
- **PowerShell `Set-Content -Encoding UTF8` adds a BOM**, which breaks downstream tooling. To write/rewrite a draft while preserving BOM-less UTF-8, use:
  ```powershell
  [System.IO.File]::WriteAllText($path, $content, [System.Text.UTF8Encoding]::new($false))
  ```
- Prefer the `edit` tool over full rewrites whenever possible to avoid touching encoding.
- When inserting a new Statute or Annex between existing ones, also verify renumbering and cross-references across all affected documents.

### Build pipeline

PDF generation uses Typst (preferred) or Pandoc with XeLaTeX (fallback). The build script groups source Markdown by document group and produces 14 PDFs including a consolidated legal framework.

```powershell
pwsh -File tools/build-pdfs.ps1 -Target all -Engine typst
```

Output goes to `output/en/files/`. See `tools/AGENTS.md` for the full pipeline reference.

### Software catalog

The `software/` directory contains a government technology stack catalog (`README.md`, 940 lines). It maps open-source software (ERPNext, Keycloak, Decidim, etc.) to constitutional mandates and statute requirements. This is a technology reference, not legal text. See `software/AGENTS.md` for guidance.

### Legal Code System

The legal code uses a digit-count hierarchy: each digit position represents a level in the legal order. See `docs/LEGAL-NUMBERING.md` for the full specification.

**Statute volume mapping caution.** Two organizing principles apply to statutes and they do not always align. Statute numbers follow functional category ranges defined in `docs/CONVENTIONS.md` Section 6 (1001 to 1999 foundations, 2001 to 2999 criminal and civil procedural, 3001 to 3999 commercial and business, 4001 to 4999 financial regulation and regulated industries, 5001 to 5999 social law, 6001 to 6999 environmental and natural resources, 7001 to 7999 property, transport, and general administration). Volume files in `en/national/statutes/` group statutes by traditional legal subject instead (criminal, commercial, financial, environmental). When placing a new statute, verify the number against the category range in `CONVENTIONS.md` and place the file in the matching subject volume.

### Modular Framework

The repository uses a modular framework architecture where parameterized content modules (in `en/modules/`) can be composed with base legal texts. See `docs/FRAMEWORK-ARCHITECTURE.md` for the architecture overview and composition rules.

## Working on this repo

- Before drafting or amending any clause, read the corresponding section of `learnings.md` (organized by drafting wave) to see why the current wording was chosen.
- After any change that adds/removes/moves a section, run a cross-reference check across all three documents (Article/Annex/Statute numbers and `Section X of ...` citations). The `evidence/` folder shows the format of past validation passes.
- Do not introduce a new acronym, country reference, Latin term, or dash to "improve readability"; these are explicit rejections, not oversights.
