# Rules for repos where an AI agent acts

## Deterministic first

Plain code does what plain code can do safely. The agent handles judgment and exceptions on top: an ambiguous match, a person to chase, a case the rules don't settle.

## Tiers, by how reversible an action is

| Tier | What | Who decides |
|---|---|---|
| 0 | Read | The agent, within its scope |
| 1 | Reversible, on one object | As the system's settings allow: automatically, with approval, or by asking |
| 2 | Reversible, with effects beyond the object | With approval, or by asking |
| 3 | Destructive or irreversible | A person. The agent may only propose |

A tier is decided by reversibility, not by the kind of object.

## Fixed rules, outside the tiers

- The agent never changes its own access, policy, prompt, tools or audit trail.
- The agent never grants privileged access.
- Each agent has its own named identity in each system it acts in. Never a person's login, and never a shared admin account.
- Authority is checked in code, at the moment of the action, from a source the agent can't edit. Never from the prompt or from what the agent says.

## Real systems

- Adding a real system the lab writes to, or widening what it may write, needs Skylar's explicit decision first.
- The decision is recorded as a policy line in this repo's `DECISIONS.md`. The specifics (which system, which object, which operation) are recorded in the repo that does the writing.
- The narrowing is enforced in code and covered by tests that try to get past it.

## Evidence

- Every model call and tool call is logged.
- Runs that act produce a record a reader can check: who acted, for whom, before and after, and the rule that decided it, in plain words.
- Evals include planted instructions with canary strings, and a hostile case for each rule that matters.
