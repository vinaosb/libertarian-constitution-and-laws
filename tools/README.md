# Build Tools

> Part of the Libertarian Legal Framework.

PowerShell scripts for generating PDFs from Markdown sources and composing governance charters from parameterized modules.

## Scripts

| Script | Purpose |
|---|---|
| `build-pdfs.ps1` | PDF pipeline. Groups source Markdown by document group, invokes Typst (preferred) or XeLaTeX (fallback), writes 14 PDFs to `output/en/files/`. |
| `build.ps1` | Legacy entry point. Thin wrapper that calls `build-pdfs.ps1`. |
| `generate-framework.ps1` | Template engine. Reads a YAML config, walks `en/modules/`, substitutes `{{param}}`, resolves `{{#if}}` and `{{#regional}}` conditionals, writes finished charters to `build/`. |

## Usage

```powershell
# Generate all PDFs (14 targets including consolidated)
pwsh -File tools/build-pdfs.ps1 -Target all -Engine typst

# Generate only the consolidated legal framework PDF
pwsh -File tools/build-pdfs.ps1 -Target consolidated

# Generate per-document-group PDFs
pwsh -File tools/build-pdfs.ps1

# Remove all generated PDFs
pwsh -File tools/build-pdfs.ps1 -Target clean

# Generate regional charter (standard 3-level configuration)
pwsh -File tools/generate-framework.ps1 -Config en/configs/standard-3level.yml

# Generate local charter (compact 2-level configuration)
pwsh -File tools/generate-framework.ps1 -Config en/configs/compact-2level.yml
```

## Dependencies

- PowerShell 7.0 or later (`pwsh`).
- `pandoc` 3.0 or later.
- `typst` 0.10 or later (preferred), or `xelatex` as fallback.
- A `legal.csl` citation style file at `assets/csl/legal.csl`.
- LaTeX templates in `templates/` (`legal-book.tex`, `cover-page.tex`).

## Outputs

| Path | Contents |
|---|---|
| `output/en/files/` | Generated PDFs (consolidated and per-group), 14 files totaling approximately 18 MB. |
| `build/` | Generated framework charters, generation report, migration guide. |

Both directories are build artifacts. Do not commit their contents except by explicit request.

## Cross-references

- Back to: [Root README](../README.md)
- [Script Authoring Guide](AGENTS.md) (encoding rules, CI integration, gotchas)
- [Framework Architecture](../docs/FRAMEWORK-ARCHITECTURE.md)
- [Content Modules](../en/modules/)
