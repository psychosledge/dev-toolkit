---
name: contract
description: Resolves whether a repo has adopted the Contract, a durable, versioned record of what the software must do, functional and non-functional, each obligation backed by an executable test. Defines its location, schema, coverage metric, and the Contract-first bug fix order. Read by architect, planner, coder, and verifier whenever a slice might introduce or touch a durable system invariant.
---

# Contract

The Contract is a per-repo record of the system's required behavior, functional and non-functional, kept separate from any one story's acceptance criteria because it's meant to outlive the story that introduced it. A caller with a 150ms timeout against a component that happens to average 100ms is exactly the kind of obligation this exists to catch: nothing about the code states it, so a later "improvement" can break it with no test anywhere to catch the regression.

## Declaration

Check the repo's own `CLAUDE.md` for a `## Contract` section:

```
## Contract
- Enabled: yes | no
- Location: <path>   (default: docs/contract.md)
```

Absent entirely, or `Enabled: no`: the Contract doesn't apply to this repo. Skip every Contract step silently, the same way an unconfigured `tracking-config` means skip tracking steps silently.

`Enabled: yes`: each role follows its section of `ledger.md` in this skill's directory (Planner, Architect, Coder, Verifier). Its Format section defines the Contract file.

This is opt-in by design, including on a repo several people work in. Nothing here assumes the rest of a team is maintaining it. A partially-adopted Contract is still useful, and the coverage metric below exists specifically to report that honestly instead of implying completeness that isn't there.
