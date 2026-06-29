param(
    [switch]$Baseline
)

$ErrorActionPreference = "Stop"
$repoRoot = Resolve-Path "$PSScriptRoot\..\..\.."
$baselineFile = "$PSScriptRoot\..\baselines\draft-suffix-baseline.json"

$files = Get-ChildItem -Path $repoRoot -Filter "*-draft.md" -File
$count = $files.Count

if ($count -eq 0) {
    Write-Output "PASS: No *-draft.md files found"
} else {
    Write-Output "FAIL: $count *-draft.md files found:"
    $files | ForEach-Object { Write-Output "  $($_.Name)" }
}

$results = @{ count = $count; files = $files.Name }

if ($Baseline) {
    $json = $results | ConvertTo-Json
    [System.IO.File]::WriteAllText($baselineFile, $json, [System.Text.UTF8Encoding]::new($false))
    Write-Output "Baseline written to $baselineFile"
} elseif (Test-Path $baselineFile) {
    $savedBaseline = Get-Content $baselineFile -Raw | ConvertFrom-Json
    if ($savedBaseline.count -ne $count) {
        Write-Output "FAIL: Draft suffix file count changed ($($savedBaseline.count) -> $count)"
    } else {
        Write-Output "PASS: Draft suffix count matches baseline ($count)"
    }
} else {
    Write-Output "No baseline file found. Run with -Baseline to create one."
}
