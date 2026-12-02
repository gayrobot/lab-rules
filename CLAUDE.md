# lab-rules

The rules shared by the Savory Air lab projects. Read `README.md` for how repos use it.

@RULES.md
@modules/autonomy.md

## Working in this repo

- **Every PR here waits for Skylar.** Open PRs; never merge them. `.claude/settings.json` puts every merge command, and every `gh api` call, on the `ask` list, so Skylar confirms each one.
- **Policy, never configuration.** Before adding any line, check it against "This repo states policy, never configuration" in `RULES.md`. If a rule needs a specific to make sense, the specific goes in the repo it's about and this repo states the general rule.
- **Every rule change adds a line to `DECISIONS.md`** in the same PR, with the date and who decided.
- **Plain words.** These files are read by people and by agents. Short sentences, no jargon a reader would have to look up, and nothing that only makes sense with the conversation that produced it.
- **Keep diagrams current.** A change to how the pieces fit updates `diagrams/overview.md`.

## Checks

`scripts/check-no-config.sh` runs in CI with gitleaks. It rejects the configuration patterns it can recognise: `op://` paths, Okta-style object ids, Cloudflare Access team domains, long hex strings, email addresses outside `example.test`, and phone numbers. Run it before opening a PR:

```bash
bash scripts/check-no-config.sh
```
