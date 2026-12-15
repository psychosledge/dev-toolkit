# A background replan starts from the developer's latest trunk

## Summary

When this story is done, a developer who runs /plan as a background job sees a plan built from their latest local work, and it lands on their trunk, even when that work isn't pushed yet.

## Background

A background /plan works in a separate copy of the repo, started from the shared remote trunk. When the developer has committed work locally but not pushed it, that copy misses it. A replan then reads an outdated plan, such as one that still shows a finished slice as not started. The final step that puts the plan on the developer's trunk is also refused, because the trunk has moved past where the copy started. Developers often hold unpushed commits on purpose, since pushing needs fresh approval each time.

## What needs to happen

- A background /plan starts its working copy from the developer's local trunk whenever that trunk already includes everything on the remote
- In a repo that commits plans straight to the trunk, the working copy always starts from the local trunk, since that's where the plan lands
- When the local trunk and the remote have each moved in different directions, the developer hears about it before planning starts, and nothing is lost

## Notes

- Incident (baseline scenario): /plan replan of potholes-a-real-user-can-reach on 2026-12-15 ran while local main was 3 commits ahead of origin/main (unpushed 886652f, bcbb0e9, 6361d21). The worktree from origin/main held the pre-Slice-1 plan.md, and "Land the plan on the trunk" step 3 (git merge --ff-only) would have been refused. The session worked around it by recreating the worktree from local main.
- Touch point: coding-agent/commands/plan.md, "Background worktree" step, Tracked branch. It runs `git fetch origin <diff-base>` and `git worktree add ... origin/<diff-base>`.
- Other worktree steps checked: /slice Step 0 item 4 already starts from the local working branch. /code-review's PR checkout uses the PR head. /auto-story and /auto-slice create no worktree of their own.
- Editing plan.md changes agent behavior, so the skill-testing protocol applies.

## Acceptance criteria

- A developer with unpushed trunk commits who runs a background /plan gets a plan built from those commits, such as a replan that shows already-finished slices as done.
- In a repo that commits plans straight to the trunk, the approved plan lands on the developer's trunk even when the trunk has unpushed commits.
- A developer whose local trunk is behind the remote, with nothing unpushed, still gets a plan built from the remote's latest work.
- When the local trunk and the remote have each gained commits the other lacks, the developer is told before planning starts, and no local commit is dropped.

## Out of scope

- Pushing the developer's unpushed commits
- Foreground /plan runs, which work in the developer's own checkout
Everything else: out
