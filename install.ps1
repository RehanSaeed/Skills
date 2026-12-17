<#
.SYNOPSIS
Installs a skill from this checkout for GitHub Copilot.
.EXAMPLE
& C:\src\Skills\install.ps1
.EXAMPLE
.\install.ps1 -Scope user
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [ValidatePattern('^[a-z0-9]+(-[a-z0-9]+)*$')]
    [string] $Skill = 'catch-up',

    [ValidateSet('project', 'user')]
    [string] $Scope = 'project'
)

$ErrorActionPreference = 'Stop'

if (-not (Test-Path -LiteralPath (Join-Path $PSScriptRoot "skills\$Skill\SKILL.md") -PathType Leaf)) {
    throw "Skill '$Skill' was not found in this checkout."
}

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    throw 'Install GitHub CLI 2.90.0 or later, then run this script again.'
}

$target = if ($Scope -eq 'user') { 'personal Copilot skills' } else { "repository at $((Get-Location).Path)" }
if ($PSCmdlet.ShouldProcess($target, "Install '$Skill' from $PSScriptRoot")) {
    & gh skill install $PSScriptRoot $Skill --from-local --agent github-copilot --scope $Scope
    if ($LASTEXITCODE -ne 0) {
        throw "Skill installation failed (gh exit code $LASTEXITCODE). GitHub CLI 2.90.0 or later is required."
    }
}
