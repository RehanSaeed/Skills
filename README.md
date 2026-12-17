# 🧩 Skills

Reusable agent skills for GitHub Copilot CLI and the GitHub Copilot app.

## 🚀 Install

For either Copilot CLI or the Copilot app, run these commands in a terminal.
Requires [GitHub CLI](https://cli.github.com/) (`gh`) 2.90.0 or later to install
the skill; `gh` is the installer, not the Copilot client.

```shell
gh skill preview RehanSaeed/Skills catch-up

# Personal install for Copilot CLI and the Copilot app on this machine
gh skill install RehanSaeed/Skills catch-up --agent github-copilot --scope user

# Or install only in the current repository
gh skill install RehanSaeed/Skills catch-up --agent github-copilot --scope project
```

Start a new session in Copilot CLI or the Copilot app after installing.

## 📚 Available skills

| Skill | Description |
| --- | --- |
| [catch-up](skills/catch-up/SKILL.md) | Say "catch me up" to check whether an old task still matters, get a DROP or CONTINUE recommendation, and see the next step. Read-only by default. |

[MIT license](LICENSE.md).
