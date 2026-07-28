param(
    [switch]$Baseline
)

$ErrorActionPreference = "Stop"
$matrixFile = Join-Path (Resolve-Path "$PSScriptRoot\..\..\..") "docs\en\country-implementation-playbook\coverage-matrix.md"

if (-not (Test-Path $matrixFile)) {
    Write-Output "FAIL: Coverage Matrix not found at $matrixFile"
    exit 1
}

$content = Get-Content -LiteralPath $matrixFile -Raw
# Match table data rows and extract full lines
$lines = $content -split "`r?`n"
$totalCells = 0
$coveredCells = 0
$pendingCells = 0

foreach ($line in $lines) {
    if ($line -match '^\| \d+ \|') {
        $cells = [regex]::Matches($line, 'covered|same|pending|na')
        foreach ($cell in $cells) {
            $totalCells++
            if ($cell.Value -eq "covered" -or $cell.Value -eq "same" -or $cell.Value -eq "na") {
                $coveredCells++
            } elseif ($cell.Value -eq "pending") {
                $pendingCells++
            }
        }
    }
}

if ($pendingCells -eq 0) {
    Write-Output "PASS: Coverage Matrix complete ($coveredCells/$totalCells cells covered)"
} else {
    Write-Output "FAIL: Coverage Matrix has $pendingCells pending cells out of $totalCells"
}
