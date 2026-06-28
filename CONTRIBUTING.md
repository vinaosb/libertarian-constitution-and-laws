# Contributing

This repository contains a model libertarian legal framework: a constitution, annexes, statutes, treaties, regional legislation, regulations, and local ordinances. It is not a codebase. Contributions follow legal drafting standards, not software engineering conventions.

Read `AGENTS.md` for the full drafting style guide before submitting any changes.

## For Editors

All drafting must follow the conventions in `AGENTS.md`. Key rules:

- **Operative language only.** Every clause is a command, permission, or prohibition. No aspirational language ("shall strive to", "ought to", "should"). No philosophical commentary.
- **No acronyms.** Spell out every term on every use: "non-aggression principle", "build-operate-transfer", "United Nations Convention on the Law of the Sea".
- **No country references.** Describe the mechanism in full prose. Do not reference specific countries as models.
- **No Latin legal terms.** Use plain English equivalents: "void from inception" not "void ab initio".
- **No em dashes or en dashes.** Use commas, parentheses, or restructure sentences.
- **Numbers written as words.** "fifteen percent", "fifty thousand dollars", "twelve nautical miles". Structural section and item numbers may use digits.
- **Every threshold, timeline, and penalty is a specific number.** No vague ranges or discretionary amounts.
- **Every clause has exactly one possible reading.** Ambiguity is a defect, not a feature.
- **Defined terms are capitalized on every use** after their first definition in Article I, Section 1.
- **Flesch-Kincaid target: Grade 12 or below.** Split long sentences, prefer active voice, remove redundant qualifiers.

### Before editing a clause

Read `.sisyphus/notepads/drafting/learnings.md` to understand why the current wording exists. Prior drafting waves made deliberate choices documented there.

### After editing

- Run a cross-reference check across all documents if you add, remove, or renumber a section.
- Run `C:\Users\vsbb1\AppData\Local\Temp\opencode\fk_score.py` to check readability after substantive prose changes.

## For Translators

Translations follow `docs/TRANSLATION-GUIDE.md`. Key points:

- Use BCP 47 language tags for folder names (for example, `pt-BR/`, `zh-Hans/`).
- The folder structure mirrors the English source exactly.
- English is the authoritative text. Translations must maintain structural parity.
- Start with `docs/CONVENTIONS.md` to understand the drafting philosophy before translating.

## For Adopters

This framework is designed for adaptation. It is not tied to any specific jurisdiction.

- Adapt parameterized modules in `en/modules/` for your jurisdiction.
- Replace `[TO BE DETERMINED BY ADOPTING COUNTRY]` placeholders with your values.
- Use `tools/generate-framework.ps1` to produce a formatted charter from your adapted modules.
- The legal hierarchy is: Constitution and Annexes (supreme), treaties, organic statutes, ordinary statutes, regional legislation, regulations, local ordinances.
