param(
    [switch]$Baseline
)

$ErrorActionPreference = "Stop"
$repoRoot = Resolve-Path "$PSScriptRoot\..\..\.."
$baselineFile = "$PSScriptRoot\..\baselines\xref-count-baseline.json"
$sourceFiles = @(
    "constitution-draft.md",
    "annexes-draft.md",
    "statutes-draft.md",
    "treaties-draft.md",
    "regional-draft.md",
    "regulations-draft.md",
    "local-draft.md"
)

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
    $path = Join-Path $repoRoot $file
    if (-not (Test-Path $path)) {
        Write-Output "FAIL: $file not found"
        continue
    }
    $content = Get-Content -Path $path -Raw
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
