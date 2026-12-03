# Decisions

Policy decisions only, newest first. The specifics of a decision (which system, which object, which endpoint) are recorded in the repo it's about.

## 2026-12-03 (Skylar)

- **Wording fix in `modules/autonomy.md`, "Enforcement".** It said merges are on the `ask` list "(this repo does)", which read wrongly from inside the repos that import it. Only this repo asks before merges; Standard repos follow the policy without the prompt. No rule changes.

## 2026-12-02 (Skylar)

- **This repo exists.** One public repo holds the rules shared by the lab projects. It's a small core every repo imports, plus modules each opts into. Each repo keeps its own exceptions.
- **Scope.** The lab projects only. Not `damiano.dev`, not netstack, not any other repo.
- **Public, with safeguards.** Branch protection, `CODEOWNERS`, secret scanning with push protection, CI that runs no code from strangers, and no issues or discussions to begin with. A private repo was rejected: public repos can't cleanly pin a private submodule, and private repos on the free plan get no branch protection or secret scanning.
- **Policy, never configuration.** These files say what must be true, never how a deployment meets it.
- **Autonomy.** Claude may merge its own PRs and deploy from merged `main` when CI is green, the security review passed and no control file changed. Claude never merges a PR it didn't open. Every PR to this repo waits for Skylar: merging it asks first. The policy can change by PR here.
- **Diagrams.** Every project explains itself with diagrams, kept current in the same PR as the change.

## Carried over from earlier decisions

- **2026-11-28:** An AI agent can never destroy an audit trail, and that must be governed. Other rules are malleable, with extra caution for anything destructive to core infrastructure.
- **2026-11-28:** Tier 3 is reserved for destructive decisions; tiers are set by reversibility.
- **2026-11-28:** Repos, deploys, keys and budgets stay separate for each demo.
- **2026-11-27:** The agent gets its own named identity in each system, never a person's login or a shared admin.
- **2026-11-27:** The lab stays under $100 a month.
