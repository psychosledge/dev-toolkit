# Each pothole comes with a recommendation

## Summary

When this story is done, a developer at a code review's consolidation sees, for each pothole, whether to fix it now, hold it, or drop it, with a short reason, and the commit gate commits on one approval.

## Background

At the commit gate, code review lists the potholes it found, gaps outside the story's scope, and asks whether to pull any back. It gives no opinion on any of them. In a recent review, one pothole would have broken the story's own sign-off, and the text at fault came from the slice under review. Nothing flagged it as something to fix before committing. The developer got a recommendation only by asking. Developers have also asked to drop potholes outright, an outcome the gate doesn't offer.

## What needs to happen

- At consolidation, code review lists every pothole from every source with a recommendation (fix, hold, or drop) and a reason of a few words.
- The recommendation weighs size, whether this change caused the problem, whether it lands on the story's own path or sign-off, and whether landing the story makes a later fix costlier. Small problems this change introduced lean toward fix. Large ones lean toward hold. A story that keeps edge cases out of scope leans toward hold, so recommending a fix there needs a reason beyond size. A pothole that needs unusual input to hit, and costs no more to fix later than now, leans toward drop.
- Continuing accepts every recommendation, and calling out a pothole's number with an outcome overrides it, as for any other consolidation item. A `fix` pothole joins the fix-now queue that Step 3 runs.
- The commit gate lists what will be held and dropped and commits on one approval. A held pothole goes to the configured destination. A dropped one is marked dropped in `plan.md`, never sent, and not listed again. A fix abandoned during the fix loop comes back as hold.

## Notes

- Files: `coding-agent/commands/code-review.md` (Step 2 consolidation's Potholes heading and question; Step 4 Owner Mode Commit's Potholes paragraph, pull-back question, reply fold, and "On approval, before committing" steps).
- The current Step 4 text says to ask "nothing about any single pothole", offers `scope` and `backlog`, and asks again after a pulled-back fix runs. That flow is replaced.
- The main session owns the recommendation: it sees all four pothole sources (verifier, review-found, `plan.md` `## Potholes`, Review Focus) and the repo's landing mechanics.
- The recommendation is independent of priority. dev-toolkit's `CLAUDE.md` replaces the priority anchors.
- Hard two-condition cutoffs were rejected as too narrow, in favor of named inputs, a default lean, and a required reason.
- The drop rule is a starting point. `weigh-doing-nothing-before-queueing` sets the recommendation rules for every disposition.
- `skill-testing` baseline: the repo-specific-workloop-overrides Slice 3 incident. The pothole was in a small sign-off rule this diff added, which reads the final slice's Status and Commit from `plan.md`, and dev-toolkit's landing commit deletes `plan.md`. Expected recommendation: fix.

## Acceptance criteria

- A developer at consolidation sees a fix, hold, or drop recommendation on every listed pothole, each with a short reason.
- A pothole from any source gets a recommendation: one the verifier found, one the review found, one already recorded in the plan, or one flagged for review focus.
- A small pothole this change introduced is recommended for fixing, and a large one for holding, unless the reason says otherwise.
- Under a story that keeps edge cases out of scope, a fix recommendation gives a reason beyond the pothole's size.
- Replaying the sign-off incident from the earlier review produces a fix recommendation for that pothole.
- A developer who continues without naming any pothole gets every recommendation applied, and naming one with an outcome changes only that one.
- A fixed pothole runs with the rest of the fix-now queue, and the commit gate then commits on one approval.
- A dropped pothole is marked dropped in the plan, never sent, and not listed at a later review, and a held one goes to the configured destination.
- A pothole whose fix is abandoned during the fix loop is held, not lost.
- A fixed pothole that was already sent gets one line at the commit gate saying its entry still sits at its reference.

## Out of scope

- How pothole priority is assigned
- Where held potholes go, and how they are sent
- The one-line pothole entries shown in each walkthrough group before consolidation
- Pothole facts in the verifier's report
- Pothole lines in auto-slice and auto-story reports
Everything else: out
