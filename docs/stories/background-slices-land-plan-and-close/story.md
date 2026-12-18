# Background slices land their plan update and story close

## Summary

When this story is done, a developer can run a slice as a background job and have the slice's plan record, and on the last slice the story's closing, arrive in their checkout with no rejected edit and no workaround.

## Background

A background slice does its work in a separate working copy so the developer's own checkout stays untouched. After the work lands, though, the run still updates the story's plan record directly in the developer's checkout, and on the last slice it closes the story there too. The background job's safety rules refuse those edits. In two real runs, on 2026-12-16 and 2026-12-17, the run hit that refusal, improvised a second working copy, and landed a second time. In the second run it had already deleted files in the developer's checkout before the refusal and had to restore them.

## What needs to happen

- When a slice runs in a separate working copy and the story is kept in the repo, record the slice's plan update there, as part of the slice's own work, before it lands
- On the last slice of a story kept in the repo, close the story (remove its folder and its entry in the in-flight story list) in that same working copy before it lands
- Land everything in one step, so the developer's checkout is only ever updated by that landing
- When the autonomous whole-story run closes the story after its final review, close it in its own short-lived working copy and land it the same way
- When the story is kept outside the repo, update the plan record where it lives, the way it works today, and leave the story for the usual sprint or release archiving
- Bring the autonomous single-slice and whole-story runs in line, since they reuse the same plan-update step and close the story the same way

## Notes

- Held finding: `docs/held-findings.md: The run reports an edit rejected in the developer's checkout when a background slice updates `plan.md` after landing` (priority high). Its proposed fix is the starting point: make the Step 4 `plan.md` update, and on the last slice the story-directory deletion and `docs/stories/README.md` edit, as commits on the temp branch after the slice commit, then run the worktree return once.
- Baselines, both real: 2026-12-16 (test-runs-show-what-they-claim-to-test Slice 1: Step 4 edit refused, second worktree, 6f9246a) and 2026-12-17 (plans-keep-gaps-they-create-in-scope Slice 1, last slice: Step 4 write via Python script passed the guard as 614046c, then the README edit was refused after `git rm` had already run in the main checkout. The run restored the directory, made a second worktree, landed as de3c5c2).
- Guard test, 2026-12-18, from an un-isolated background session: Write and Edit on a `plan.md` in a non-git directory outside the repo succeeded.
- Two story locations, and only these two. Tracked in the repo (`git ls-files <story directory>` prints a file): commit on the temp branch. Outside the repo: edit in place.
- Story deletion at landing applies only when the story is tracked and an AC or the repo's `CLAUDE.md` calls for it (dev-toolkit only today, since a192e00). Stories outside the repo are archived by the `tracking` skill's "Archiving a story", unchanged.
- Touch points: `coding-agent/commands/slice.md` Step 4 (worktree return order, "The plan update below happens in the main checkout"), Step 5. `coding-agent/commands/auto-slice.md` Step 4 (runs `/slice` Step 4) and Step 5 (held deletion commit). `coding-agent/commands/auto-story.md` End of run step 4 (held deletion after the whole-branch review, when no slice worktree remains).
- `/slice` Step 4 currently states no commit for the `plan.md` update. The fix makes that commit explicit for worktree runs.
- Stop paths: Step 4 items 2 and 3 stop with the temp branch kept. With the plan commits on the temp branch, a stop keeps them there too.
- Parent held finding: "Story records kept inside the repo collide with worktree checkouts and landing". This story resolves one of its listed instances. Update that entry's instance list when this lands.
- skill-testing: replay both baselines as the before/after scenario. The `/auto-story` close replays the 2026-12-17 landing.

## Acceptance criteria

- A developer whose background slice finishes sees the slice's plan record (status, commit, checked criteria) in their checkout, with no edit refused during the run.
- A developer whose background run finishes the last slice of a story kept in the repo sees the story closed in their checkout (its folder gone and its in-flight list entry removed), with no edit refused during the run.
- During a background slice run, nothing in the developer's checkout changes except through the slice's landing.
- A background run lands once: the run reports no second working copy and no second landing.
- A developer who runs the autonomous single-slice or whole-story commands in the background gets the same result: plan record and story close arrive with no edit refused.
- A developer whose stories live outside the repo sees the plan record updated where the story lives, and the finished story stays in place until the usual sprint or release archiving.

## Out of scope

- Stories kept inside the repo but excluded from version control (gitignored). Stories are either tracked in the repo or kept outside it, and no slice handles a third case.
- Redesigning where story records live (the broader "story records kept inside the repo" held finding)
- Changing how finished stories kept outside the repo are archived
- The other background-slice held findings: feature-branch fast-forward approval, leftover worktree after a declined recap, `.claude/` showing as untracked, resuming after a landing stop, and `git worktree remove` failing on untracked files
- Slices run directly in the developer's own checkout
Everything else: out
