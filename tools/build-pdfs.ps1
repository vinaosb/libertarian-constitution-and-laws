<#
.SYNOPSIS
    Build PDFs for the Libertarian Legal Framework using pandoc + typst.
.DESCRIPTION
    Generates professional PDFs from the Markdown source files.
    Outputs to the output/en/files/ directory.
    Requires: pandoc (3.0+) and typst (0.10+) on PATH.

    Font requirements when using the xelatex fallback engine:
      - Linux: install texlive-fonts-extra (and texlive-fonts-recommended)
        to provide Latin Modern and other TeX fonts used by the template.
      - macOS: install mactex or basictex which bundles the same fonts.
      - Windows: MiKTeX or a full TeX Live install provides the fonts.
.PARAMETER Target
    "all"       (default) Generate consolidated + per-group PDFs.
    "consolidated"  Generate only the single consolidated PDF.
    "groups"    Generate only per-group PDFs.
    "clean"     Remove all generated PDFs from output/en/files/.
.PARAMETER Engine
    "typst"     (default) Use typst engine (lightweight, no LaTeX needed).
    "xelatex"   Use xelatex engine (requires LaTeX installation).
.EXAMPLE
    pwsh -File tools/build-pdfs.ps1
    pwsh -File tools/build-pdfs.ps1 -Target consolidated
    pwsh -File tools/build-pdfs.ps1 -Target clean
#>
[CmdletBinding()]
param(
    [Parameter()]
    [ValidateSet("all", "consolidated", "groups", "clean")]
    [string]$Target = "all",

    [Parameter()]
    [ValidateSet("typst", "xelatex")]
    [string]$Engine = "typst"
)

$RepoRoot = Resolve-Path "$PSScriptRoot\.."
$OutputDir = Join-Path $RepoRoot "output\en\files"

# Check prerequisites
$HasPandoc = $null -ne (Get-Command pandoc -ErrorAction SilentlyContinue)
if (-not $HasPandoc) {
    Write-Error "pandoc is required but not found. Install from https://pandoc.org"
    exit 1
}

$EngineCmd = $Engine
if ($Engine -eq "typst") {
    $HasTypst = $null -ne (Get-Command typst -ErrorAction SilentlyContinue)
    if (-not $HasTypst) {
        Write-Warning "typst not found. Install from https://github.com/typst/typst/releases or your platform package manager."
        Write-Warning "Falling back to xelatex if available."
        $HasXelatex = $null -ne (Get-Command xelatex -ErrorAction SilentlyContinue)
        if ($HasXelatex) {
            $EngineCmd = "xelatex"
        } else {
            Write-Error "Neither typst nor xelatex found. Install one of them."
            exit 1
        }
    }
} elseif ($Engine -eq "xelatex") {
    $HasXelatex = $null -ne (Get-Command xelatex -ErrorAction SilentlyContinue)
    if (-not $HasXelatex) {
        Write-Error "xelatex not found. Install MiKTeX or TeX Live, or use -Engine typst."
        exit 1
    }
}

# Source groups
$Groups = [ordered]@{
    "constitution" = @(
        "en/national/constitution/00-full-constitution.md"
    )
    "annexes" = @(
        "en/national/annexes/01-security-and-defense.md",
        "en/national/annexes/02-governance-and-elections.md",
        "en/national/annexes/03-territory-and-environment.md"
    )
    "statutes-vol-01-constitutional-electoral" = @(
        "en/national/statutes/01-constitutional-and-electoral.md"
    )
    "statutes-vol-02-criminal-civil" = @(
        "en/national/statutes/02-criminal-civil-procedural.md"
    )
    "statutes-vol-03-commercial-business" = @(
        "en/national/statutes/03-commercial-and-business.md"
    )
    "statutes-vol-04-financial-regulation" = @(
        "en/national/statutes/04-financial-regulation.md"
    )
    "statutes-vol-05-social-law" = @(
        "en/national/statutes/05-social-law.md"
    )
    "statutes-vol-06-environmental" = @(
        "en/national/statutes/06-environmental-and-natural-resources.md"
    )
    "statutes-vol-07-property-transport" = @(
        "en/national/statutes/07-property-transport-admin.md"
    )
    "treaties" = @(
        "en/national/treaties/01-tier-essential.md",
        "en/national/treaties/02-tier-important.md",
        "en/national/treaties/03-tier-beneficial.md"
    )
    "regulations" = @(
        "en/national/regulations.md"
    )
    "regional-model-statutes" = @(
        "en/regional/model-statutes/01001-regional-education-implementation.md",
        "en/regional/model-statutes/01002-regional-healthcare-delivery.md",
        "en/regional/model-statutes/01003-regional-transport-coordination.md",
        "en/regional/model-statutes/01004-regional-watershed-management.md",
        "en/regional/model-statutes/01005-regional-fire-response-coordination.md"
    )
    "local-model-ordinances" = @(
        "en/local/model-ordinances/01001-local-governance.md",
        "en/local/model-ordinances/01002-waste-collection.md",
        "en/local/model-ordinances/01003-local-streets-and-right-of-way.md",
        "en/local/model-ordinances/01004-fire-and-emergency-coordination.md",
        "en/local/model-ordinances/01005-local-services-transition.md",
        "en/local/model-ordinances/01006-voluntary-zoning.md",
        "en/local/model-ordinances/01007-drinking-water-supply.md",
        "en/local/model-ordinances/01008-wastewater-and-sewer.md",
        "en/local/model-ordinances/01009-district-heating-optional.md"
    )
}

# Consolidated source list (national level only, in legal order)
$ConsolidatedSources = @(
    "en/national/constitution/00-full-constitution.md",
    "en/national/annexes/01-security-and-defense.md",
    "en/national/annexes/02-governance-and-elections.md",
    "en/national/annexes/03-territory-and-environment.md",
    "en/national/statutes/01-constitutional-and-electoral.md",
    "en/national/statutes/02-criminal-civil-procedural.md",
    "en/national/statutes/03-commercial-and-business.md",
    "en/national/statutes/04-financial-regulation.md",
    "en/national/statutes/05-social-law.md",
    "en/national/statutes/06-environmental-and-natural-resources.md",
    "en/national/statutes/07-property-transport-admin.md",
    "en/national/treaties/01-tier-essential.md",
    "en/national/treaties/02-tier-important.md",
    "en/national/treaties/03-tier-beneficial.md",
    "en/national/regulations.md"
)

function Invoke-Clean {
    if (Test-Path $OutputDir) {
        $pdfs = Get-ChildItem $OutputDir -Filter "*.pdf" -ErrorAction SilentlyContinue
        if ($pdfs) {
            $pdfs | Remove-Item -Force
            Write-Host "Removed $($pdfs.Count) PDF(s) from $OutputDir"
        } else {
            Write-Host "No PDFs found in $OutputDir"
        }
    } else {
        Write-Host "Output directory does not exist."
    }
}

function Invoke-BuildGroup {
    param([string]$GroupName, [string[]]$Sources)

    $resolved = $Sources | ForEach-Object { Join-Path $RepoRoot $_ }
    $outFile = Join-Path $OutputDir "$GroupName.pdf"
    $titleBase = $GroupName -replace "-", " "
    $titleDisplay = [regex]::Replace($titleBase, '\b\w', { param($m) $m.Value.ToUpper() })

    Write-Host "Building: $GroupName.pdf ..." -NoNewline
    & pandoc $resolved `
        --pdf-engine=$EngineCmd `
        --from="markdown-yaml_metadata_block" `
        --toc --toc-depth=3 `
        -V title=$titleDisplay `
        -V author="[TO BE DETERMINED BY ADOPTING COUNTRY]" `
        -o $outFile
    $exit = $LASTEXITCODE

    if ($exit -ne 0) {
        Write-Host " FAILED (pandoc exit code $exit)" -ForegroundColor Red
        return $false
    }
    if (-not (Test-Path $outFile)) {
        Write-Host " FAILED (output file not created)" -ForegroundColor Red
        return $false
    }
    $sizeKB = [math]::Round((Get-Item $outFile).Length / 1KB, 0)
    Write-Host " OK ($sizeKB KB)" -ForegroundColor Green
    return $true
}

function Invoke-BuildConsolidated {
    $resolved = $ConsolidatedSources | ForEach-Object { Join-Path $RepoRoot $_ }
    $outFile = Join-Path $OutputDir "consolidated-legal-framework.pdf"

    Write-Host "Building: consolidated-legal-framework.pdf ($($ConsolidatedSources.Count) files) ..." -NoNewline
    & pandoc $resolved `
        --pdf-engine=$EngineCmd `
        --from="markdown-yaml_metadata_block" `
        --toc --toc-depth=3 `
        -V title="Libertarian Legal Framework" `
        -V subtitle="Complete Codified Legal System" `
        -V author="[TO BE DETERMINED BY ADOPTING COUNTRY]" `
        -V date="[TO BE DETERMINED BY ADOPTING COUNTRY]" `
        -o $outFile
    $exit = $LASTEXITCODE

    if ($exit -ne 0) {
        Write-Host " FAILED (pandoc exit code $exit)" -ForegroundColor Red
        return $false
    }
    if (-not (Test-Path $outFile)) {
        Write-Host " FAILED (output file not created)" -ForegroundColor Red
        return $false
    }
    $sizeMB = [math]::Round((Get-Item $outFile).Length / 1MB, 2)
    Write-Host " OK ($sizeMB MB)" -ForegroundColor Green
    return $true
}

# Main
Write-Host "PDF Build System - Libertarian Legal Framework"
Write-Host "Engine: $EngineCmd"
Write-Host "Output: $OutputDir"
Write-Host ""

# Create output directory
if (-not (Test-Path $OutputDir)) {
    New-Item -ItemType Directory -Path $OutputDir -Force | Out-Null
}

# Failure counter shared across all targets so a non-zero exit is reported
# whenever any single PDF fails to build.
$script:failed = 0

switch ($Target) {
    "clean" {
        Invoke-Clean
    }
    "consolidated" {
        $result = Invoke-BuildConsolidated
        if (-not $result) { $script:failed++ }
    }
    "groups" {
        $success = 0
        foreach ($group in $Groups.Keys) {
            $result = Invoke-BuildGroup -GroupName $group -Sources $Groups[$group]
            if ($result) { $success++ } else { $script:failed++ }
        }
        Write-Host ""
        Write-Host "Done: $success succeeded, $script:failed failed."
    }
    "all" {
        $success = 0
        foreach ($group in $Groups.Keys) {
            $result = Invoke-BuildGroup -GroupName $group -Sources $Groups[$group]
            if ($result) { $success++ } else { $script:failed++ }
        }
        $consResult = Invoke-BuildConsolidated
        if ($consResult) { $success++ } else { $script:failed++ }

        Write-Host ""
        $totalPDFs = (Get-ChildItem $OutputDir -Filter "*.pdf").Count
        $totalSize = [math]::Round((Get-ChildItem $OutputDir -Filter "*.pdf" | Measure-Object -Property Length -Sum).Sum / 1MB, 2)
        Write-Host "Total: $totalPDFs PDFs, $totalSize MB in output/en/files/"
        Write-Host "Done: $success succeeded, $script:failed failed."
    }
}

# Fail the script if any PDF build failed, so CI catches regressions.
if ($script:failed -gt 0) {
    Write-Error "$($script:failed) PDF(s) failed to build"
    exit 1
}

exit 0
