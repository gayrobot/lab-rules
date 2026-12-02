# The Savory Air lab

Savory Air is an invented online music-gear retailer. Every demo in scope is set inside it.

## People and data

- Every person, account, page and record is synthetic, at `example.test` addresses, including "personal" addresses. Tests enforce it.
- Never use real people's data, or anything from Skylar's employers.
- Use existing Okta users first. A new Okta seat needs Skylar's decision.
- `okta-terraform` owns every real Okta object. Demo repos never create Okta objects themselves.
- The cast (who plays what in which demo) is kept in one list, outside this repo. If a repo and that list disagree, the repo's source wins and the list is fixed.

## Hostnames

- One host for hosted runs a person can start, and the lab's hub.
- One first-level subdomain of `damiano.dev` for each demo's public site.
- Never a second-level subdomain: Cloudflare's free certificates don't cover them.
- Test personas and lab services never sit on the `damiano.dev` root.

## Look and feel

- Everything inside Savory Air uses the Lab shell design system. Its source is a claude.ai Design System artifact; repos use exports of it and never edit it in place.
- Everything that sells Skylar uses `damiano.dev`'s own design. The two don't mix.
- Taste calls are Skylar's. A session researches and compares; it doesn't design a new component on its own.

## Separation

Repos, deploys, keys and budgets stay separate for each demo, so none can spend another's money or take another down. Shared code comes only from a pinned shared repo, never copied by hand.

## Spend

The whole lab stays under $100 a month. Each hosted demo has its own daily cap and a switch that turns model calls off.
