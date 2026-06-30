<#
.SYNOPSIS
    Generates regional and local model charters from parameterized modules.

.DESCRIPTION
    Reads a governance configuration (standard-3level or compact-2level) from
    en/configs/<Config>.yml, assembles the floor, governance, services, and
    delegation-table modules into en/regional/model-charter.md and
    en/local/model-charter.md, and writes a generation report to the output
    directory.

    The template engine supports two operations:
      - Conditional sections: {{#if regional}}...{{else}}...{{/if}}
        (also the no-else form {{#if regional}}...{{/if}}).
      - Simple substitution:  {{parameter_name}} -> value from the active scope.

    Conditionals are resolved first so that {{param}} tokens inside the kept
    branch are then substituted. Tokens that have no value in the active scope
    are left as {{param}} for the gate script to catch.

    Output files are written BOM-less UTF-8 with LF line endings.

.PARAMETER Config
    Configuration name. Must match a file in en/configs/<Config>.yml.
    Shipped configs: "standard-3level", "compact-2level".

.PARAMETER OutputDir
    Directory for the generation report. Defaults to "build". A relative path
    is resolved against the repository root (the parent of tools/).

.PARAMETER Verbose
    Show detailed processing information. This is the standard PowerShell
    -Verbose common parameter; pass -Verbose to enable detailed log output.

.EXAMPLE
    .\tools\generate-framework.ps1 -Config standard-3level
    Generates charters using the three-level configuration.

.EXAMPLE
    .\tools\generate-framework.ps1 -Config compact-2level -Verbose
    Generates charters using the two-level configuration with detail.
#>

# CmdletBinding enables the standard -Verbose common parameter, which sets
# $VerbosePreference. Write-Log routes through Write-Verbose so the detailed
# output is shown only when -Verbose is supplied.
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [ValidatePattern('^[A-Za-z0-9._-]+$')]
    [string]$Config,

    [string]$OutputDir = "build"
)

# ============================================================================
# Paths
# ============================================================================
$repoRoot      = Split-Path -Parent $PSScriptRoot
$modulesDir    = Join-Path $repoRoot "en\modules"
$configsDir    = Join-Path $repoRoot "en\configs"
$regionalOutDir = Join-Path $repoRoot "en\regional"
$localOutDir    = Join-Path $repoRoot "en\local"
if ([System.IO.Path]::IsPathRooted($OutputDir)) {
    $outDirAbs = $OutputDir
} else {
    $outDirAbs = Join-Path $repoRoot $OutputDir
}
$configPath = Join-Path $configsDir "$Config.yml"

# ============================================================================
# Logging helpers
# ============================================================================
function Write-Log {
    param([string]$Message)
    Write-Verbose "[generate-framework] $Message"
}
function Write-Err {
    param([string]$Message)
    Write-Host "[generate-framework] ERROR: $Message" -ForegroundColor Red
}

# ============================================================================
# Build timestamp (reproducible)
# ----------------------------------------------------------------------------
# Honor the SOURCE_DATE_EPOCH environment variable when it is set so that
# repeated runs of this script against the same inputs produce byte-identical
# output. Falls back to the current UTC time when the variable is absent or
# cannot be parsed as a Unix epoch second.
# ============================================================================
function Get-BuildTimestamp {
    $epoch = $env:SOURCE_DATE_EPOCH
    if ($epoch) {
        try {
            $parsed = [int64]::Parse($epoch, [System.Globalization.NumberStyles]::Integer, [System.Globalization.CultureInfo]::InvariantCulture)
            return [DateTimeOffset]::FromUnixTimeSeconds($parsed).UtcDateTime.ToString('yyyy-MM-ddTHH:mm:ssZ')
        } catch {
            Write-Err "SOURCE_DATE_EPOCH='$epoch' is not a valid integer; falling back to current time."
        }
    }
    return (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
}

# ============================================================================
# Simple YAML reader
# ----------------------------------------------------------------------------
# Handles the flat-plus-two-sections structure used by the config files:
#   top_level_key: value
#   regional:
#     key: value
#   local:
#     key: value
# Quoted values have their surrounding quotes stripped. Literal null / ~ are
# treated as "no value" (the key is skipped so the token stays unresolved).
# Comments (#) and blank lines are ignored.
# ============================================================================
function ConvertFrom-YamlValue {
    param([string]$Raw)
    $v = $Raw.Trim()
    if ($v.Length -ge 2) {
        $first = $v[0]
        $last  = $v[$v.Length - 1]
        if (($first -eq '"' -and $last -eq '"') -or ($first -eq "'" -and $last -eq "'")) {
            $v = $v.Substring(1, $v.Length - 2)
        }
    }
    return $v
}

function Read-Config {
    param([string]$Path)
    if (-not (Test-Path -LiteralPath $Path)) {
        return $null
    }
    $top = @{}; $reg = @{}; $loc = @{}; $svc = @{}
    $section = $null
    $nullMarkers = @('null', 'Null', 'NULL', '~')
    foreach ($line in Get-Content -LiteralPath $Path) {
        if ($line -match '^\s*#') { continue }
        if ($line -match '^\s*$') { continue }
        # Section header or top-level key with empty value, e.g. "regional:" or "foo:"
        if ($line -match '^([A-Za-z_][\w]*):\s*$') {
            $k = $matches[1]
            if ($k -eq 'regional') { $section = 'regional'; continue }
            if ($k -eq 'local')    { $section = 'local';    continue }
            if ($k -eq 'services') { $section = 'services';  continue }
            $top[$k] = ''
            $section = $null
            continue
        }
        # Top-level key with value, e.g. "config_name: standard-3level"
        if ($line -match '^([A-Za-z_][\w]*):\s*(.+)$') {
            $k   = $matches[1]
            $val = ConvertFrom-YamlValue $matches[2]
            if ($nullMarkers -notcontains $val) { $top[$k] = $val }
            $section = $null
            continue
        }
        # Indented key with value under the current section
        if ($line -match '^\s+([A-Za-z_][\w]*):\s*(.+)$') {
            $k   = $matches[1]
            $val = ConvertFrom-YamlValue $matches[2]
            if ($nullMarkers -contains $val) { continue }
            if ($section -eq 'regional') { $reg[$k] = $val }
            elseif ($section -eq 'local') { $loc[$k] = $val }
            elseif ($section -eq 'services') { $svc[$k] = $val }
            continue
        }
        # Indented key with empty value under the current section
        if ($line -match '^\s+([A-Za-z_][\w]*):\s*$') {
            $k = $matches[1]
            if ($section -eq 'regional') { $reg[$k] = '' }
            elseif ($section -eq 'local') { $loc[$k] = '' }
            elseif ($section -eq 'services') { $svc[$k] = '' }
            continue
        }
    }
    return @{ Top = $top; Regional = $reg; Local = $loc; Services = $svc }
}

# ============================================================================
# Parameter map construction
# ----------------------------------------------------------------------------
# The regional charter is rendered with the regional scope; the local charter
# with the local scope. Both scopes also receive the top-level flags. A
# {{regional_name}} alias is added when regional.name is present so that local
# modules can reference the region by name.
# ============================================================================
function Build-ParamMap {
    param([hashtable]$Cfg, [string]$Scope)
    $map = @{}
    foreach ($k in $Cfg.Top.Keys) { $map[$k] = $Cfg.Top[$k] }
    if ($Scope -eq 'regional') {
        foreach ($k in $Cfg.Regional.Keys) { $map[$k] = $Cfg.Regional[$k] }
        if ($Cfg.Regional.ContainsKey('name') -and $Cfg.Regional['name']) {
            $map['regional_name'] = $Cfg.Regional['name']
        }
    } else {
        foreach ($k in $Cfg.Local.Keys) { $map[$k] = $Cfg.Local[$k] }
        if ($Cfg.Regional.ContainsKey('name') -and $Cfg.Regional['name']) {
            $map['regional_name'] = $Cfg.Regional['name']
        }
    }
    if ($Cfg.Services) {
        foreach ($k in $Cfg.Services.Keys) { $map[$k] = $Cfg.Services[$k] }
    }
    return $map
}

# ============================================================================
# Template engine
# ============================================================================
function Resolve-Conditionals {
    param([string]$Content, [hashtable]$Params, [bool]$IsRegional)
    $rx = [regex]::new(
        '\{\{#if\s+(\w+)\}\}(.*?)(?:\{\{else\}\}(.*?))?\{\{/if\}\}',
        [System.Text.RegularExpressions.RegexOptions]::Singleline
    )
    # Iterate to handle nested conditionals (none expected in shipped modules,
    # but supported for safety). Capped to avoid runaway loops.
    $prev = ''; $iter = 0
    while ($prev -ne $Content -and $iter -lt 10) {
        $prev = $Content
        $ms = $rx.Matches($Content)
        if ($ms.Count -eq 0) { break }
        $sb = [System.Text.StringBuilder]::new($Content)
        # Replace in reverse index order so earlier offsets stay valid.
        for ($i = $ms.Count - 1; $i -ge 0; $i--) {
            $m    = $ms[$i]
            $cond = $m.Groups[1].Value
            $then = $m.Groups[2].Value
            $els  = if ($m.Groups[3].Success) { $m.Groups[3].Value } else { '' }
            $met = $false
            if ($cond -eq 'regional') {
                $met = $IsRegional
            } elseif ($Params.ContainsKey($cond)) {
                $pv = "$($Params[$cond])"
                if ($pv -eq '' -or $pv -eq 'false') { $met = $false } else { $met = $true }
            }
            $rep = if ($met) { $then } else { $els }
            [void]$sb.Remove($m.Index, $m.Length)
            [void]$sb.Insert($m.Index, $rep)
        }
        $Content = $sb.ToString()
        $iter++
    }
    return $Content
}

function Replace-Tokens {
    param([string]$Content, [hashtable]$Params)
    $rx = [regex]::new('\{\{(\w+)\}\}')
    $ms = $rx.Matches($Content)
    if ($ms.Count -eq 0) { return $Content }
    $sb = [System.Text.StringBuilder]::new($Content)
    for ($i = $ms.Count - 1; $i -ge 0; $i--) {
        $m   = $ms[$i]
        $key = $m.Groups[1].Value
        if ($Params.ContainsKey($key)) {
            $val = $Params[$key]
            if ($null -ne $val -and "$val" -ne '') {
                [void]$sb.Remove($m.Index, $m.Length)
                [void]$sb.Insert($m.Index, "$val")
            }
        }
    }
    return $sb.ToString()
}

function Invoke-Template {
    param([string]$Content, [hashtable]$Params, [bool]$IsRegional)
    # Conditionals first (so tokens inside the kept branch are then substituted),
    # then simple substitution. Unresolved tokens are left in place.
    $c = Resolve-Conditionals -Content $Content -Params $Params -IsRegional $IsRegional
    $c = Replace-Tokens -Content $c -Params $Params
    return $c
}

# ============================================================================
# Module discovery and content helpers
# ============================================================================
function Get-OrderedModules {
    param([string]$Dir, [string[]]$Preferred)
    $files = @{}
    if (Test-Path -LiteralPath $Dir) {
        Get-ChildItem -LiteralPath $Dir -Filter *.md | ForEach-Object {
            $base = [System.IO.Path]::GetFileNameWithoutExtension($_.Name)
            $files[$base] = $_.FullName
        }
    }
    $list = New-Object System.Collections.Generic.List[object]
    # Preferred order first (skip any that are absent on disk).
    foreach ($name in $Preferred) {
        if ($files.ContainsKey($name)) {
            $list.Add([pscustomobject]@{ Name = $name; Path = $files[$name] })
            $files.Remove($name)
        }
    }
    # Any remaining files are appended alphabetically so nothing is silently dropped.
    foreach ($name in ($files.Keys | Sort-Object)) {
        $list.Add([pscustomobject]@{ Name = $name; Path = $files[$name] })
    }
    return ,$list
}

function Demote-Headings {
    # Promote module H1s down one level so a composed charter has a single H1.
    param([string]$Content)
    $lines = $Content -split "`r?`n"
    $out = New-Object System.Collections.Generic.List[string]
    foreach ($l in $lines) {
        if ($l -match '^(#{1,5})(\s)') {
            $l = '#' + $l
        }
        $out.Add($l)
    }
    return ($out -join "`n")
}

function Read-ModuleBody {
    param([string]$Path)
    return [System.IO.File]::ReadAllText($Path)
}

function Write-LfFile {
    param([string]$Path, [string]$Content)
    # Normalize all line endings to LF, then write BOM-less UTF-8.
    $lf = $Content -replace "`r`n", "`n" -replace "`r", "`n"
    $parent = Split-Path -Parent $Path
    if ($parent -and -not (Test-Path -LiteralPath $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }
    $utf8NoBom = [System.Text.UTF8Encoding]::new($false)
    [System.IO.File]::WriteAllText($Path, $lf, $utf8NoBom)
}

# ----------------------------------------------------------------------------
# Preferred module ordering (deterministic output)
# ----------------------------------------------------------------------------
$governanceOrder       = @('council-procedures', 'budget-framework', 'personnel-framework', 'amendment-process', 'transparency-rules')
$governanceLocalOrder  = @('council-procedures', 'budget-framework', 'personnel-framework', 'amendment-process', 'transparency-rules', 'relationship-to-higher-level')
$servicesOrder         = @('education-delivery', 'healthcare-delivery', 'water-supply', 'waste-collection', 'fire-response', 'transport-coordination')

# ============================================================================
# MAIN
# ============================================================================
Write-Log "Repository root: $repoRoot"
Write-Log "Configuration:   $Config ($configPath)"

# 1. Load config ------------------------------------------------------------
$cfg = Read-Config -Path $configPath
if ($null -eq $cfg) {
    Write-Err "Configuration file not found: $configPath"
    Write-Err "Expected a file named en\configs\$Config.yml."
    exit 1
}
if (-not (Test-Path -LiteralPath $modulesDir)) {
    Write-Err "Modules directory not found: $modulesDir"
    exit 1
}

# has_regional: explicit false -> compact; missing or any other value -> regional.
if ($cfg.Top.ContainsKey('has_regional') -and $cfg.Top['has_regional'] -eq 'false') {
    $isRegional = $false
} else {
    $isRegional = $true
}
Write-Log "has_regional resolved to: $isRegional"

$configName    = if ($cfg.Top.ContainsKey('config_name')) { $cfg.Top['config_name'] } else { $Config }
$cfgDescription = if ($cfg.Top.ContainsKey('description')) { $cfg.Top['description'] } else { '' }

# 2. Active governance set --------------------------------------------------
if ($isRegional) {
    $activeGovDir  = Join-Path $modulesDir "governance"
    $activeGovPref = $governanceOrder
} else {
    $activeGovDir  = Join-Path $modulesDir "governance-local"
    $activeGovPref = $governanceLocalOrder
}
Write-Log "Active governance dir: $activeGovDir"

$floorRegionalPath    = Join-Path $modulesDir "floor\regional-floor-acceptance.md"
$floorLocalPath       = Join-Path $modulesDir "floor\local-floor-acceptance.md"
$delegationTablePath  = Join-Path $modulesDir "delegation-table.md"
$relationshipPath     = Join-Path $modulesDir "governance-local\relationship-to-higher-level.md"

$govModules     = Get-OrderedModules -Dir $activeGovDir -Preferred $activeGovPref
$serviceModules = Get-OrderedModules -Dir (Join-Path $modulesDir "services") -Preferred $servicesOrder

Write-Log "Governance modules: $($govModules.Name -join ', ')"
Write-Log "Service modules:    $($serviceModules.Name -join ', ')"

# Reporting accumulators
$reportFloor       = @()              # floor modules actually used
$reportGovNames    = @($govModules.Name)
$reportServiceNames = @($serviceModules.Name)
$reportRelationship = $false
$reportDelegation   = $false
$filesGenerated    = @()              # full paths
$unresolved        = @{}              # path -> unique placeholder names

function Add-Unresolved {
    param([string]$File, [string]$Content)
    $rx = [regex]::new('\{\{(\w+)\}\}')
    $found = @()
    foreach ($m in $rx.Matches($Content)) { $found += $m.Groups[1].Value }
    if ($found.Count -gt 0) {
        $script:unresolved[$File] = ($found | Sort-Object -Unique)
    }
}

function New-CharterHeader {
    param([string]$Title, [string]$ConfigNameUsed)
    $sb = [System.Text.StringBuilder]::new()
    [void]$sb.AppendLine("# $Title")
    [void]$sb.AppendLine('')
    [void]$sb.AppendLine('> Part of the [Libertarian Legal Framework](../../README.md) | [English index](../README.md)')
    [void]$sb.AppendLine('')
    [void]$sb.AppendLine('<!--')
    [void]$sb.AppendLine('  Charter generated by tools/generate-framework.ps1')
    [void]$sb.AppendLine("  Configuration: $ConfigNameUsed")
    [void]$sb.AppendLine("  Generated: $(Get-BuildTimestamp)")
    [void]$sb.AppendLine('  Note: Regenerate from modules and config. Do not edit by hand.')
    [void]$sb.AppendLine('-->')
    [void]$sb.AppendLine('')
    return $sb.ToString()
}

# 3. Regional Charter (standard configuration only) -------------------------
if ($isRegional) {
    Write-Log "Building regional charter..."
    $params = Build-ParamMap -Cfg $cfg -Scope 'regional'

    $blocks = @()

    if (Test-Path -LiteralPath $floorRegionalPath) {
        $reportFloor += 'regional-floor-acceptance'
        $body = Invoke-Template -Content (Read-ModuleBody $floorRegionalPath) -Params $params -IsRegional $isRegional
        $blocks += (Demote-Headings $body)
    } else {
        Write-Err "Missing floor module: $floorRegionalPath"
    }

    foreach ($g in $govModules) {
        $body = Invoke-Template -Content (Read-ModuleBody $g.Path) -Params $params -IsRegional $isRegional
        $blocks += (Demote-Headings $body)
    }

    foreach ($s in $serviceModules) {
        $body = Invoke-Template -Content (Read-ModuleBody $s.Path) -Params $params -IsRegional $isRegional
        $blocks += (Demote-Headings $body)
    }

    if (Test-Path -LiteralPath $delegationTablePath) {
        $reportDelegation = $true
        $body = Invoke-Template -Content (Read-ModuleBody $delegationTablePath) -Params $params -IsRegional $isRegional
        $blocks += (Demote-Headings $body)
    } else {
        Write-Err "Missing module: $delegationTablePath"
    }

    $header = New-CharterHeader -Title 'Regional Charter' -ConfigNameUsed $configName
    $assembled = $header + ([string]::Join("`n`n---`n`n", $blocks)) + "`n"

    $outPath = Join-Path $regionalOutDir 'model-charter.md'
    Write-LfFile -Path $outPath -Content $assembled
    $filesGenerated += $outPath
    Add-Unresolved -File $outPath -Content $assembled
    Write-Log "Wrote $outPath"
} else {
    Write-Log "Skipping regional charter (compact configuration has no regional level)."
}

# 4. Local Charter (both configurations) ------------------------------------
Write-Log "Building local charter..."
$params = Build-ParamMap -Cfg $cfg -Scope 'local'

$blocks = @()

if (Test-Path -LiteralPath $floorLocalPath) {
    $reportFloor += 'local-floor-acceptance'
    $body = Invoke-Template -Content (Read-ModuleBody $floorLocalPath) -Params $params -IsRegional $isRegional
    $blocks += (Demote-Headings $body)
} else {
    Write-Err "Missing floor module: $floorLocalPath"
}

foreach ($g in $govModules) {
    $body = Invoke-Template -Content (Read-ModuleBody $g.Path) -Params $params -IsRegional $isRegional
    $blocks += (Demote-Headings $body)
}

# relationship-to-higher-level is part of the local charter content order.
# When the active governance set is governance-local (compact), it is already
# included above; otherwise append it from governance-local so the standard
# local charter also receives it.
$hasRelationshipInGov = $false
foreach ($g in $govModules) { if ($g.Name -eq 'relationship-to-higher-level') { $hasRelationshipInGov = $true; break } }
if (-not $hasRelationshipInGov -and (Test-Path -LiteralPath $relationshipPath)) {
    $reportRelationship = $true
    $body = Invoke-Template -Content (Read-ModuleBody $relationshipPath) -Params $params -IsRegional $isRegional
    $blocks += (Demote-Headings $body)
} elseif ($hasRelationshipInGov) {
    $reportRelationship = $true
}

foreach ($s in $serviceModules) {
    $body = Invoke-Template -Content (Read-ModuleBody $s.Path) -Params $params -IsRegional $isRegional
    $blocks += (Demote-Headings $body)
}

if (Test-Path -LiteralPath $delegationTablePath) {
    $reportDelegation = $true
    $body = Invoke-Template -Content (Read-ModuleBody $delegationTablePath) -Params $params -IsRegional $isRegional
    $blocks += (Demote-Headings $body)
} else {
    Write-Err "Missing module: $delegationTablePath"
}

$localHeader = New-CharterHeader -Title 'Local Charter' -ConfigNameUsed $configName
$localAssembled = $localHeader + ([string]::Join("`n`n---`n`n", $blocks)) + "`n"

$localOutPath = Join-Path $localOutDir 'model-charter.md'
Write-LfFile -Path $localOutPath -Content $localAssembled
$filesGenerated += $localOutPath
Add-Unresolved -File $localOutPath -Content $localAssembled
Write-Log "Wrote $localOutPath"

# 5. Generation report -------------------------------------------------------
$report = [System.Text.StringBuilder]::new()
[void]$report.AppendLine('# Framework Generation Report')
[void]$report.AppendLine('')
[void]$report.AppendLine("- **Generated**: $(Get-BuildTimestamp)")
[void]$report.AppendLine("- **Configuration**: $configName (`$Config = $Config`)")
[void]$report.AppendLine("- **Description**: $cfgDescription")
[void]$report.AppendLine("- **has_regional**: $isRegional")
[void]$report.AppendLine("- **Generator**: tools/generate-framework.ps1")
[void]$report.AppendLine('')

[void]$report.AppendLine('## Modules Included')
[void]$report.AppendLine('')
[void]$report.AppendLine('### Floor')
[void]$report.AppendLine('')
if ($reportFloor.Count -gt 0) {
    foreach ($f in ($reportFloor | Sort-Object -Unique)) { [void]$report.AppendLine("- $f") }
} else {
    [void]$report.AppendLine('- (none)')
}
[void]$report.AppendLine('')

[void]$report.AppendLine("### Governance (active: $(Split-Path -Leaf $activeGovDir))")
[void]$report.AppendLine('')
if ($reportGovNames.Count -gt 0) {
    foreach ($n in $reportGovNames) { [void]$report.AppendLine("- $n") }
} else {
    [void]$report.AppendLine('- (none)')
}
[void]$report.AppendLine('')

[void]$report.AppendLine('### Services')
[void]$report.AppendLine('')
if ($reportServiceNames.Count -gt 0) {
    foreach ($n in $reportServiceNames) { [void]$report.AppendLine("- $n") }
} else {
    [void]$report.AppendLine('- (none)')
}
[void]$report.AppendLine('')

[void]$report.AppendLine('### Other')
[void]$report.AppendLine('')
[void]$report.AppendLine("- delegation-table: $(if ($reportDelegation) { 'included' } else { 'missing' })")
[void]$report.AppendLine("- relationship-to-higher-level: $(if ($reportRelationship) { 'included' } else { 'not included' })")
[void]$report.AppendLine('')

[void]$report.AppendLine('## Files Generated')
[void]$report.AppendLine('')
foreach ($f in $filesGenerated) {
    $rel = $f.Substring($repoRoot.Length).TrimStart('\', '/')
    [void]$report.AppendLine("- $rel")
}
[void]$report.AppendLine('')

[void]$report.AppendLine('## Parameters Available')
[void]$report.AppendLine('')

if ($isRegional) {
    $regParams = Build-ParamMap -Cfg $cfg -Scope 'regional'
    [void]$report.AppendLine('### Regional scope')
    [void]$report.AppendLine('')
    [void]$report.AppendLine('| Parameter | Value |')
    [void]$report.AppendLine('|---|---|')
    foreach ($k in ($regParams.Keys | Sort-Object)) {
        $v = "$($regParams[$k])" -replace '\|', '\|'
        [void]$report.AppendLine("| $k | $v |")
    }
    [void]$report.AppendLine('')
}

$locParams = Build-ParamMap -Cfg $cfg -Scope 'local'
[void]$report.AppendLine('### Local scope')
[void]$report.AppendLine('')
[void]$report.AppendLine('| Parameter | Value |')
[void]$report.AppendLine('|---|---|')
foreach ($k in ($locParams.Keys | Sort-Object)) {
    $v = "$($locParams[$k])" -replace '\|', '\|'
    [void]$report.AppendLine("| $k | $v |")
}
[void]$report.AppendLine('')

[void]$report.AppendLine('## Unresolved Placeholders')
[void]$report.AppendLine('')
[void]$report.AppendLine('Tokens left in the output (no value in the active scope). These are expected to be caught by the gate script.')
[void]$report.AppendLine('')
if ($unresolved.Count -eq 0) {
    [void]$report.AppendLine('- None')
} else {
    foreach ($f in ($unresolved.Keys | Sort-Object)) {
        $rel = $f.Substring($repoRoot.Length).TrimStart('\', '/')
        [void]$report.AppendLine("- **$rel**:")
        foreach ($tok in $unresolved[$f]) {
            [void]$report.AppendLine("  - ``{{$tok}}``")
        }
    }
}
[void]$report.AppendLine('')

$reportPath = Join-Path $outDirAbs 'generation-report.md'
Write-LfFile -Path $reportPath -Content $report.ToString()
Write-Log "Wrote $reportPath"

# ----------------------------------------------------------------------------
# Console summary (always shown)
# ----------------------------------------------------------------------------
Write-Host ""
Write-Host "Framework generation complete."
Write-Host "  Configuration: $configName"
Write-Host "  has_regional:  $isRegional"
foreach ($f in $filesGenerated) {
    $rel = $f.Substring($repoRoot.Length).TrimStart('\', '/')
    Write-Host "  Generated:     $rel"
}
Write-Host "  Report:        $($reportPath.Substring($repoRoot.Length).TrimStart('\', '/'))"

exit 0
