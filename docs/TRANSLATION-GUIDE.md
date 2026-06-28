# Translation Guide

This document provides instructions for translating the Libertarian Legal Framework into other languages.

## Language Tags

Use BCP 47 language tags for all translation folder names. The tag must identify both the language and the regional variant where applicable.

Examples:

| Tag | Language |
|-----|----------|
| `pt-BR` | Brazilian Portuguese |
| `zh-Hans` | Simplified Chinese |
| `es-419` | Latin American Spanish |
| `fr` | French (no regional variant) |
| `de` | German (no regional variant) |

## Folder Structure

Each translation folder mirrors the English source structure exactly. Create the full directory tree before adding files.

The English source lives under `en/`. A Portuguese translation lives under `pt-BR/` with the same subfolders:

```
en/
  national/
    constitution/
    annexes/
    statutes/
    treaties/
  regional/
    model-statutes/
  local/
    model-ordinances/
```

The `pt-BR/` folder must contain the same paths with the same filenames. Do not rename files.

## Authoritative Text

The English text in `en/` is the authoritative version of the framework. In any conflict between the English text and a translation, the English text governs.

Translations must maintain structural parity with the English source. Every section, subsection, and item in the English version must appear in the translation. The translation must not add sections or provisions not present in the English source.

## Drafting Standards for Translations

Read `docs/CONVENTIONS.md` before starting a translation. The same principles of precision, unambiguous operative language, and specific thresholds apply in every language.

- **Defined terms.** Capitalize defined terms in the translation using the target language convention for proper nouns or defined terms.
- **Numbers.** Follow the drafting convention of writing numbers as words in the target language (for example, "quinze por cento" in Portuguese for "fifteen percent").
- **Cross-references.** Translate the descriptive text of a cross-reference but preserve the instrument numbers and section numbers unchanged. For example, `Constitution, Article V, Section 3` becomes the translated equivalent of that phrase, but the article and section identifiers remain as digits.
- **Placeholders.** Translate the surrounding text but leave `[TO BE DETERMINED BY ADOPTING COUNTRY]` in English within the translated text, or use the translated equivalent with the English original in parentheses.

## File Naming

Translated files use the same filenames as the English source. The only difference is the folder name (the BCP 47 tag). Do not translate filenames.
