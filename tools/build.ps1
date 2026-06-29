<#
.SYNOPSIS
    Build PDFs for the Libertarian Legal Framework.
.DESCRIPTION
    Invokes the Makefile or falls back to direct pandoc invocation.
    Supports en (complete PDF) and en-chapters (individual chapter PDFs) targets.
.PARAMETER Lang
    Language code (default: "en").
.PARAMETER Target
    Build target: "en", "en-chapters", or "clean" (default: "en").
.PARAMETER Verbose
    Enable verbose output.
#>
[CmdletBinding()]
param(
    [Parameter()]
    [string]$Lang = "en",

    [Parameter()]
    [ValidateSet("en", "en-chapters", "clean")]
    [string]$Target = "en"
)

$RepoRoot = Resolve-Path "$PSScriptRoot\.."
$BuildDir = Join-Path (Join-Path $RepoRoot "build") $Lang

# Source files in legal document order
$Sources = @(
    "en/national/constitution/00-full-constitution.md",
    "en/national/constitution/01-foundations-and-rights.md",
    "en/national/constitution/02-government-structure.md",
    "en/national/constitution/03-collective-functions.md",
    "en/national/constitution/04-economic-framework.md",
    "en/national/constitution/05-criminal-justice.md",
    "en/national/constitution/06-citizenship-emergency-secession.md",
    "en/national/constitution/07-amendment-transition-supremacy.md",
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

# Check tool availability
$HasPandoc = $null -ne (Get-Command pandoc -ErrorAction SilentlyContinue)
$HasXelatex = $null -ne (Get-Command xelatex -ErrorAction SilentlyContinue)
$HasMake = $null -ne (Get-Command make -ErrorAction SilentlyContinue)

if (-not $HasPandoc) {
    Write-Error "pandoc is required but not found. Install pandoc (https://pandoc.org) and ensure it is on PATH."
    exit 1
}

if (-not $HasXelatex) {
    if ($Target -eq "clean") {
        Write-Warning "xelatex not found -- not needed for clean target."
    } else {
        Write-Warning "xelatex not found. Install TeX Live or MiKTeX for PDF generation."
    }
}

function Invoke-DirectPandoc {
    param([string[]]$SourceFiles, [string]$OutputFile)

    $OutputDir = Split-Path $OutputFile -Parent
    if (-not (Test-Path $OutputDir)) {
        New-Item -ItemType Directory -Path $OutputDir -Force | Out-Null
    }

    $Template = Join-Path (Join-Path $RepoRoot "templates") "legal-book.tex"
    $Config = Join-Path (Join-Path $RepoRoot "config") "en.yaml"
    $Bibliography = Join-Path (Join-Path $RepoRoot "references") "en-references.bib"
    $Csl = Join-Path (Join-Path (Join-Path $RepoRoot "assets") "csl") "legal.csl"

    $resolvedSources = $SourceFiles | ForEach-Object { Join-Path $RepoRoot $_ }

    $args = @(
        $resolvedSources
        "--pdf-engine=xelatex"
        "--template=$Template"
        "--metadata-file=$Config"
        "--bibliography=$Bibliography"
        "--csl=$Csl"
        "-o", $OutputFile
    )

    Write-Verbose "Invoking: pandoc $($args -join ' ')"
    & pandoc $args
    if ($LASTEXITCODE -ne 0) {
        Write-Error "pandoc failed with exit code $LASTEXITCODE."
        exit $LASTEXITCODE
    }
}

function Invoke-DirectPandocChapters {
    foreach ($src in $Sources) {
        $chapter = [System.IO.Path]::GetFileNameWithoutExtension($src)
        $outFile = Join-Path $BuildDir "$chapter.pdf"
        Write-Verbose "Building chapter: $chapter"
        Invoke-DirectPandoc -SourceFiles @((Join-Path $RepoRoot $src)) -OutputFile $outFile
    }
}

function Invoke-Clean {
    Write-Verbose "Cleaning $BuildDir ..."
    if (Test-Path $BuildDir) {
        Get-ChildItem -Path $BuildDir -Include @("*.pdf", "*.tex", "*.aux", "*.log", "*.out", "*.toc", "*.bbl", "*.blg", "*.fls", "*.fdb_latexmk", "*.synctex.gz") -Recurse |
            Remove-Item -Force
        Write-Verbose "Clean completed."
    } else {
        Write-Verbose "Build directory does not exist -- nothing to clean."
    }
}

switch ($Target) {
    "clean" {
        Invoke-Clean
        break
    }
    "en" {
        $outputFile = Join-Path $BuildDir "complete-legal-framework.pdf"

        if ($HasMake) {
            Write-Verbose "Invoking: make $Target"
            Push-Location $RepoRoot
            try {
                & make $Target
                if ($LASTEXITCODE -ne 0) {
                    throw "make failed with exit code $LASTEXITCODE."
                }
            } finally {
                Pop-Location
            }
        } else {
            Write-Verbose "make not found -- falling back to direct pandoc invocation."
            Invoke-DirectPandoc -SourceFiles $Sources -OutputFile $outputFile
        }
        break
    }
    "en-chapters" {
        if ($HasMake) {
            Write-Verbose "Invoking: make $Target"
            Push-Location $RepoRoot
            try {
                & make $Target
                if ($LASTEXITCODE -ne 0) {
                    throw "make failed with exit code $LASTEXITCODE."
                }
            } finally {
                Pop-Location
            }
        } else {
            Write-Verbose "make not found -- falling back to direct pandoc invocation."
            Invoke-DirectPandocChapters
        }
        break
    }
}
