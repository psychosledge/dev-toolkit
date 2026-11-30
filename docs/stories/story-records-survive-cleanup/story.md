# Story records survive the story's cleanup
Tier: core

## Summary

When this story is done, a developer can still find every finding a review deferred, and every decision an autonomous run made on its own, after the commit that deletes the story's working folder.

## Background

A story's working folder holds its plan, and reviews and autonomous runs write their deferred findings and decisions into that plan. The commit that finishes a story deletes the folder. When the deletion lands in the same commit as those last records, the records never reach version control. The developer sees them once, in the end report, and then they are gone.

## What needs to happen

- Deferred findings from the final review reach a lasting record before the folder is deleted.
- Decisions an autonomous run made on its own reach a lasting record when the folder is deleted in the same commit.
- Projects that keep the folder after landing see no change.

## Notes

- Files: coding-agent/commands/auto-slice.md (Step 3 deferred findings, Step 4 plan update, Step 5 end report), coding-agent/commands/code-review.md (Step 3b, which records into plan.md and is the light lane's review step).
- Precedent: coding-agent/commands/auto-story.md holds the story directory's deletion until after the whole-branch review. auto-slice.md has no equivalent.
- Incident: guidance-edits-take-a-light-lane Slice 1. Six deferred findings and nine rulings were recorded in plan.md, and the landing commit (6d1a8e0) deleted it. The orchestrator moved two findings to docs/held-findings.md by its own ruling, and the rest survive only in that session's end report.
- Open question: where findings go when the project configures no tracker (no tracking-config or debt-tracking-config). Candidates: the commit message body, a repo-declared findings file such as dev-toolkit's docs/held-findings.md, or holding the deletion for a separate commit, as auto-story does.

## Acceptance criteria

- After a story finishes under an autonomous run, a developer can find each deferred finding and each run decision in the repo's history.
- After a light-lane story finishes, a developer can find each finding its review deferred in the repo's history.
- A project that does not delete story folders sees its findings and decisions recorded as today.
