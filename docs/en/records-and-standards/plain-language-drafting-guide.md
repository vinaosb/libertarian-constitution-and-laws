# Plain-Language Drafting Guide

**Category**: Records and Standards
**Governing provisions**: Root `AGENTS.md` drafting conventions; Constitution, Article 2(16); Constitution, Article 2(17)
**Jurisdiction**: [TO BE DETERMINED BY ADOPTING COUNTRY]

## Purpose and scope

This guide translates the drafting conventions set in the root `AGENTS.md` into an operational instrument that drafting staff across all seven document groups and across every category in the Government Documentation Suite apply on every document. It covers the readability target (Flesch-Kincaid Grade twelve or below), the five language rules (no acronyms, no country references, no Latin legal terms, no em dashes or en dashes, numbers written as words in narrative), the operative language discipline that distinguishes legal text from documentation, the defined-term rules, and the cross-reference format. It also covers the practical rewriting moves that lower a grade level without sacrificing legal precision. It does not cover the substantive content of any statute, annex, regulation, or category document, which the owning document defines, and it does not duplicate the measurement script documentation, which lives alongside the script at `C:\Users\vsbb1\AppData\Local\Temp\opencode\fk_score.py`.

## Toolkit framework

### Purpose

This instrument solves two problems that compound each other. First, drafting conventions are easy to violate silently because they look like style preferences rather than legal requirements, and a document that breaks one rule tends to break several. Second, readability and precision are usually treated as trade-offs, with drafters assuming that lowering the grade level means weakening the legal force. This guide treats them as the same problem: most grade inflation comes from sentence structures that hurt precision too, so fixing the structure improves both. The cross-cutting outcome is that every document in the framework reaches the same readability target, uses the same defined-term discipline, and applies the same cross-reference format.

### When to use

Apply this guide whenever any of the following triggering conditions occurs:

- A new legal document (constitution clause, statute, annex, regulation, ordinance, treaty note) is being drafted.
- A new documentation document (any category in `docs/en/`) is being drafted.
- An existing document is being revised, and the revision needs a readability pass.
- A pull request fails the readability gate in the quality assurance suite.
- A reviewer or auditor flags a passage as too long, too dense, or too dependent on jargon.

### The instrument

The guide is structured as six numbered rule groups, a rewriting playbook, and the measurement procedure. Fill country-specific values with `[TO BE DETERMINED BY ADOPTING COUNTRY]`.

- Instrument type: drafting guide (cross-cutting standard)
- Guide name: [TO BE DETERMINED BY ADOPTING COUNTRY]
- Issuing authority: [TO BE DETERMINED BY ADOPTING COUNTRY]
- Readability target: Flesch-Kincaid Grade twelve or below, as defined in the root `AGENTS.md`
- Measurement script: `C:\Users\vsbb1\AppData\Local\Temp\opencode\fk_score.py`
- Default classification: public per Constitution, Article 2(16)(a)
- Format: machine-readable per Constitution, Article 2(7)(b)
- Review cycle: every twelve months, or earlier if the root `AGENTS.md` conventions change

**Rule group one: no acronyms.** Every term is spelled out on every use. "Non-aggression principle" is used, never the three-letter abbreviation. "Build-operate-transfer" is used, never the three-letter abbreviation. "United Nations Convention on the Law of the Sea" is used, never the five-letter abbreviation. This rule applies to international frameworks, statute names, institutional names, technical tests, and any other category where abbreviations typically appear. The only strings that look like abbreviations and remain permitted are unit symbols from the International System of Units (such as "kg" for kilogram) when they appear inside a numeric quantity, because the metrology standard in this category treats them as symbols rather than abbreviations.

**Rule group two: no country references.** Mechanisms are described in full prose, never by country name. The phrase "a graduated age-of-majority system with four tiers" is used, never a country name followed by the word "model". This rule applies to positive references (a country held up as an example) and negative references (a country held up as a warning). If a real-world precedent is essential, the drafter describes the mechanism (currency board with full foreign reserve backing, three-pillar pension with mandatory private savings) and lets the reader recognize the precedent without naming it.

**Rule group three: no Latin legal terms.** Plain English equivalents are used throughout. "Void from inception" is used, never "void ab initio". "No retroactive criminal laws" is used, never the Latin formula. "No bills of attainder" is replaced by stating the prohibition in plain language. "Among other things" is used, never "inter alia". "In itself" or "as such" is used, never "per se". This rule applies even where the Latin form is more familiar to legal readers, because the framework is built for adoption by countries whose officials might not share that familiarity.

**Rule group four: no em dashes and no en dashes.** Commas, parentheses, or restructured sentences replace every dash. The dash is the most seductive of the five rule violations because it looks crisp, but it breaks machine parsing, complicates translation, and inflates the grade level by extending sentence length. When a drafter reaches for a dash, the question to ask is whether the inserted clause belongs in the same sentence at all. Often the answer is no, and the dash should become a separate sentence.

**Rule group five: numbers as words in narrative.** Numbers below one hundred are written as words ("fifteen percent", "ninety days", "twelve nautical miles"). Round multiples of large quantities are written as words ("one hundred years", "five hundred dollars"). Structural section numbers, item numbers, statute numbers, article numbers, and annex numbers use digits ("Section 6", "Ordinary Statute 7013", "Article 2(16)"). Years use digits. Quantities inside tables that report measured values (calibration intervals, fee amounts) use digits when the column header states the unit. When a sentence mixes a narrative number and a structural number, the rule applies to each independently.

**Rule group six: operative language discipline.** Legal text under `en/` uses the four modal verbs strictly: "shall" for a mandatory action, "may" for a permissive action, "must not" for a prohibition on the state, "No person shall" for a universal prohibition, "No law shall" for a prohibition on the legislature. Documentation under `docs/en/` uses normal prose and uses these verbs only inside quotation marks citing legal text. The boundary is strict. A guide that describes what staff do uses "the officer publishes", not "the officer shall publish". Aspirational language ("should", "ought to", "strive to") is excluded from both.

**Rewriting playbook.** The five moves below lower the grade level without sacrificing precision, in priority order.

1. **Split long sentences at clause boundaries.** A sentence with three conditional clauses becomes three shorter sentences. The conjunctions "and", "or", "but" become periods when they connect independent clauses. This move alone resolves most grade inflation.
2. **Replace multi-syllable words with shorter synonyms when precision is preserved.** "Utilize" becomes "use". "Modify" becomes "change" when no technical distinction is at stake. "Terminate" becomes "end" when the legal force comes from the surrounding sentence, not the verb.
3. **Prefer active voice.** "The officer shall publish the form" reads lower than "the form shall be published by the officer", and it removes ambiguity about who acts.
4. **Remove redundant qualifiers.** "Shall be required to" becomes "shall". "In order to" becomes "to". "At this point in time" becomes "now" or is deleted.
5. **Move lists of conditions into lettered or numbered subsections.** A sentence with four conditions separated by commas becomes a lead-in sentence plus a four-item list. This move is the most powerful for legal text because it also exposes missing conditions and overlapping thresholds.

The five forbidden moves below lower the grade level by cheating and are excluded from the workflow.

- Removing a defined term to shorten the sentence (defined terms carry legal force).
- Dropping a precision qualifier (such as a threshold, a deadline, or an exception).
- Merging distinct rules into a vague single sentence to reduce sentence count.
- Introducing ambiguity to reduce word count.
- Using a dash to make a sentence look shorter on the page (the dash does not change the grade level calculation).

**Measurement procedure.** The script `C:\Users\vsbb1\AppData\Local\Temp\opencode\fk_score.py` reads a document or a section, computes the Flesch-Kincaid Grade Level and the Flesch Reading Ease score, and reports per-section values. The procedure is to run the script after every revision pass, read the per-section values, and rewrite any section above grade twelve using the playbook above.

### Step-by-step application

1. **Draft the document following the six rule groups.** The drafter writes the first draft applying rule groups one through six from the start. Drafting to the rules is faster than drafting freely and then stripping violations.
2. **Run the measurement script.** The drafter runs `fk_score.py` on the draft and reads the per-section and per-document values.
3. **Identify sections above grade twelve.** The drafter flags every section above the target. Single clauses are permitted to exceed the target where legal precision demands long conditional sentences with multiple conditions, exceptions, or thresholds, as the root `AGENTS.md` notes. Whole sections are not.
4. **Apply the rewriting playbook.** The drafter applies the five permitted moves in priority order to each flagged section.
5. **Re-run the measurement script.** The drafter re-runs the script to confirm the flagged sections now meet the target.
6. **Run the style audit.** The drafter runs a search for em dashes, en dashes, Latin terms from the common list (void ab initio, nullum crimen, inter alia, per se, mutatis mutandis, ex parte, quorum, sine qua non), acronyms (any string of two or more consecutive capital letters with three or more letters total), and country names. Any hit is rewritten.
7. **Verify cross-reference format.** The drafter verifies that every cross-reference uses the format `Article 5(3)` within a document, `Constitution, Article 5(3)` from another document, `Annex 2(2)` to an annex, `Organic Statute 701(15)` to an organic statute, and `Ordinary Statute 1001(3)` to an ordinary statute.
8. **Submit to review.** The drafter submits the document to review. The reviewer repeats steps two through seven and rejects the submission if any rule is violated.

### Citation basis

Each element of this guide traces to a specific source.

- The readability target, the five language rules, the operative language discipline, the defined-term rules, and the cross-reference format are all set in the root `AGENTS.md`, in the sections titled "Drafting conventions (MANDATORY, easy to violate silently)", "Operative language", "Modal verbs", "Defined terms", and "Cross-reference format".
- The transparency default that treats every documentation document as public is Constitution, Article 2(16)(a).
- The machine-readable requirement that treats the documentation as data is Constitution, Article 2(7)(b).
- The open standards requirement that governs the format of published documents is Constitution, Article 2(17).
- The measurement script location and behavior are documented in the root `AGENTS.md` section titled "Readability target (Flesch-Kincaid)".

### Recordkeeping

This instrument produces records that the drafting office and the quality assurance reviewer hold.

- The current published guide is retained permanently in machine-readable format.
- Each quality assurance run of the measurement script produces a per-document report. The reports are retained for seven years to allow comparison across drafting waves.
- Each style audit log is retained for seven years and is accessible to the Audit Office.
- The defined-term registry (the list of capitalized terms defined in Article 1(1) and `docs/GLOSSARY.md`) is retained permanently and is the canonical reference for defined-term checks.

## Incentive and loophole guardrails

| Risk | Counter-mechanism |
|---|---|
| Drafters treat the readability target as optional because it is described as a goal rather than a ceiling | Step two makes the measurement script mandatory after every revision pass, and step eight makes reviewer rejection the consequence of missing the target |
| Drafters achieve the target by removing defined terms or precision qualifiers | The five forbidden moves are listed explicitly, and the reviewer checks for them in step six |
| Acronyms slip in through quotation of external standards (the International Organization for Standardization abbreviation, for example) | Rule group one requires full spelling on every use, with the narrow exception of International System of Units symbols inside numeric quantities |
| Country references slip in through comparison or analogy | Rule group two applies to positive and negative references alike, and the style audit in step six searches for common country names |
| Latin terms slip in through legal habit | Style audit in step six searches a common list of Latin phrases |
| Dashes introduced to "improve readability" | Rule group four bans em dashes and en dashes entirely, and the style audit searches for the dash characters |
| Numeric values inflate the grade level when written as words | Rule group five clarifies the boundary between narrative (words) and structural (digits), and tables with measured values may use digits when the header states the unit |
| Aspirational language ("should", "ought to", "strive to") weakens operative force | Rule group six excludes aspirational language from both legal text and documentation, and the style audit searches for the words |
| Translation introduces violations by borrowing abbreviations from the source language | The translation guide at `docs/TRANSLATION-GUIDE.md` carries the same rule set, and the reviewer repeats step six on the translated draft |
| Measurement script drifts from the version documented in the root `AGENTS.md` | The script path is fixed in the root `AGENTS.md`, and any change to the path or the scoring formula requires a guide amendment and a notice to drafting staff |

## Citations

- Root `AGENTS.md` (drafting conventions, operative language, modal verbs, defined terms, cross-reference format, readability target)
- Constitution, Article 2(16) (transparency default that treats documentation as public)
- Constitution, Article 2(7) (machine-readable government data)
- Constitution, Article 2(17) (open standards)
- `docs/GLOSSARY.md` (canonical defined-term registry, mapped to Constitution, Article 1(1))
- `docs/TRANSLATION-GUIDE.md` (extension of the same rule set to translated documents)
- Measurement script: `C:\Users\vsbb1\AppData\Local\Temp\opencode\fk_score.py`

## Completeness checklist

- [ ] Title block complete with category, governing provisions, and jurisdiction
- [ ] Purpose and scope section written with one paragraph minimum
- [ ] Toolkit framework section includes all six subsections (purpose, when to use, instrument, step-by-step, citation basis, recordkeeping)
- [ ] Instrument fields filled with `[TO BE DETERMINED BY ADOPTING COUNTRY]` for country-specific values
- [ ] Guide tied to the root `AGENTS.md` drafting conventions, with the readability target cited as Flesch-Kincaid Grade twelve or below
- [ ] Incentive and loophole guardrails section enumerates risks with counter-mechanisms, including the five forbidden moves
- [ ] Citations section lists every governing provision by exact number or path
- [ ] No operative legal language outside quotation marks
- [ ] No acronyms, country references, Latin terms, em dashes, or en dashes
- [ ] Numbers written out as words in narrative text
