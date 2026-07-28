<#
.SYNOPSIS
    Runs all QA gate scripts and aggregates results.
.PARAMETER Baseline
    Pass -Baseline through to individual gates to create/refresh baselines.
.OUTPUTS
    Aggregated PASS/FAIL output with summary line.
    Exit code 0 if ALL gates pass, 1 if ANY gate fails.
#>
param(
    [switch]$Baseline
)

$ErrorActionPreference = "Stop"
$gateDir = $PSScriptRoot
$gates = Get-ChildItem -Path $gateDir -File -Filter "gate-*.ps1" | Sort-Object Name

$totalGates = $gates.Count
$passedGates = 0
$failedGates = 0
$failedGateNames = @()

foreach ($gate in $gates) {
    Write-Output "--- Running $($gate.Name) ---"
    
    $output = if ($Baseline) {
        & $gate.FullName -Baseline 2>&1
    } else {
        & $gate.FullName 2>&1
    }
    
    $output | ForEach-Object { Write-Output $_ }
    
    # Determine pass/fail from output
    $hasFail = $false
    foreach ($line in $output) {
        if ($line -match "^FAIL:") {
            $hasFail = $true
            break
        }
    }
    
    if ($hasFail) {
        $failedGates++
        $failedGateNames += $gate.Name
        Write-Output "RESULT: FAIL ($($gate.Name))"
    } else {
        $passedGates++
        Write-Output "RESULT: PASS ($($gate.Name))"
    }
    Write-Output ""
}

# Summary
$passedCount = $passedGates
$failedCount = $failedGates
$totalCount = $totalGates

Write-Output "=== GATE SUMMARY ==="
if ($failedCount -eq 0) {
    Write-Output "ALL GATES PASSED ($passedCount/$totalCount)"
    exit 0
} else {
    Write-Output "GATES FAILED ($failedCount/$totalCount failed)"
    foreach ($name in $failedGateNames) {
        Write-Output "  FAILED: $name"
    }
    exit 1
}
