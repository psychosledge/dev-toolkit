# Approved review fixes wait until the walk ends
Tier: core

## Summary

When this story is done, a developer reviewing their own changes can approve fixes during the walk-through without interrupting it, and every approved fix runs together once the walk ends.

## Background

During an owner review, a fix the developer approves partway through runs immediately, before the next group is presented. The walk-through stops for a fix and its re-check, then resumes, and the fixes queued automatically still run in a separate round at the end. The developer loses the thread of the review, and related fixes from different groups are made one at a time instead of together.

## What needs to happen

- Fixes the developer approves during the walk-through wait in the same queue as the automatically queued ones.
- When a later group shows code that a queued fix will change, the review says so in one line, and findings it makes moot are linked to that fix.
- After the walk-through, every queued fix, including any the developer adds at the end, runs as one batch with one combined re-check.

## Notes

- File: coding-agent/commands/code-review.md (Step 2c design-depth item 6, full-depth item 10, Step 2d last-group questions, Step 2e consolidation, Step 3 Owner Mode Fix Loop).
- Approved design:
  1. A fix the human approves during the walk, at design or full depth, joins the fix-now queue. The group's closing question becomes "Queue any of these, or continue?".
  2. No fix runs during the walk. There is no escape hatch.
  3. When a later group shows code a queued item will change, it flags it in one line, such as "Queued #3 changes handleRetry (lines 40–58).", and presents the current code. A finding the queued fix makes moot joins the queue as "covered by #3". A finding that still applies joins normally, noted as overlapping #3.
  4. Consolidation shows those links.
  5. Step 3 runs the whole queue, including fixes called out at consolidation, in one coder invocation with one combined re-walk. The per-fix "runs on its own" path is removed.
- Unchanged: comment-audit `Keep` pushback investigation, the clean-pass offer, and Reviewer Mode.
- Observed: approved fixes ran before the next group, then the fix-now queue ran again at the end.

## Acceptance criteria

- A developer who approves a fix partway through a review sees the next group presented with no fix run in between.
- When a group shows code a queued fix will change, the developer is told which queued fix and which lines, and a finding that fix already covers is listed as covered by it.
- At the end of the walk-through the developer sees every queued fix in one list, with its links to related findings, before any fix runs.
- Once the developer says to fix, all queued fixes, including any added at the end, run together and are re-checked together.
