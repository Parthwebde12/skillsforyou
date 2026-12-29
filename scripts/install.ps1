<#
.SYNOPSIS
    Install skillsforyou skills into one or more coding agent skill directories.

.EXAMPLE
    .\scripts\install.ps1
    .\scripts\install.ps1 -Agent claude
    .\scripts\install.ps1 -Agent all -Symlink
    .\scripts\install.ps1 -TargetDir "$HOME\my-skills" -Skills repo-recon,diff-minimalist
    .\scripts\install.ps1 -List
#>
param(
    [ValidateSet("agents", "claude", "codex", "cursor", "gemini", "all")]
    [string]$Agent = "agents",
    [string]$TargetDir = "",
    [string[]]$Skills = @(),
    [switch]$Symlink,
    [switch]$DryRun,
    [switch]$List
)

$ErrorActionPreference = "Stop"
$SkillsSrc = Join-Path (Split-Path -Parent $PSScriptRoot) "skills"

function Get-AvailableSkills {
    Get-ChildItem -Path $SkillsSrc -Directory |
        Where-Object { -not $_.Name.StartsWith("_") -and (Test-Path (Join-Path $_.FullName "SKILL.md")) } |
        Select-Object -ExpandProperty Name
}

function Resolve-AgentDirs {
    param([string]$Preset)
    switch ($Preset) {
        "agents" { return @(Join-Path $HOME ".agents\skills") }
        "claude" { return @(Join-Path $HOME ".claude\skills") }
        "codex"  { return @(Join-Path $HOME ".codex\skills") }
        "cursor" { return @(Join-Path $HOME ".cursor\skills") }
        "gemini" { return @(Join-Path $HOME ".gemini\skills") }
        "all"    {
            return @(
                (Join-Path $HOME ".agents\skills"),
                (Join-Path $HOME ".claude\skills"),
                (Join-Path $HOME ".codex\skills"),
                (Join-Path $HOME ".cursor\skills"),
                (Join-Path $HOME ".gemini\skills")
            )
        }
    }
}

if ($List) {
    Get-AvailableSkills
    return
}

if ($Skills.Count -eq 0) {
    $Skills = @(Get-AvailableSkills)
}

$Targets = if ($TargetDir) { @($TargetDir) } else { Resolve-AgentDirs -Preset $Agent }

function Install-Skill {
    param([string]$Target, [string]$Name)
    $src = Join-Path $SkillsSrc $Name
    $dest = Join-Path $Target $Name

    if (-not (Test-Path (Join-Path $src "SKILL.md"))) {
        Write-Warning "Skipping '$Name': not found in $SkillsSrc"
        return $false
    }

    if ($DryRun) {
        $action = if ($Symlink) { "symlink" } else { "copy" }
        Write-Host "[dry-run] $action $Name -> $dest"
        return $true
    }

    New-Item -ItemType Directory -Force -Path $Target | Out-Null
    if (Test-Path $dest) {
        Remove-Item -Recurse -Force $dest
    }

    if ($Symlink) {
        New-Item -ItemType SymbolicLink -Path $dest -Target $src | Out-Null
        Write-Host "Linked $Name -> $dest"
    } else {
        Copy-Item -Recurse -Path $src -Destination $dest
        Write-Host "Installed $Name -> $dest"
    }
    return $true
}

$ok = $true
foreach ($target in $Targets) {
    foreach ($skill in $Skills) {
        if (-not (Install-Skill -Target $target -Name $skill)) {
            $ok = $false
        }
    }
}

if (-not $DryRun -and $ok) {
    Write-Host "Done ($($Skills.Count) skill(s) into $($Targets.Count) directory(s))."
}
