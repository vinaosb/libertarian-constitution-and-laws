param(
    [switch]$Baseline
)

$ErrorActionPreference = "Stop"
$repoRoot = Resolve-Path "$PSScriptRoot\..\..\.."
$enDir = Join-Path $repoRoot "en"

if (-not (Test-Path $enDir)) {
    Write-Output "PASS: en/ directory does not exist (no generated output yet)"
    exit 0
}

$files = Get-ChildItem -Path $enDir -Recurse -File
$totalUnresolved = 0

foreach ($file in $files) {
    $content = Get-Content -LiteralPath $file.FullName -Raw
    if ([string]::IsNullOrEmpty($content)) { continue }
    $matches = [regex]::Matches($content, '\{\{')
    if ($matches.Count -gt 0) {
        Write-Output "FAIL: $($file.Name) has $($matches.Count) unresolved '{{' occurrences"
        $totalUnresolved += $matches.Count
    }
}

if ($totalUnresolved -eq 0) {
    Write-Output "PASS: No unresolved '{{' placeholders found in en/ directory"
} else {
    Write-Output "FAIL: $totalUnresolved total unresolved '{{' placeholders found"
}

# No baseline needed for this gate (no generated output yet)
if ($Baseline) {
    Write-Output "No baseline needed for this gate"
}
