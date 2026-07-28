param(
    [switch]$Baseline
)

$ErrorActionPreference = "Stop"
$repoRoot = Resolve-Path "$PSScriptRoot\..\..\.."
$configDir = Join-Path $repoRoot "software\press-configs"

if (-not (Test-Path $configDir)) {
    Write-Output "PASS: No press-configs directory (no configs to validate)"
    exit 0
}

$configFiles = @()
$configFiles += Get-ChildItem -Path $configDir -File -Filter "*.yaml" -ErrorAction SilentlyContinue
$configFiles += Get-ChildItem -Path $configDir -File -Filter "*.yml" -ErrorAction SilentlyContinue
$configFiles += Get-ChildItem -Path $configDir -File -Filter "*.json" -ErrorAction SilentlyContinue

if ($configFiles.Count -eq 0) {
    Write-Output "PASS: No YAML or JSON config files found"
    exit 0
}

$allValid = $true
foreach ($file in $configFiles) {
    $content = Get-Content -LiteralPath $file.FullName -Raw
    if ($file.Extension -eq ".json") {
        try {
            $null = $content | ConvertFrom-Json -ErrorAction Stop
            Write-Output "PASS: $($file.Name) - valid JSON"
        } catch {
            Write-Output "FAIL: $($file.Name) - invalid JSON: $($_.Exception.Message)"
            $allValid = $false
        }
    } else {
        # Basic YAML validation: check for tab characters, which YAML forbids for indentation
        $lines = $content -split "`r?`n"
        $hasTab = $false
        foreach ($line in $lines) {
            if ($line -match "`t") {
                $hasTab = $true
                Write-Output "FAIL: $($file.Name) - contains tab character (YAML forbids tabs for indentation)"
                $allValid = $false
                break
            }
        }
        if (-not $hasTab) {
            Write-Output "PASS: $($file.Name) - basic YAML structure check passed"
        }
    }
}

if (-not $allValid) { exit 1 }
