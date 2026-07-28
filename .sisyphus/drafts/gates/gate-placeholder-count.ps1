param(
    [switch]$Baseline
)

$ErrorActionPreference = "Stop"
$repoRoot = Resolve-Path "$PSScriptRoot\..\..\.."
$baselineFile = "$PSScriptRoot\..\baselines\placeholder-count-baseline.json"
$sourceFiles = @()
$sourceDirs = @("en\national\constitution", "en\national\annexes", "en\national\statutes", "en\national\treaties", "en\regional", "en\local")
foreach ($dir in $sourceDirs) {
    $fullDir = Join-Path $repoRoot $dir
    if (Test-Path $fullDir) { $sourceFiles += (Get-ChildItem -Path $fullDir -Recurse -File -Filter "*.md" | Select-Object -ExpandProperty FullName) }
}
$regPath = Join-Path $repoRoot "en\national\regulations.md"
if (Test-Path $regPath) { $sourceFiles += $regPath }

$total = 0
$perFile = @{}

foreach ($file in $sourceFiles) {
    $content = Get-Content -LiteralPath $file -Raw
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
