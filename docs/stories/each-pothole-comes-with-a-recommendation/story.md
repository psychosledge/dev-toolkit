# Each pothole comes with a recommendation

## Summary

When this story is done, a developer at a code review's commit gate sees, for each pothole, whether to fix it now or send it on, with a short reason.

## Background

At the commit gate, code review lists the potholes it found, gaps outside the story's scope, and asks whether to pull any back. It gives no opinion on any of them. In a recent review, one pothole would have broken the story's own sign-off, and the text at fault came from the slice under review. Nothing flagged it as something to fix before committing. The developer got a recommendation only by asking.

## What needs to happen

- At the commit gate, code review gives every pothole a recommendation (fix now or send) with a reason of a few words, whatever its source.
- The recommendation weighs size, whether this change caused the problem, whether it lands on the story's own path or sign-off, and whether landing the story makes a later fix costlier. Small problems this change introduced lean toward fixing now. Large ones lean toward sending. A story that keeps edge cases out of scope leans toward sending, so recommending a fix there needs a reason beyond size.
- One question covers the whole list: approving accepts every recommendation, and naming a pothole overrides it.

## Notes

- Files: `coding-agent/commands/code-review.md` (Owner Mode Commit, Potholes paragraph and pull-back question).
- The current Step 4 text says to ask "nothing about any single pothole". That sentence is replaced.
- The main session owns the recommendation: it sees all four pothole sources (verifier, review-found, `plan.md` `## Potholes`, Review Focus) and the repo's landing mechanics.
- The recommendation is independent of priority. dev-toolkit's `CLAUDE.md` replaces the priority anchors.
- Hard two-condition cutoffs were rejected as too narrow, in favor of named inputs, a default lean, and a required reason.
- Plan after `review-numbers-match-what-is-shown` (code-review numbering) lands.
- `skill-testing` baseline: the repo-specific-workloop-overrides Slice 3 incident. The pothole was in a small sign-off rule this diff added, which reads the final slice's Status and Commit from `plan.md`, and dev-toolkit's landing commit deletes `plan.md`. Expected recommendation: fix now.

## Acceptance criteria

- A developer at the commit gate sees a fix-now or send recommendation on every listed pothole, each with a short reason.
- A pothole from any source gets a recommendation: one the verifier found, one the review found, one already recorded in the plan, or one flagged for review focus.
- A small pothole this change introduced is recommended for fixing now, and a large one for sending, unless the reason says otherwise.
- Under a story that keeps edge cases out of scope, a fix-now recommendation gives a reason beyond the pothole's size.
- Replaying the sign-off incident from the earlier review produces a fix-now recommendation for that pothole.
- A developer who approves without naming any pothole gets every recommendation applied, and naming one changes only that one.
- After fixes run and the list is asked again, each remaining pothole still shows its recommendation and reason.

## Out of scope

- How pothole priority is assigned
- Where sent potholes go, and how they are sent
- The one-line pothole entries shown in each walkthrough group before the commit gate
- Pothole facts in the verifier's report
- Pothole lines in auto-slice and auto-story reports
Everything else: out
