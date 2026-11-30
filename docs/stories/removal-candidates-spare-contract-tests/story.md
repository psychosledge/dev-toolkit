# Removal candidates spare contract tests
Tier: core

## Summary

When this story is done, a developer reviewing a slice is never told to consider removing a contract test the plan requires. When a contract test duplicates an older ordinary test, the ordinary test is the one suggested for removal.

## Background

Some contract tests describe behavior the code already had, and they can duplicate an older ordinary test. Then neither test catches anything the other misses, so the check that hunts for redundant tests flags one of them. Today it flags the contract test. Code review hands that suggestion to the developer as a removal candidate, and following it would delete a test the plan requires while keeping its redundant twin.

## What needs to happen

- When a required contract test and an older ordinary test cover the same behavior, the redundant-test check names the ordinary test as the removal candidate.
- The suggestion says which contract test makes the ordinary test redundant, so the developer can judge the removal.
- Duplicates that involve no contract test are reported as they are today.

## Notes

- Files: `coding-agent/skills/kill-matrix/SKILL.md` (Reporting the outcome); possibly `coding-agent/agents/coder.md` and `coding-agent/agents/verifier.md` for their Kill-Matrix report sections.
- Applies under the executable Contract (`Enabled: executable`). A `new:` contract test the coder marks `passes: existing behavior` is the trigger case. See the `contract` skill's Protected contract tests.
- Consumer: `/code-review`'s Kill-Matrix removal candidates consolidation, which works from the verifier's report.
- The ordinary duplicate is usually outside the diff. Today the check looks only at new and changed tests, so naming an older test widens what it reports on.
- Source: the Related note in `docs/stories/mutation-checks-never-borrow-run-files/story.md` at commit 188dacf. No other run log is on hand.

## Acceptance criteria

- A developer reviewing a slice where a required contract test duplicates an older ordinary test sees the ordinary test listed as the removal candidate, and the contract test is not listed.
- The developer can tell from the suggestion which contract test covers the same behavior.
- A developer reviewing a slice where two ordinary tests duplicate each other sees the same removal suggestion as today.
