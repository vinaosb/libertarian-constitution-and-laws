param(
    [switch]$Baseline
)

$ErrorActionPreference = "Stop"
$repoRoot = Resolve-Path "$PSScriptRoot\..\..\.."
$baselineFile = "$PSScriptRoot\..\baselines\statute-coverage-baseline.json"
$statutesDir = Join-Path $repoRoot "en\national\statutes"
if (-not (Test-Path $statutesDir)) {
    Write-Output "FAIL: en/national/statutes directory not found"
    exit 1
}

# Scan all statute volume files for statute headings
# Volume 01 uses "## Ordinary Statute NNNN" format; other volumes use "## Statute NNNN"
$allMatches = @()
foreach ($f in (Get-ChildItem -Path $statutesDir -File -Filter "*.md")) {
    $fileMatches = Select-String -LiteralPath $f.FullName -Pattern "^## (?:Ordinary )?Statute \d+" -AllMatches
    foreach ($m in $fileMatches.Matches) { $allMatches += $m.Value }
}

$count = $allMatches.Count
$dupes = $allMatches | Group-Object | Where-Object { $_.Count -gt 1 }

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
