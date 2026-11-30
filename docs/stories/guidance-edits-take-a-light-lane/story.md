# Guidance edits take a light lane
Tier: core

## Summary

When this story is done, a developer changing a single piece of agent guidance can ship it through a short, tested path that skips the planning steps a one-change edit doesn't need.

## Background

The full workloop runs a planner, a builder check, a coder framed around code tests, and a verifier. On a small guidance edit, most of that restates the guidance-testing cycle, which is already the real test. A recent one-change story ran every step: nearly all of the builder check's 23 questions were already answered, and the coder's kill check came back empty. The useful parts were the before-and-after test runs, one design decision, and the final review.

## What needs to happen

- A short path exists for single-change guidance edits: story, baseline test run, edit, verification test run, review, commit, sync.
- The design step joins the short path only when the edit involves a real design choice.
- Larger or cross-cutting changes still use the full workloop.
- The developer can tell which path a story qualifies for before work starts.

## Notes

- Scope: dev-toolkit convention in the repo `CLAUDE.md`. The lane's test step is named as a slot (`skill-testing` here), so a later story can generalize it.
- Likely files: the repo-root `CLAUDE.md` (Working in this repo). The `skill-testing` skill stays the test protocol.
- Evidence: `mutation-checks-never-borrow-run-files`. One slice, a 12-line diff across 3 files. The builder check raised 23 questions, all answered or minor. The coder's kill check reported "no new tests." The value came from the baseline and verification runs, the architect's restore design, and the verifier's porcelain finding.
- Self-reference: workloop agents run the synced `~/.claude/` copies, so the full loop never exercises the change it ships. Only the `skill-testing` subagents do.
- Generalizing to a workloop mode is held in `docs/held-findings.md`.

## Acceptance criteria

- A developer making a one-change guidance edit can take it from story to synced change without a separate planning approval or builder check.
- The before-and-after guidance test still runs on every behavior-shaping edit taken through the short path.
- A developer whose edit involves a design choice still gets a design approval step.
- A developer starting a multi-part change is routed to the full workloop.
