# Mutation checks never borrow another run's files
Tier: core

## Summary

When this story is done, a developer can trust that a manual mutation check restores exactly the code it changed, even when other agent runs are working on the same machine at the same time.

## Background

When no mutation tool is set up, agents check their tests by temporarily breaking the code and restoring it. Backing the file up to a fixed shared location lets two parallel runs overwrite each other's backup, so a restore can bring in code from a different project.

## What needs to happen

- Manual mutation checks restore files from version control or a run-private location, never a fixed shared path.
- After restoring, the agent confirms only its intended changes remain before reporting.

## Notes

- File: coding-agent/skills/kill-matrix/SKILL.md, manual kill check paragraph.
- Incident: executable-contract-per-component Slice 3 merge run; a restore from /tmp/inv.bak brought in another fixture's code, caught by git diff before commit.
- Related: when a `passes: existing behavior` contract test duplicates an older ordinary test, neither has a unique kill, and the manual kill check names the plan-required contract test as the removal candidate in place of the ordinary duplicate. The check should name the ordinary test.

## Acceptance criteria

- Two agents running mutation checks at the same time each end with only their own intended changes.
- An agent's report confirms its working copy holds only the intended changes after the check.
