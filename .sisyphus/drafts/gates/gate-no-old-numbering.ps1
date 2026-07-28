param(
    [switch]$Baseline
)

$ErrorActionPreference = "Stop"
$repoRoot = Resolve-Path "$PSScriptRoot\..\..\.."
$baselineFile = "$PSScriptRoot\..\baselines\old-numbering-baseline.json"

# Scan modular corpus recursively instead of flat consolidated files
$sourceDirs = @(
    "en\national\constitution",
    "en\national\annexes",
    "en\national\statutes",
    "en\national\treaties",
    "en\regional",
    "en\local"
)
$sourceFiles = @()
foreach ($dir in $sourceDirs) {
    $fullDir = Join-Path $repoRoot $dir
    if (Test-Path $fullDir) {
        $sourceFiles += (Get-ChildItem -Path $fullDir -Recurse -File -Filter "*.md" | Select-Object -ExpandProperty FullName)
    }
}
$regulationsPath = Join-Path $repoRoot "en\national\regulations.md"
if (Test-Path $regulationsPath) { $sourceFiles += $regulationsPath }

$patterns = @{
    "RomanNumeralArticles" = "Article [IVX]+"
    "LetterAnnexes"        = "Annex [A-Z]\b"
}

$results = @{}
foreach ($key in $patterns.Keys) {
    $results[$key] = 0
}

foreach ($file in $sourceFiles) {
    $content = Get-Content -LiteralPath $file -Raw
    foreach ($key in $patterns.Keys) {
        $matches = [regex]::Matches($content, $patterns[$key])
        $results[$key] += $matches.Count
    }
}

$allPass = $true
foreach ($key in $results.Keys) {
    if ($results[$key] -eq 0) {
        Write-Output "PASS: No $key found"
    } else {
        Write-Output "FAIL: $($results[$key]) instances of $key found"
        $allPass = $false
    }
}

if ($Baseline) {
    $json = $results | ConvertTo-Json
    [System.IO.File]::WriteAllText($baselineFile, $json, [System.Text.UTF8Encoding]::new($false))
    Write-Output "Baseline written to $baselineFile"
} elseif (Test-Path $baselineFile) {
    $savedBaseline = Get-Content $baselineFile -Raw | ConvertFrom-Json
    foreach ($key in $results.Keys) {
        $b = $savedBaseline.$key
        $r = $results[$key]
        if ($b -ne $r) {
            Write-Output "FAIL: $key count changed ($b -> $r)"
            $allPass = $false
        }
    }
    if ($allPass) { Write-Output "PASS: All old-numbering counts match baseline" }
} else {
    Write-Output "No baseline file found. Run with -Baseline to create one."
}
