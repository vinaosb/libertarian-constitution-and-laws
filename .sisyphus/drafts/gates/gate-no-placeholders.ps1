param(
    [switch]$Baseline
)

$ErrorActionPreference = "Stop"
$repoRoot = Resolve-Path "$PSScriptRoot\..\..\.."
$enDir = Join-Path $repoRoot "en"

if (-not (Test-Path $enDir)) {
    Write-Output "PASS: en/ directory does not exist (no generated output yet)"
    exit 0
}

# Exclude template/model directories and documentation files from scan
# Model legislation uses {{parameter}} legitimately for framework composition
# AGENTS.md and README.md contain documentation examples with {{ }}
# Use substring match (not path-separator-specific) so it works on both Windows and Linux CI
$excludePaths = @("model-ordinances", "model-statutes", "modules", "configs")
$excludeFiles = @("AGENTS.md", "README.md")

$files = Get-ChildItem -Path $enDir -Recurse -File | Where-Object {
    $skip = $false
    foreach ($ex in $excludePaths) {
        if ($_.FullName -like "*$ex*") { $skip = $true; break }
    }
    if ($excludeFiles -contains $_.Name) { $skip = $true }
    -not $skip
}
$totalUnresolved = 0

foreach ($file in $files) {
    $content = Get-Content -LiteralPath $file.FullName -Raw
    if ([string]::IsNullOrEmpty($content)) { continue }
    # Check for unresolved template variables in deliverable files
    $matches = [regex]::Matches($content, '\{\{')
    if ($matches.Count -gt 0) {
        Write-Output "FAIL: $($file.Name) has $($matches.Count) unresolved '{{' occurrences"
        $totalUnresolved += $matches.Count
    }
}

if ($totalUnresolved -eq 0) {
    Write-Output "PASS: No unresolved placeholders found in en/ directory"
} else {
    Write-Output "FAIL: $totalUnresolved total unresolved placeholders found"
}

# No baseline needed for this gate (no generated output yet)
if ($Baseline) {
    Write-Output "No baseline needed for this gate"
}
