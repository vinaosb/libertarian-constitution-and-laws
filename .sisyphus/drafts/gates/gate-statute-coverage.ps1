param(
    [switch]$Baseline
)

$ErrorActionPreference = "Stop"
$repoRoot = Resolve-Path "$PSScriptRoot\..\..\.."
$baselineFile = "$PSScriptRoot\..\baselines\statute-coverage-baseline.json"
$statutesFile = Join-Path $repoRoot "statutes-draft.md"

if (-not (Test-Path $statutesFile)) {
    Write-Output "FAIL: statutes-draft.md not found"
    exit 1
}

# Match both old format "## Statute N:" and new format "## Statute NNNN"
$matches = Select-String -Path $statutesFile -Pattern "^## Statute \d+" -AllMatches
$count = $matches.Matches.Count

# Check for duplicates
$headings = @()
foreach ($m in $matches.Matches) {
    $headings += $m.Value
}
$dupes = $headings | Group-Object | Where-Object { $_.Count -gt 1 }

if ($dupes) {
    Write-Output "FAIL: Duplicate statute headings found:"
    $dupes | ForEach-Object { Write-Output "  $($_.Name) appears $($_.Count) times" }
} else {
    Write-Output "PASS: $count unique statute headings found"
}

$results = @{ count = $count; duplicates = $dupes.Count }

if ($Baseline) {
    $json = $results | ConvertTo-Json
    [System.IO.File]::WriteAllText($baselineFile, $json, [System.Text.UTF8Encoding]::new($false))
    Write-Output "Baseline written to $baselineFile"
} elseif (Test-Path $baselineFile) {
    $savedBaseline = Get-Content $baselineFile -Raw | ConvertFrom-Json
    if ($savedBaseline.count -ne $count) {
        Write-Output "FAIL: Statute count changed ($($savedBaseline.count) -> $count)"
    } else {
        Write-Output "PASS: Statute count matches baseline ($count)"
    }
} else {
    Write-Output "No baseline file found. Run with -Baseline to create one."
}
