# How the lab fits together

What talks to what, at the level of policy. Endpoints and ids live in each repo.

```mermaid
flowchart LR
  subgraph shared["Shared, pinned by each repo"]
    rules["lab-rules<br/>(this repo)"]
    gov["demo-agent-governance<br/>tokens, receipts, audit"]
    shell["Lab shell<br/>design system"]
  end

  subgraph real["Real"]
    okta["Okta org<br/>(owned by okta-terraform)"]
  end

  subgraph demos["Demos, each with its own repo, deploy, key and budget"]
    hd["Helpdesk agent"]
    lc["Identity lifecycle agent"]
    wiki["Savory Air wiki"]
    ep["Endpoint drift agent"]
  end

  rules -.->|imported into CLAUDE.md| demos
  gov -.->|code| hd
  gov -.->|code| lc
  shell -.->|look| demos

  okta -->|sign-in| hd
  okta -->|sign-in, SCIM provisioning| wiki
  okta -->|lifecycle events| lc
  hd -->|reads, for the signed-in person| wiki
  lc -->|verifies leavers, read-only| wiki
```

- Solid arrows are runtime calls. Dotted arrows are code, rules or design pulled in at build time.
- Everything inside Savory Air (people, pages, mock systems) is synthetic. Okta is a real org holding synthetic users.
- The lifecycle agent's read of the wiki is planned, not built yet.
