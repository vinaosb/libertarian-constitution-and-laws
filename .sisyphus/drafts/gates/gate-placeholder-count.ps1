param(
    [switch]$Baseline
)

$ErrorActionPreference = "Stop"
$repoRoot = Resolve-Path "$PSScriptRoot\..\..\.."
$baselineFile = "$PSScriptRoot\..\baselines\placeholder-count-baseline.json"
$sourceFiles = @(
    "constitution-draft.md",
    "annexes-draft.md",
    "statutes-draft.md",
    "treaties-draft.md",
    "regional-draft.md",
    "regulations-draft.md",
    "local-draft.md"
)

$total = 0
$perFile = @{}

foreach ($file in $sourceFiles) {
    $path = Join-Path $repoRoot $file
    if (-not (Test-Path $path)) {
        Write-Output "FAIL: $file not found"
        continue
    }
    $content = Get-Content -Path $path -Raw
    $matches = [regex]::Matches($content, '\[TO BE DETERMINED BY ADOPTING COUNTRY\]')
    $count = $matches.Count
    $perFile[$file] = $count
    $total += $count
    Write-Output "PASS: $file - $count placeholders"
}

Write-Output "PASS: Total placeholders = $total"

$results = @{ total = $total; perFile = $perFile }

if ($Baseline) {
    $json = $results | ConvertTo-Json
    [System.IO.File]::WriteAllText($baselineFile, $json, [System.Text.UTF8Encoding]::new($false))
    Write-Output "Baseline written to $baselineFile"
} elseif (Test-Path $baselineFile) {
    $savedBaseline = Get-Content $baselineFile -Raw | ConvertFrom-Json
    if ($savedBaseline.total -ne $total) {
        Write-Output "FAIL: Placeholder count changed ($($savedBaseline.total) -> $total)"
    } else {
        Write-Output "PASS: Placeholder count matches baseline ($total)"
    }
} else {
    Write-Output "No baseline file found. Run with -Baseline to create one."
}
