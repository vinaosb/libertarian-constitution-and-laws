param(
    [switch]$Baseline
)

$ErrorActionPreference = "Stop"
$repoRoot = Resolve-Path "$PSScriptRoot\..\..\.."
$baselineFile = "$PSScriptRoot\..\baselines\roundtrip-baseline.json"
$sourceFiles = @(
    "constitution-draft.md",
    "annexes-draft.md",
    "statutes-draft.md",
    "treaties-draft.md",
    "regional-draft.md",
    "regulations-draft.md",
    "local-draft.md"
)

$results = @{}

foreach ($file in $sourceFiles) {
    $path = Join-Path $repoRoot $file
    if (-not (Test-Path $path)) {
        Write-Output "FAIL: $file not found"
        continue
    }
    $content = Get-Content -Path $path -Raw
    $lines = ($content -split "`r`n|`n").Count
    if ($content.EndsWith("`n") -or $content.EndsWith("`r`n")) {
        $lines--  # trailing newline doesn't count as a line
    }
    $bytes = [System.Text.Encoding]::UTF8.GetBytes($content).Length
    $results[$file] = @{ lines = $lines; bytes = $bytes }
    Write-Output "PASS: $file - $lines lines, $bytes bytes"
}

if ($Baseline) {
    $json = $results | ConvertTo-Json
    [System.IO.File]::WriteAllText($baselineFile, $json, [System.Text.UTF8Encoding]::new($false))
    Write-Output "Baseline written to $baselineFile"
} elseif (Test-Path $baselineFile) {
    $savedBaseline = Get-Content $baselineFile -Raw | ConvertFrom-Json
    $allPass = $true
    foreach ($file in $sourceFiles) {
        if (-not $results.ContainsKey($file)) { continue }
        $b = $savedBaseline.$file
        $r = $results[$file]
        if ($b.lines -ne $r.lines -or $b.bytes -ne $r.bytes) {
            Write-Output "FAIL: $file changed (lines: $($b.lines)->$($r.lines), bytes: $($b.bytes)->$($r.bytes))"
            $allPass = $false
        }
    }
    if ($allPass) { Write-Output "PASS: All files match baseline" }
} else {
    Write-Output "No baseline file found. Run with -Baseline to create one."
}
