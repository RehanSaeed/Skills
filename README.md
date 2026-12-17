# Skills

Reusable agent skills for GitHub Copilot. A dedicated public repository makes
these workflows versioned, reviewable, and reusable across projects.

## Catch up

[catch-up](skills/catch-up/SKILL.md) helps you return to an old task: check whether
it still matters, recommend **DROP** or **CONTINUE**, and give a short,
plain-English summary. It defaults to read-only investigation, not closing PRs,
rebasing, posting comments, or cleaning up resources.

### Install and try

Review the skill before installing it. The `skills` directory here is a
distribution layout, not an automatically discovered Copilot installation.
Nothing is installed into your personal skills directory by cloning this repo.

After reviewing a local checkout, use the [PowerShell installer](install.ps1)
with GitHub CLI 2.90.0 or later. Run it from the repository where you want the
skill installed; it installs from the script's checkout, not from `main`:

```powershell
# Repository scope (default): run from your target repository
& C:\src\Skills\install.ps1

# Personal scope: explicitly opt in
& C:\src\Skills\install.ps1 -Scope user

# Preview without installing
& C:\src\Skills\install.ps1 -WhatIf
```

Replace `C:\src\Skills` with your checkout path. The installer uses `gh skill`
for discovery, copying the complete package, and existing-install confirmation;
it never passes `--force`. Use `-Skill catch-up` to select a skill explicitly.
It requires PowerShell and does not change execution policy or install tools.

With GitHub CLI 2.90.0 or later, preview it and choose **one** installation scope:

```shell
gh skill preview RehanSaeed/Skills catch-up

# Personal: available across local projects
gh skill install RehanSaeed/Skills catch-up --agent github-copilot --scope user

# Repository: run inside the target repository
gh skill install RehanSaeed/Skills catch-up --agent github-copilot --scope project
```

To try an unmerged PR, use its full head commit SHA instead of the default version:

```shell
gh skill install RehanSaeed/Skills catch-up --pin FULL_PR_HEAD_SHA --agent github-copilot --scope project
```

The CLI currently uses `.agents/skills` for Copilot project installs. Without
`gh skill`, copy the **whole** `skills/catch-up` directory, including its license,
to `~/.copilot/skills/catch-up` for personal use or
`.github/skills/catch-up` in the target repository for repository use. Do not
overwrite an existing skill without reviewing the differences.

Start a new Copilot session in the relevant project, then ask:

> Catch me up on this task. Check whether it is still needed and recommend the
> next step. Do not change anything.

Personal-skill availability varies by Copilot surface; local installation does
not automatically install it into a cloud agent. See GitHub's
[supported locations](https://docs.github.com/en/copilot/concepts/customizations/agent-skills)
and [installation guide](https://docs.github.com/en/copilot/how-tos/copilot-on-github/customize-copilot/customize-cloud-agent/add-skills).
Session history, live PR checks, and review details depend on the tools and
access available to that session; missing evidence is reported, not guessed.

## Validate

From this repository, with the same GitHub CLI version:

```shell
gh skill publish --dry-run
```

This validates skill packaging without publishing a release or installing it.
It is not a behavioral test of the agent or a guarantee of tool permissions.

Run the installer's dependency-free PowerShell tests (including a real install
into an isolated temporary repository):

```powershell
.\tests\install.Tests.ps1
```

## License and provenance

This repository is [MIT licensed](LICENSE.md).

- `skills/catch-up` adapts Theo Browne's
  [T3 Code catch-up skill](https://github.com/t3dotgg/tstack/blob/b4260d887cf22bd26617cdf86847138577d46414/skills/catch-up/SKILL.md)
  at commit `b4260d887cf22bd26617cdf86847138577d46414`. Its
  [upstream MIT license](https://github.com/t3dotgg/tstack/blob/b4260d887cf22bd26617cdf86847138577d46414/LICENSE)
  is retained in the [bundled license](skills/catch-up/LICENSE.txt). The adaptation
  replaces host-specific lifecycle operations with capability-aware Copilot
  guidance and explicit authorization boundaries.
- `.editorconfig`, `.gitattributes`, and `.gitignore` are byte-for-byte copies from
  [RehanSaeed/EditorConfig](https://github.com/RehanSaeed/EditorConfig/tree/b9762b8bbeb16d9cb463848932a176925827f0fc)
  at commit `b9762b8bbeb16d9cb463848932a176925827f0fc`. Its
  [MIT notices](https://github.com/RehanSaeed/EditorConfig/blob/b9762b8bbeb16d9cb463848932a176925827f0fc/LICENSE.md)
  are retained in this repository's license.
