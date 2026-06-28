# AGENTS.md

This is a **legal drafting repository**, not a codebase. The deliverables are seven Markdown documents forming a complete libertarian constitution and legal framework for a hypothetical country. There is no build system, no tests, and no git history.

## Deliverables

| Directory / File | Contents |
|---|---|
| `en/national/constitution/` (8 files) | Preamble + Articles I-XIII split into 7 modular files + 00-full-constitution.md consolidated copy |
| `en/national/annexes/` (3 files) | Annexes A-L (detailed frameworks cross-referenced to the constitution, including Regional Governance Framework) |
| `en/national/statutes/` (7 volumes) | Statutes 1-68 (some marked `(Organic)` = require supermajority / higher amendment threshold) |
| `en/national/treaties/` (3 files) | Treaty implementation guide (27 international conventions, 3 priority tiers, roadmap) |
| `en/national/regulations.md` | Executive regulations implementing statutes (tax procedures, water quality standards, air quality thresholds, food labeling, spectrum parameters, customs valuation) |
| `en/regional/model-statutes/` (5 files) | Model regional legislation (education delivery, healthcare delivery, transport coordination, watershed management, fire response) |
| `en/local/model-ordinances/` (9 files) | Model local authority ordinances (governance, waste collection, streets, fire coordination, zoning, privatization transition) |

Legal hierarchy (Annex J, Section 2): Constitution and Annexes are supreme. Below them, in descending order: treaties, organic statutes, ordinary statutes, regional legislation, regulations, and local ordinances.

## Where the truth lives

- **`.sisyphus/plans/libertarian-constitution.md`** — Master requirements spec. Contains the full interview summary, every user-approved design decision, and the Definition of Done. **Read this before any substantive question about intent.** Any conflict between this and a draft, the plan wins.
- **`.sisyphus/notepads/drafting/learnings.md`** — Decision log per drafting wave. Documents structure choices, style compliance, and key decisions for each Article/Statute/Annex. Check here before re-deriving why something is written a certain way.
- **`.sisyphus/boulder.json`** — Tracks the active plan and session history. Do not hand-edit.
- **`.sisyphus/evidence/`** — QA review outputs (cross-ref validation, numbering, definition audits) per task.

## Drafting conventions (MANDATORY — easy to violate silently)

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
- Capitalize defined terms on every use after first definition in Article I, Section 1: Aggression, Person, Individual, Citizen, Property, Quantifiable Harm, Peaceful Activity, Adult, National Security, District, Vertical Property Extent, and institution names (Constitutional Court, National Council, Fiscal Council, Electoral Commission, etc.).
- When "non-aggression principle" is used, it is always spelled out and lowercased (it is a principle, not a defined Proper Noun term).

### Cross-reference format
- Within the constitution: `Article V, Section 3` (never `Art V §3`).
- From another document to the constitution: `Constitution, Article V, Section 3`.
- To an annex: `Annex B, Section 2`.
- To a statute: `Section 15 of the Criminal Procedure Act (Statute 2)`.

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

### Legal Code System

The legal code uses a digit-count hierarchy: each digit position represents a level in the legal order. See `docs/LEGAL-NUMBERING.md` for the full specification.

### Modular Framework

The repository uses a modular framework architecture where parameterized content modules (in `en/modules/`) can be composed with base legal texts. See `docs/FRAMEWORK-ARCHITECTURE.md` for the architecture overview and composition rules.

## Working on this repo

- Before drafting or amending any clause, read the corresponding section of `learnings.md` (organized by drafting wave) to see why the current wording was chosen.
- After any change that adds/removes/moves a section, run a cross-reference check across all three documents (Article/Annex/Statute numbers and `Section X of ...` citations). The `evidence/` folder shows the format of past validation passes.
- Do not introduce a new acronym, country reference, Latin term, or dash to "improve readability" — these are explicit rejections, not oversights.
