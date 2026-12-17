# Skills

Reusable agent skills for GitHub Copilot.

## Install

Requires PowerShell and [GitHub CLI](https://cli.github.com/) 2.90.0 or later.
Clone this repo, review the skill, and use the PowerShell installer:

```powershell
git clone https://github.com/RehanSaeed/Skills.git
.\Skills\install.ps1 -Scope user
```

For repository scope, run the script from your target repository without
`-Scope user`. Add `-WhatIf` to preview without installing.

Start a new Copilot session after installing.

## Available skills

| Skill | Description |
| --- | --- |
| [catch-up](skills/catch-up/SKILL.md) | Say "catch me up" to check whether an old task still matters, get a DROP or CONTINUE recommendation, and see the next step. Read-only by default. |

[MIT license](LICENSE.md).
