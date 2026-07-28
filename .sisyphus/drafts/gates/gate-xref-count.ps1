param(
    [switch]$Baseline
)

$ErrorActionPreference = "Stop"
$repoRoot = Resolve-Path "$PSScriptRoot\..\..\.."
$baselineFile = "$PSScriptRoot\..\baselines\xref-count-baseline.json"
$sourceFiles = @()
$sourceDirs = @("en\national\constitution", "en\national\annexes", "en\national\statutes", "en\national\treaties", "en\regional", "en\local")
foreach ($dir in $sourceDirs) {
    $fullDir = Join-Path $repoRoot $dir
    if (Test-Path $fullDir) { $sourceFiles += (Get-ChildItem -Path $fullDir -Recurse -File -Filter "*.md" | Select-Object -ExpandProperty FullName) }
}
$regPath = Join-Path $repoRoot "en\national\regulations.md"
if (Test-Path $regPath) { $sourceFiles += $regPath }

$patterns = @{
    "Article"     = "Article \d+"
    "Annex"       = "Annex \d+"
    "Statute"     = "Statute \d{4}"
    "Treaty"      = "Treaty \d{3}"
    "Regulation"  = "Regulation \d{6}"
    "RegionalLaw" = "Regional Law \d{5}"
    "Ordinance"   = "Ordinance \d{5}"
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
    Write-Output "PASS: $key count = $($results[$key])"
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
            Write-Output "FAIL: $key changed ($b -> $r)"
            $allPass = $false
        }
    }
    if ($allPass) { Write-Output "PASS: All cross-reference counts match baseline" }
} else {
    Write-Output "No baseline file found. Run with -Baseline to create one."
}
