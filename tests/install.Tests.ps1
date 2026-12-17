$ErrorActionPreference = 'Stop'
$installer = Join-Path (Split-Path $PSScriptRoot) 'install.ps1'
$checkout = Split-Path $installer

function Assert($Condition, [string] $Message) {
    if (-not $Condition) {
        throw $Message
    }
}

$calls = [Collections.Generic.List[object]]::new()
function gh {
    $calls.Add(@($args))
    $global:LASTEXITCODE = 0
}

try {
    & $installer -WhatIf
    Assert ($calls.Count -eq 0) 'WhatIf invoked the installer.'

    & $installer
    Assert ($calls.Count -eq 1) 'Default installation did not invoke gh once.'
    $expected = @('skill', 'install', $checkout, 'catch-up', '--from-local', '--agent', 'github-copilot', '--scope', 'project')
    Assert (($calls[0] -join '|') -ceq ($expected -join '|')) 'Default arguments or source checkout were incorrect.'

    & $installer -Scope user
    Assert ($calls[1][-1] -eq 'user') 'Personal scope was not forwarded.'

    $rejected = $false
    try { & $installer -Skill 'missing-skill' } catch {
        $rejected = $_.Exception.Message -like "*was not found in this checkout*"
    }
    Assert $rejected 'Missing skill did not produce an explicit error.'

    $rejected = $false
    try { & $installer -Skill '..\catch-up' } catch {
        $rejected = $_.FullyQualifiedErrorId -like '*ParameterArgumentValidationError*'
    }
    Assert $rejected 'Path traversal was not rejected.'

    function gh { $global:LASTEXITCODE = 17 }
    $rejected = $false
    try { & $installer } catch {
        $rejected = $_.Exception.Message -like '*gh exit code 17*'
    }
    Assert $rejected 'Native installer failure was not surfaced.'
}
finally {
    Remove-Item Function:\gh
}

$temporary = Join-Path ([IO.Path]::GetTempPath()) "skills-install-test-$([guid]::NewGuid())"
New-Item -ItemType Directory -Path $temporary | Out-Null
try {
    Push-Location $temporary
    try {
        git init --quiet
        if ($LASTEXITCODE -ne 0) { throw 'Unable to initialize isolated test repository.' }
        & $installer
        $installed = Join-Path $temporary '.agents\skills\catch-up'
        Assert (Test-Path -LiteralPath (Join-Path $installed 'SKILL.md')) 'Project installation did not create SKILL.md.'
        Assert (Test-Path -LiteralPath (Join-Path $installed 'LICENSE.txt')) 'Project installation omitted the license.'
        $sourceBody = (Get-Content (Join-Path $checkout 'skills\catch-up\SKILL.md') -Raw) -replace '(?s)\A---\r?\n.*?\r?\n---\r?\n', ''
        $installedBody = (Get-Content (Join-Path $installed 'SKILL.md') -Raw) -replace '(?s)\A---\r?\n.*?\r?\n---\r?\n', ''
        Assert ($sourceBody.Trim() -ceq $installedBody.Trim()) 'Installation changed the skill instructions.'
    }
    finally {
        Pop-Location
    }
}
finally {
    [IO.Directory]::Delete($temporary, $true)
}

Write-Output 'PASS installer arguments, WhatIf, explicit personal scope, invalid input, failure propagation, and isolated project installation.'
