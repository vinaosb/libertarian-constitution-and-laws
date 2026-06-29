param(
    [switch]$Baseline
)

$ErrorActionPreference = "Stop"
$repoRoot = Resolve-Path "$PSScriptRoot\..\..\.."
$baselineFile = "$PSScriptRoot\..\baselines\agents-refs-baseline.json"
$agentsFile = Join-Path $repoRoot "AGENTS.md"

if (-not (Test-Path $agentsFile)) {
    Write-Output "FAIL: AGENTS.md not found"
    exit 1
}

$content = Get-Content -Path $agentsFile -Raw
$matches = [regex]::Matches($content, '-draft\.md')
$count = $matches.Count

if ($count -eq 0) {
    Write-Output "PASS: No -draft.md references in AGENTS.md"
} else {
    Write-Output "FAIL: $count -draft.md references found in AGENTS.md"
    # Show context lines
    $lines = Get-Content -Path $agentsFile
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -match '-draft\.md') {
            Write-Output "  Line $($i+1): $($lines[$i].Trim())"
        }
    }
}

$results = @{ count = $count }

if ($Baseline) {
    $json = $results | ConvertTo-Json
    [System.IO.File]::WriteAllText($baselineFile, $json, [System.Text.UTF8Encoding]::new($false))
    Write-Output "Baseline written to $baselineFile"
} elseif (Test-Path $baselineFile) {
    $savedBaseline = Get-Content $baselineFile -Raw | ConvertFrom-Json
    if ($savedBaseline.count -ne $count) {
        Write-Output "FAIL: AGENTS.md -draft.md reference count changed ($($savedBaseline.count) -> $count)"
    } else {
        Write-Output "PASS: AGENTS.md -draft.md reference count matches baseline ($count)"
    }
} else {
    Write-Output "No baseline file found. Run with -Baseline to create one."
}
