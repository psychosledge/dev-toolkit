# Improvised baselines count as failures
Tier: core

## Summary

When this story is done, a developer testing a guidance fix sees a baseline fail whenever the agent works around the gap, even when the outcome looks right, and a fix passes only when the agent stops flagging that gap.

## Background

A baseline run checks whether the agent fails without the fix. Today it is graded on outcome alone. When the agent's instructions are silent, it can improvise a correct outcome while still flagging the gap. That run gets graded as a pass, the gap stays open, and the agent keeps flagging it in later sessions as noise.

## What needs to happen

- A baseline fails when the agent flags the gap under test, or says its instructions don't cover the case, whatever its outcome.
- A verification run passes only when the outcome is correct and the agent no longer flags that gap.

## Notes

- Incident: brainstorm-designs-persist-to-story, baseline A on 2026-12-03. The architect said the ADR was unsaved, presented it in full, and raised a gap report naming the gap under test. The run was graded as a pass, and the fix was narrowed to /story, missing the architect and brainstorm.md layers.
- File: `.claude/skills/skill-testing/SKILL.md`, The Cycle, "Baseline first" and "Re-run the same scenario".
- Out of scope: retroactively re-grading baselines from stories that already landed.

## Acceptance criteria

- A baseline where the agent reaches the right outcome but flags the gap under test is graded as a failure.
- A baseline where the agent says its instructions don't cover the case is graded as a failure.
- A verification run that reaches the right outcome while still flagging the gap is graded as not passing.
- A baseline where the agent fails outright is still graded as a failure.
