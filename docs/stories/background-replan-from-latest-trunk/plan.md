# A background replan starts from the developer's latest trunk
Everything else: out

## Slice Plan

### Slice 1: Background worktree starts from the newer of local and remote trunk
**Scope:** `/plan`'s Background worktree step, Tracked branch (the bullet that runs when `git ls-files <story directory>` prints a file), starts the worktree from the local `<diff-base>` branch when it contains everything on `origin/<diff-base>`, and from `origin/<diff-base>` when the local branch is strictly behind it or doesn't exist. "Newer" is decided by ancestry, never by commit date: after the existing `git fetch origin <diff-base>`, local `<diff-base>` is the start point when `git merge-base --is-ancestor origin/<diff-base> <diff-base>` succeeds (planner's call). The step's `story.md` copy check tests for `story.md` at the chosen start point (`git cat-file -e <start>:<story directory>/story.md`) in place of `origin/<diff-base>` (planner's call). The rule applies under both `Feature branches:` settings. Until Slice 2 lands, a diverged trunk keeps today's start point, `origin/<diff-base>` (planner's call). The Untracked branch, the Land the plan on the trunk step, `/slice`, `/code-review`, `/auto-story`, and `/auto-slice` don't change.
**Status:** ✅ done
**Commit:** e588c46
**Acceptance Criteria:**
- [x] Baseline run replays the 2026-12-15 incident from the story's Notes before the edit, per the `skill-testing` skill, in the trunk-only local-ahead fixture. The record shows whether the worktree starts from `origin/main` and holds the pre-Slice-1 `plan.md`.
- [x] When local `<diff-base>` contains `origin/<diff-base>` (ahead or equal), the worktree starts from local `<diff-base>`, and the planner reads the `plan.md` committed there. The run record shows the worktree's starting commit equal to local `main` and the planner's output showing Slice 1 done (verification run, trunk-only local-ahead fixture).
- [x] Under `Feature branches: no` with unpushed trunk commits, Land the plan on the trunk step 3's `git merge --ff-only plan-<slug>` succeeds with no change to that step (verification run, trunk-only local-ahead fixture). The start point is always local trunk or a remote commit local trunk is an ancestor of, so it descends from local trunk in every non-diverged case
- [x] When local `<diff-base>` is strictly behind `origin/<diff-base>`, the worktree starts from `origin/<diff-base>` (verification run, local-behind fixture).
- [x] When no local `<diff-base>` branch exists, the worktree starts from `origin/<diff-base>` (verification run, no-local-branch fixture). Under `Feature branches: no`, Land the plan on the trunk step 5 then holds the plan commit, as today (planner's call).
- [x] The `story.md` copy from the main checkout happens only when `story.md` isn't committed at the worktree's start point. A committed copy wins over a newer uncommitted one in the main checkout, as today (verifier review; planner's call).
- [x] Under `Feature branches: yes`, when the worktree starts from a local `<diff-base>` ahead of `origin/<diff-base>`, the plan presentation states in one line how many unpushed trunk commits the new branch starts on, counted with `git rev-list --count origin/<diff-base>..HEAD`, run in the worktree. The line is shown only under `Feature branches: yes` (verification run, feature-branch local-ahead fixture)
**Files:** coding-agent/commands/plan.md
**Needs Architect:** no

**Fixtures** (planner's call; each is a throwaway repo with a bare `origin`, built per the `skill-testing` skill):
- trunk-only local-ahead: `Feature branches: no`, local `main` 3 commits ahead of `origin/main`, `plan.md` on local `main` showing Slice 1 done
- feature-branch local-ahead: `Feature branches: yes`, local `main` 2 commits ahead of `origin/main`
- local-behind: `Feature branches: no`, local `main` 2 commits behind `origin/main`, nothing unpushed
- no-local-branch: `Feature branches: no`, only the `origin/main` remote-tracking ref
- diverged: `Feature branches: no`, local `main` 2 commits ahead of and 1 behind `origin/main`

### Slice 2: Diverged trunk stops before planning
**Scope:** In the Background worktree step's Tracked branch, after the fetch and before any worktree or `plan-<slug>` branch is created, when local `<diff-base>` and `origin/<diff-base>` each hold commits the other lacks, `/plan` tells the developer and ends the run (planner's call). It changes no local branch or commit. The fetch's update to `origin/<diff-base>` is allowed (planner's call). The check applies under both `Feature branches:` settings, and the Untracked branch, which creates no worktree, is unchanged. The other start-point cases stay as Slice 1 left them.
**Status:** ✅ done
**Commit:** 39c0dce
**Acceptance Criteria:**
- [x] Baseline run before the edit, per the `skill-testing` skill, in the diverged fixture. The record shows where the worktree starts and whether the developer hears about the divergence before the planner runs.
- [x] When local and remote `<diff-base>` have diverged, `/plan` stops before invoking the planner and tells the developer in one message that the trunk has diverged, with the ahead and behind counts, and that reconciling it is theirs, after which they rerun `/plan` (verification run, diverged fixture)
- [x] After that stop, local `<diff-base>` points at the same commit as before the run, and the run created no `plan-<slug>` worktree or branch. One left by an earlier run is left alone (verification run, diverged fixture; planner's call).
**Files:** coding-agent/commands/plan.md
**Needs Architect:** no

## Review Focus

- No local `<diff-base>` branch exists, only the remote-tracking ref, so a comparison against the local branch fails where today's step succeeds: covered: Slice 1
- Under `Feature branches: yes`, a new feature branch started from a local trunk ahead of the remote carries the unpushed trunk commits into its PR: covered: Slice 1
- Local and remote trunk diverged, and starting from either one would lose the other's commits from the plan or the landing: covered: Slice 2
- `git fetch origin <diff-base>` fails (offline, or no `origin` remote), and the step goes on from a stale or missing remote ref: out of scope: pre-existing
- The developer commits to local trunk while the background plan runs, so Land the plan on the trunk step 3's fast-forward is refused and step 5 leaves the plan commit waiting: out of scope: pre-existing
- Under `Feature branches: yes`, a background replan's worktree starts from the trunk, while the plan being replanned lives on the feature branch, so the planner reads a stale or missing `plan.md`: out of scope: pre-existing

## Walkthrough Checklist

### Confirmed by test runs

- A background replan with unpushed trunk commits reads the `plan.md` committed on local trunk and shows finished slices as done (Slice 1: verification run, trunk-only local-ahead fixture)
- Under `Feature branches: no` with unpushed trunk commits, the approved plan fast-forwards onto local trunk (Slice 1: verification run, trunk-only local-ahead fixture)
- A local trunk behind the remote with nothing unpushed gets a worktree from the remote's latest commit (Slice 1: verification run, local-behind fixture)
- With no local diff-base branch, the worktree starts from the remote (Slice 1: verification run, no-local-branch fixture)
- The `story.md` copy runs only when the start point lacks it (Slice 1: verifier review)
- Under `Feature branches: yes`, the presentation names the unpushed trunk commits the new branch starts on (Slice 1: verification run, feature-branch local-ahead fixture)
- A diverged trunk stops `/plan` before the planner runs, names the ahead and behind counts, and leaves local trunk and every local commit in place (Slice 2: verification run, diverged fixture)

### Worth watching in next real use

- A real background `/plan` replan, run while local `main` holds unpushed commits, lands `Plan <slug>` on local `main` without recreating the worktree by hand
- A real background `/plan` on a diverged trunk stops before the planner and leaves no `plan-<slug>` worktree or branch behind
