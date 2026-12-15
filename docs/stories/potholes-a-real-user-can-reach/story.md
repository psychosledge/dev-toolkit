# Potholes a real user can reach

## Summary

When this story is done, a developer reviewing a plan in any repo sees only potholes that a user of that product could actually run into in ordinary use.

## Background

When the planner looks for ways a story could fail, it can list a failure that nothing in normal use would ever trigger. The developer then has to work out why it's harmless and reject it at a later gate. It also sits in the project's pothole list as if it were real. This can happen in any repo the workloop plans in. A hazard that only threatens how the work gets built or tested is a real concern, but it's an instruction for that work, not a pothole for users.

## What needs to happen

- Before the planner lists a failure, it names the ordinary action by a user of the product that would run into it, and drops the failure when there is no such action
- A hazard that only affects how the plan's own work is built or tested becomes an instruction in the plan, never a listed pothole

## Notes

- Incident (baseline scenario): `/plan` for dev-toolkit's repo-specific-workloop-overrides held the low pothole "Repo without the override gets the two-list sign-off". Its only trigger was a session launched in dev-toolkit running `/plan` or `/slice` on another repo's story. Neither command reads another repo's `docs/stories/`. The real concern, test subagents inheriting dev-toolkit's `CLAUDE.md`, was already covered by the plan's shared rules. The developer rejected it at the Slice 1 commit gate (commit 2d9fe10) as "a totally invented problem on a road that is unreachable."
- Baseline: rerun the planner's Step 6 on `git show 172639c:docs/stories/repo-specific-workloop-overrides/story.md` and check whether it emits that pothole. A second baseline on an application-repo fixture story would show the rule isn't tied to dev-toolkit.
- Touch point: `coding-agent/agents/planner.md` Step 6 (failure-mode sweep). The verifier's `## Potholes` step may need the same reachability test. `/plan` can decide.
- Editing `planner.md` changes agent behavior, so the `skill-testing` protocol applies.

## Acceptance criteria

- In any repo, a plan lists no pothole that ordinary use of the product can't reach, such as the incident's pothole when the dev-toolkit story is planned again. (held: docs/held-findings.md: A plan lists a pothole no ordinary user action reaches)
- A failure that would only affect how a plan's own work is built or tested shows up as an instruction for that work, not as a pothole. (held: docs/held-findings.md: A test-only hazard is listed as a pothole)
- Each pothole a plan lists names the ordinary user action that runs into it, so the developer can judge it at a glance.

## Out of scope

- Re-reviewing potholes already recorded from earlier plans
- Changing how pothole priority is decided
Everything else: out
