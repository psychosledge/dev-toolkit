# A background slice runs in its own worktree

## Summary

When this story is done, a developer who runs a slice as a background job sees it run in a separate working copy and land on their working branch, even when their settings say to work in place.

## Background

A background job may not edit the developer's own checkout until it moves into a separate working copy. The slice commands pick the working copy from the developer's saved setting, and a setting to work in place conflicts with that rule. The commands say nothing about the conflict, so a background run makes up its own setup and its own way back to the branch. `/plan` already handles the same conflict with a step of its own.

## What needs to happen

- A slice run as a background job uses a separate working copy whenever the job may not edit the developer's checkout, whatever the saved setting says
- The slice recap tells the developer the run will use a separate working copy, and why
- The finished slice lands on the developer's working branch the way any slice run in a separate working copy does

## Notes

- Incident (baseline scenario): /auto-story of pothole-lists-name-the-user-action on 2026-12-15 ran as a background job. The `workloop-config` memory said `Checkout: in place`, and the job's session rules rejected edits in the main checkout until a worktree was entered. The run improvised `git worktree add -b auto-pothole-lists .claude/worktrees/auto-pothole-lists main` plus `EnterWorktree`, and stated the deviation in the recap.
- Touch points: coding-agent/commands/slice.md Step 0 item 4 (checkout resolution) and coding-agent/commands/auto-slice.md Step 0 item 2, which defers to it. /auto-story reaches it through /auto-slice.
- Precedent: coding-agent/commands/plan.md "Background worktree" step.
- Related: background-replan-from-latest-trunk changes where /plan's background worktree starts. /slice already starts its worktree from the local working branch.
- Editing slice.md changes agent behavior, so the skill-testing protocol applies.

## Acceptance criteria

- A developer who runs a slice as a background job, with their setting at work in place, sees the slice run in a separate working copy, and their own checkout's files change only when the finished work lands.
- The slice recap tells the developer the run will use a separate working copy because the background job can't edit their checkout.
- After the slice commits, the work is on the developer's working branch, and the separate working copy is cleaned up.
- A developer who runs a slice in the foreground with their setting at work in place still has the slice run in their own checkout.

## Out of scope

- Changing what the saved checkout setting means for foreground runs
- Where /plan's background working copy starts from
Everything else: out
