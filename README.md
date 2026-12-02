# lab-rules

The rules shared by the Savory Air lab projects: the demos, their shared code and their Okta configuration. Each of those repos pins this one as a git submodule and imports the parts that apply in its `CLAUDE.md`.

These rules are policy, not configuration. They say what must be true. How each repo meets them (its endpoints, ids and deployment details) lives in that repo.

| File | What it holds | Who imports it |
|---|---|---|
| [`RULES.md`](RULES.md) | The core | Every repo in scope |
| [`modules/agents.md`](modules/agents.md) | Rules for repos where an AI agent acts | Repos with an agent |
| [`modules/labs.md`](modules/labs.md) | The Savory Air demo world | Repos that are part of it |
| [`modules/autonomy.md`](modules/autonomy.md) | What Claude may merge and deploy without asking, and how Skylar stays informed | Every repo, at a stated level |
| [`DECISIONS.md`](DECISIONS.md) | Dated policy decisions: what, by whom, why | Read when a rule is questioned |
| [`diagrams/`](diagrams/) | How the pieces fit | Read for orientation |

## In scope

`helpdesk-agent`, `identity-lifecycle-agent`, `savory-wiki`, `endpoint-drift-agent`, `demo-agent-governance`, `okta-terraform`, and `lab-shell` once it exists. Nothing else: not `damiano.dev`, not netstack, not any other repo.

## How a repo uses it

```bash
git submodule add https://github.com/gayrobot/lab-rules vendor/rules
```

Then, in that repo's `CLAUDE.md`:

```markdown
@vendor/rules/RULES.md
@vendor/rules/modules/agents.md
@vendor/rules/modules/labs.md
@vendor/rules/modules/autonomy.md

## Exceptions in this repo
- (each one, with the date and the decision behind it)

Autonomy level: Standard
```

A change here reaches a repo only through a PR in that repo that bumps the pin. Skylar reviews every bump.

## Changing a rule

1. Open a PR here. In plain words, say what changes and why.
2. Skylar reviews and merges it. Claude opens PRs here but never merges them.
3. Add a line to `DECISIONS.md` in the same PR.
4. Bump the pin in each repo that should follow it.
