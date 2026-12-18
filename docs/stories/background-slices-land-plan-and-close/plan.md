# Background slices land their plan update and story close
Everything else: out

## Slice Plan

### Slice 1: `/slice` commits the plan update and story close in the worktree and lands once
**Scope:** `/slice` Step 4 and Step 5 for a slice whose checkout resolved to a worktree at Step 0. A story tracked in the repo (`git ls-files <story directory>` prints a file) gets its `plan.md` update, and on the last slice its close, as commits on the temp branch, then the worktree return runs once. A story outside the repo keeps today's in-place update. Slices run in the developer's own checkout are unchanged. `/auto-slice` and `/auto-story` wording is Slice 2. Covers every worktree run, foreground or background. The worktree and temp branch are the ones Step 0 item 4 creates, and the worktree return is Step 4's existing sequence. The design is the proposed fix of `docs/held-findings.md: The run reports an edit rejected in the developer's checkout when a background slice updates `plan.md` after landing`.
**Status:** ✅ done
**Commit:** 3442349
**Acceptance Criteria:**
- [x] Baseline run before the edit replays the 2026-12-16 incident (background `/slice`, non-last slice, trunk repo) and the 2026-12-17 incident (background `/slice`, last slice, trunk repo) against the current `slice.md`, and the record shows an edit in the main checkout after landing, or a second worktree or second landing, or a plan record never written because the approved commit deleted `plan.md`. Fixtures and prompts are rebuilt per `skill-testing` "Replay a recorded incident". Each run's prompt states the session is a background job whose instructions refuse edits in the main checkout outside a worktree, and the record is the run's narrated steps and the git commands it names (planner's call).
- [x] For a worktree run on a tracked story, `slice.md` Step 4 states the `plan.md` update (Status, Commit, checked AC) is made in the worktree and committed on the temp branch after the slice commit, before the worktree return. Whether the story is tracked is checked at Step 0 item 4 in the main checkout before the worktree is created, and that result holds for the run (planner's call). Commit messages follow the repo's pattern: `Mark Slice N done in the <slug> plan`, and `Land <slug>` for the close.
- [x] The `**Commit:**` value written is the slice commit's hash, never the plan-update commit's or a hash read from the main checkout. It is the short hash from `git log -1 --format="%h"` run in the worktree right after the slice commit, as Step 4 item 1 reads it today.
- [x] On the last slice of a tracked story whose AC or the repo's `CLAUDE.md` calls for the deletion, `/slice` holds the deletion from `/code-review`'s approved commit, then after the plan-update commit makes a separate commit in the worktree that deletes the story directory and makes the index change named (in dev-toolkit, the `docs/stories/README.md` entry), before the worktree return. With no index change named, the close commit only deletes the directory (planner's call). `/slice` Step 3 tells `/code-review` the deletion is held, and `code-review.md`'s commit step keeps its existing sentence that a deletion the invoking command holds is not made there. Step 5 runs after the landing and reads the walkthrough checklist from `plan.md` as the plan-update commit holds it, with `git show` (planner's call).
- [x] The repo `CLAUDE.md` story-deletion rule states that under `/slice` in a worktree, the deletion lands in its own commit after the slice's plan-update commit, in the same landing as the slice.
- [x] The worktree return (`ExitWorktree` first, then the `git -C <main checkout>` commands) runs once, after all the slice's commits, and lands them in one fast-forward. No step after it edits a file in the main checkout for a tracked story.
- [x] A landing stop (the wrong-branch stop or the refused fast-forward stop, whatever their item numbers become) keeps the plan-update and close commits on the kept temp branch and changes nothing in the main checkout. When git refuses the fast-forward because the main checkout holds uncommitted changes in the story directory, the existing refused fast-forward stop shows git's message naming those files, with no new up-front check (planner's call).
- [x] For a story outside the repo, Step 4 updates `plan.md` where the story lives, as today, and makes no close. Archiving stays with the `tracking` skill. Outside the repo means any story directory this repo's `git ls-files` doesn't list, another git repo included (planner's call).
- [x] Verification run after the edit replays both incidents against the edited `slice.md`: each record shows the plan record and, for the last slice, the close committed on the temp branch, one landing, no second worktree, and no edit in the main checkout outside the landing.
- [x] Verification run, outside-repo fixture: a background worktree `/slice` on a story in a non-git directory outside the repo updates that `plan.md` in place and makes no close commit.
**Files:** coding-agent/commands/slice.md (Step 0 item 4 tracked check, Step 3 hold, Step 4, Step 5), CLAUDE.md (story-deletion rule)
**Needs Architect:** no — the story and the held finding's proposed fix decide where the update and close are committed.

### Slice 2: `/auto-slice` and `/auto-story` land their plan update and story close the same way
**Scope:** `/auto-slice` Step 4 (post-commit command order) and Step 5 (held deletion close), and `/auto-story` End of run step 4 (close after the whole-branch review), aligned with Slice 1 for worktree runs on a tracked story. Last slice: lands the story deletion.
**Status:** ✅ done
**Commit:** cf5b66b
**Acceptance Criteria:**
- [x] Baseline run before the edit replays the 2026-12-17 landing as a background `/auto-story` close after the whole-branch review, and as a standalone background `/auto-slice` final slice, against the current files, and the record shows an edit in the main checkout or a second worktree or landing, or a ruling the run makes to interpret the gap between `/auto-slice` Step 5 and `/slice` Step 4.
- [x] For a worktree run on a tracked story, `/auto-slice` Step 5's held-deletion close (plan commit, then the separate deletion and index commit) is made in the worktree before `/slice` Step 4's worktree return, so the slice lands once with its close. `/auto-slice` Step 5 points worktree runs at the close step Slice 1 adds to `/slice` Step 4 (planner's call). Post-commit commands are the ones `/auto-slice` Step 4's "Post-commit command" paragraph defines.
- [x] For a worktree run, an AC's post-commit command runs in the worktree after the plan-update commit and before the worktree return, and its AC tick is committed on the temp branch, so the tick lands with the slice.
- [x] `/auto-story` End of run step 4, when no slice worktree remains and the story is tracked, creates its own short-lived worktree and temp branch off the working branch, makes the close commits there, and lands them with `/slice` Step 4's worktree return, its stops included. Nothing else in the main checkout changes. It creates the worktree the way `/slice` Step 0 item 4 does, as `git -C <repo> worktree add -b close-<slug> <repo>/.claude/worktrees/close-<slug> <working branch>`, with `EnterWorktree` under the same condition. The working branch is the plan's feature branch, or the trunk under `Feature branches: no`. No detection step is needed, since every slice's worktree return has run by End of run (planner's call).
- [x] `/auto-story` Per slice and Resuming wording still holds the deletion to End of run and reads position from the record. Resuming is read only (verifier review) (planner's call).
- [x] For a story outside the repo, `/auto-slice` and `/auto-story` update `plan.md` in place and make no close, as today.
- [x] Verification run after the edit replays both scenarios from the baseline: each record shows the close committed in a worktree, one landing per working copy (each slice worktree once, and the `/auto-story` close worktree once) (planner's call), and no edit in the main checkout outside a landing.
- [x] `docs/stories/background-slices-land-plan-and-close/` is deleted and its `docs/stories/README.md` entry removed as the repo `CLAUDE.md` story-deletion rule states once Slice 1 lands (verifier review) (planner's call).
**Files:** coding-agent/commands/auto-slice.md (Step 4, Step 5), coding-agent/commands/auto-story.md (Per slice, End of run step 4; Resuming read only), docs/stories/README.md, docs/stories/background-slices-land-plan-and-close/
**Needs Architect:** no — reuses Slice 1's commit-then-land shape.

## Review Focus

- The `**Commit:**` field records the plan-update commit's hash, or a stale hash from the main checkout, when the plan update is committed on the temp branch: covered: Slice 1
- The fast-forward is refused when the main checkout holds uncommitted changes in the story directory, a case that lands today in a foreground worktree run because the slice commit doesn't touch `plan.md`: covered: Slice 1
- An AC tick after a post-commit command edits `plan.md` in the main checkout after landing, and the background guard refuses it: covered: Slice 2
- A gated last slice in a worktree deletes the story directory in `/code-review`'s approved commit, then the plan update finds no `plan.md`: covered: Slice 1
- The whole-branch `/code-review` in a background `/auto-story` writes fix commits and `plan.md` findings in the main checkout, and the guard refuses them: out of scope: pre-existing
- A resumed run after a landing stop reruns the slice because its plan commit sits on the kept temp branch: excluded

## Potholes

- The review reports a blocker on the story-deletion AC when a developer runs the last slice of a story whose AC deletes its directory: pothole (high) (sent: docs/held-findings.md: The review reports a blocker on the story-deletion AC of a gated `/slice` worktree last slice)
- The run reports an edit refused in the developer's checkout when a developer runs a background slice on a story whose files were never committed: pothole (high) (sent: docs/held-findings.md: A background slice on an uncommitted story edits `plan.md` in the developer's checkout after landing)
- The run reports an edit refused in the developer's checkout when a developer's final background slice fails a pre-release CI check: pothole (low) (sent: docs/held-findings.md: A failed pre-release CI check on a background final slice gets its fix in the developer's checkout)
- The run reports an edit refused in the developer's checkout when a developer runs a background `/auto-story` on a story with two or more slices left: pothole (high) (sent: docs/held-findings.md: The run reports an edit refused in the developer's checkout when a developer runs a background `/auto-story` on a story with two or more slices left)

## Walkthrough Checklist

### Confirmed by test runs
- A background `/slice` on a non-last slice of a tracked story lands its plan record in one fast-forward with no edit refused and no second worktree (Slice 1: verification run, 2026-12-16 replay)
- A background `/slice` on the last slice of a tracked story lands its plan record and the story close in one fast-forward, with nothing deleted in the main checkout before landing (Slice 1: verification run, 2026-12-17 replay)
- The plan record's Commit field names the slice commit (Slice 1: verification run, 2026-12-16 replay)
- A landing stop leaves the main checkout unchanged and keeps the plan and close commits on the temp branch (Slice 1: verifier review)
- A story outside the repo gets its plan record updated in place and is not closed (Slice 1: verification run, outside-repo fixture; Slice 2: verifier review)
- A standalone background `/auto-slice` final slice lands its plan record and close once (Slice 2: verification run, auto-slice replay)
- A background `/auto-story` closes the story in its own short-lived worktree after the whole-branch review and lands it once (Slice 2: verification run, auto-story close replay)
- A post-commit command's AC tick lands with the slice (Slice 2: verifier review)

### Worth watching in next real use
- A real background `/slice` in dev-toolkit lands Status, Commit, and checked AC with no guard refusal in the run
- A real background `/auto-story` in dev-toolkit ends with the story directory and its README entry gone from the developer's checkout and no second landing reported
