# 🧩 Skills

Reusable agent skills for GitHub Copilot.

## 🚀 Install

Requires [GitHub CLI](https://cli.github.com/) 2.90.0 or later.
Review the skill, then choose an installation scope:

```shell
gh skill preview RehanSaeed/Skills catch-up

# Install across your local projects
gh skill install RehanSaeed/Skills catch-up --agent github-copilot --scope user

# Or install only in the current repository
gh skill install RehanSaeed/Skills catch-up --agent github-copilot --scope project
```

Start a new Copilot session after installing.

## 📚 Available skills

| Skill | Description |
| --- | --- |
| [catch-up](skills/catch-up/SKILL.md) | Say "catch me up" to check whether an old task still matters, get a DROP or CONTINUE recommendation, and see the next step. Read-only by default. |

[MIT license](LICENSE.md).
