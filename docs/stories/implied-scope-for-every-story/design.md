# Design: Workspace rules every story follows

Carried from the `explicit-scope-boundary-on-stories` design at landing.

## Context

Every card carries an `## Out of scope` section:

- Zero or more exclusion bullets, specific or vague.
- Zero or more `Opt-out:` bullets, each naming one floor or implied rule, with a reason.
- Exactly one closing line: `Everything else: out` or `Everything else: in`.

Floor test: the catastrophic test (data loss, a crossed security boundary, money moving) plus loud vs silent. A silent or unsafe failure is in scope. The floor can be opted out of only explicitly, by name.

Under `Everything else: out`, a gap outside scope is a pothole: one line with a priority, sent to the workloop-config `Potholes:` destination. Potholes are excluded from Issues, blockers, and the quality rating.

## Decision: Where implied scope lives

| Option | Summary | Key cost |
|--------|---------|----------|
| A: Repo CLAUDE.md section | Team-shared `## Implied scope` | Client CLAUDE.md files aren't the developer's to edit |
| B: workloop-config memory | Personal list, required, may be empty | A team rule stored as a personal fact |
| C: Read existing CLAUDE.md conventions | Extend the guardrail mapping (planner.md Step 3, "When the story points at another repo's conventions") to the story's own repo | Convention prose isn't written as new-work rules |

**Chosen: B.** Only the developer runs the workloop, and client CLAUDE.md files aren't theirs to change. Option C survives as an opt-in pre-fill when the list is first set up.

## Change spec

### coding-agent/commands/story.md

- The gate adds one line, `Implied: <rules from workloop-config, or none>`. A missing `Implied scope:` field is raised per global CLAUDE.md "Project Config Memory," directly-invoked branch, with an opt-in pre-fill from the repo's documented conventions.

### coding-agent/agents/planner.md

- Step 1: also read the workloop-config `Implied scope:` field.
- Step 3 item 2: error handling and edge cases get criteria only when the floor, an implied rule, or `Everything else: in` puts them in scope.
- Guardrail mapping (Step 3, "When the story points at another repo's conventions") also runs on every story for implied scope: each implied rule the story's code path touches maps to the slice that implements it, or to the card's matching `Opt-out:` line.
- Failure-mode sweep (Step 6.3):
  - `covered: Slice N` when the floor, an implied rule, a card criterion, or `Everything else: in` puts it in scope.
  - `opted out: <rule>` when an `Opt-out:` line names its rule.
- plan.md header (Step 7): beside `Everything else: <out|in>`, add `Implied: <rules applied, or none>`.

### coding-agent/agents/verifier.md

- Scope read (Step 1): also read `Implied:` from plan.md.
- Findings: an unmet criterion, a quality defect in written code, a floor breach, a breach of an implied rule not opted out.

### workloop-config schema

- `Implied scope:` a bullet list of rules, or `none`. Required.
- Follows global "Project Config Memory."

## Risks

- The implied-scope list rots; it's personal memory with no review path.

## Settled points

- Pre-fill of implied scope from repo conventions is opt-in.
