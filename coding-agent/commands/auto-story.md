---
name: auto-story
description: Execute all remaining slices of an approved plan back to back using the auto-slice loop, then hand the whole branch to /code-review with the human. Opt-in alternative to running /slice per slice; use after /plan has produced an approved plan.
argument-hint: "[story slug or plan path (optional when one active story exists)]"
---

Execute every remaining slice of the approved plan autonomously, one after another, then return to the human for a whole-branch review and walkthrough.

Story:
$ARGUMENTS

---

**Shared mechanics.** Each slice runs with `/auto-slice`'s loop, boundaries, rulings format, and fix-loop cap. Read that command's Boundaries section and apply it here in full. A named stop ends the whole run; the end-of-run report then covers everything completed so far plus the stopped slice's state.

**Step 0 — Run recap and the one approval**

1. Locate the plan as `/slice` Step 0 does. Identify every slice whose Status is not done, in plan order.
2. Present the run recap: each remaining slice with its name and one-line scope, which ones the plan flags `Needs Architect` (each of those pauses for design approval when reached), and the working branch.
3. Confirm the branch and checkout the way `/auto-slice` Step 0 does, worktree question included.
4. State plainly: "These N slices run back to back. You'll be interrupted only for architect design approvals and named stops. Per-slice commits happen automatically; nothing is pushed."
5. Wait for explicit approval.

**Per slice**

Run `/auto-slice` Steps 1 through 4: architect check with its human gate, implementation, capped verify loop, commit, plan update. Skip the per-slice end report; rulings, deferred findings, cleanup, design violations, potholes, and post-commit summaries accumulate for the run report. Each slice runs its post-commit command when it finishes, so later slices run against the earlier slices' synced files. After each slice finishes, continue to the next slice without pausing.

When the final slice's AC or the repo's `CLAUDE.md` deletes the story directory in the slice's landing commit, hold the deletion. Leave the directory in that commit, leave that AC unticked, and tell each verifier (the slice's and `/code-review`'s) that the AC is held, so it counts as pending and raises no blocker. The deletion lands at End of run step 4, after the whole-branch review and the walkthrough.

**Resuming an interrupted run**

Re-derive position from the record, never from conversation memory: a slice whose plan section shows Status done with a commit hash is complete and never reruns. Cross-check `git log` and the `## Rulings` section. When any done slice has an unticked post-commit command AC, run that command's autonomous-run path once as `/auto-slice` Step 4 does, then tick each such AC. Then continue from the first slice without a done Status. When every slice is done and a held deletion AC is still unticked, continue from End of run.

**End of run**

1. Present the run report: slices completed with commit hashes; per-slice verification evidence (quality score, AC met, test command with its final output line); **Rulings**, exhaustive, in order; **Deferred findings**; **Cleanup** and **Design violations for you to decide**, as `/auto-slice` Step 5 presents them; **Potholes**, under their own heading; the post-commit summaries from every slice and resume; any slice left incomplete by a stop, with its state.
2. Invoke `/code-review` over the whole branch (Owner Mode, diff base per the `branching-model` skill). The human walk-through returns here: every group, finding, and fix decision follows that command unchanged. The slices are already committed, so fixes from this review land as new commits.
3. After the review, present the walkthrough checklist and get the human's confirmation, as `/slice` Step 5 item 1 does.
4. When the story directory's deletion was held, close the story. Where the close is made follows the checkout and the story's location from `/slice` Step 0 item 4:
   - **Worktree, tracked story:** every slice's worktree return has already run. Create a worktree and temp branch for the close off the working branch from Step 0, as `git -C <repo> worktree add -b close-<slug> <repo>/.claude/worktrees/close-<slug> <working branch>`, and call `EnterWorktree` under the same condition as `/slice` Step 0 item 4. The working branch is the plan's feature branch, or the trunk under `Feature branches: no`. In that worktree, make the `Land <slug>` commit that deletes the story directory and makes the index change the AC or the repo's `CLAUDE.md` names. Then land it with `/slice` Step 4's worktree return, its stops included. Nothing else in the main checkout changes.
   - **Worktree, story outside the repo:** no close is made.
   - **This checkout:** commit `plan.md` if it has uncommitted changes, then make a separate commit that deletes the directory and makes any index change the AC or the repo's `CLAUDE.md` names.

   The close commit is the held AC's evidence; name its hash to the human.
5. Follow `/slice` Step 5 from item 2 for release/PR prep with the human.
