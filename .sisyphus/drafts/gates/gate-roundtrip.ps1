param(
    [switch]$Baseline
)

$ErrorActionPreference = "Stop"
$repoRoot = Resolve-Path "$PSScriptRoot\..\..\.."
$baselineFile = "$PSScriptRoot\..\baselines\roundtrip-baseline.json"
$utf8NoBom = [System.Text.UTF8Encoding]::new($false)
# Aggregate per document group instead of flat consolidated files
$docGroups = @{
    "constitution" = "en\national\constitution"
    "annexes"      = "en\national\annexes"
    "statutes"     = "en\national\statutes"
    "treaties"     = "en\national\treaties"
    "regional"     = "en\regional"
    "local"        = "en\local"
}

$results = @{}

foreach ($group in $docGroups.Keys) {
    $dir = Join-Path $repoRoot $docGroups[$group]
    $totalLines = 0
    $totalBytes = 0
    if (Test-Path $dir) {
        foreach ($f in (Get-ChildItem -Path $dir -Recurse -File -Filter "*.md")) {
            # Use explicit UTF-8 encoding for cross-platform consistency
            $content = [System.IO.File]::ReadAllText($f.FullName, $utf8NoBom)
            $lines = ($content -split "`r`n|`n").Count
            if ($content.EndsWith("`n") -or $content.EndsWith("`r`n")) { $lines-- }
            $totalLines += $lines
            $totalBytes += $utf8NoBom.GetByteCount($content)
        }
    }
    $results[$group] = @{ lines = $totalLines; bytes = $totalBytes }
    Write-Output "PASS: $group - $totalLines lines, $totalBytes bytes"
}

# Include regulations.md
$regPath = Join-Path $repoRoot "en\national\regulations.md"
if (Test-Path $regPath) {
    $content = [System.IO.File]::ReadAllText($regPath, $utf8NoBom)
    $lines = ($content -split "`r`n|`n").Count
    if ($content.EndsWith("`n") -or $content.EndsWith("`r`n")) { $lines-- }
    $bytes = $utf8NoBom.GetByteCount($content)
    $results["regulations"] = @{ lines = $lines; bytes = $bytes }
    Write-Output "PASS: regulations - $lines lines, $bytes bytes"
}

if ($Baseline) {
    $json = $results | ConvertTo-Json
    [System.IO.File]::WriteAllText($baselineFile, $json, [System.Text.UTF8Encoding]::new($false))
    Write-Output "Baseline written to $baselineFile"
} elseif (Test-Path $baselineFile) {
    $savedBaseline = Get-Content $baselineFile -Raw | ConvertFrom-Json
    $allPass = $true
    foreach ($file in $results.Keys) {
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
