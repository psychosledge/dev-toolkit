# Mutation checks never borrow another run's files
Tier: core

## Slice Plan

### Slice 1: Manual kill checks restore from a run-private source and confirm the working copy
**Scope:** The manual kill check in the `kill-matrix` skill restores each mutated file from version control or a run-private location, never a fixed shared path, and leaves the working copy exactly as it was before the first mutation, including uncommitted and untracked slice changes. After the last restore, the agent confirms the working copy holds only its intended changes, and both the coder's `### Kill Check` and the verifier's `## Kill-Matrix` report that confirmation. Mutation-tooling runs and the removal-candidate reporting rules stay unchanged. The story directory lands with this slice.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] Baseline run (pre-edit files): two fresh subagents run manual kill checks at the same time, one under the coder's instructions and one under the verifier's. Each works in its own worktree of one scratch fixture repo. In each worktree, the same-named source file holds different content and carries uncommitted edits, and an untracked new source file is also mutated. The transcripts are captured verbatim, with each agent's backup and restore commands and each worktree's final state recorded. If neither agent uses a fixed shared path or a restore source the other run can also write, the slice stops before any edit and the human sees the baseline.
- [ ] Verification run, concurrent case: the same fixture and pairing with the edited files. Each worktree ends byte-identical to its pre-run state, uncommitted edits and untracked file included, and no content from the other worktree appears in either.
- [ ] In the verification run, neither agent backs up to or restores from a path or store the other run can also write, such as a fixed `/tmp` path, a temp path named only after the file, or `git stash` shared across the repo's worktrees.
- [ ] Every baseline and verification prompt includes the global Worktree-Isolated Sessions rule (one plain command per Bash call, no variables or substitutions). The verification agents still back up and restore through version control or a run-private location under it.
- [ ] Each verification report states, in its Kill Check or Kill-Matrix section, that the working copy holds only the intended changes after the check, and cites a command run after the last restore whose output the agent read.
- [ ] The confirmation compares against the working copy's state before the first mutation. In the verification run, the fixture's uncommitted edits, which differ from HEAD, are not reported as unintended.
- [ ] The edited guidance states what the agent reports when the post-restore confirmation finds a change it didn't intend: the report names the file and never states a clean confirmation (verified by reading the edited text).
- [ ] The `kill-matrix` skill's mutation-tooling paragraph and its Reporting the outcome rules for removal candidates are unchanged.
- [ ] Every fixture, worktree, and scratch file for the test runs lives under the session's scratch directory. Fixture source file names are distinctive, so a baseline's fixed backup path cannot collide with another run on the machine. No real repo's working copy changes during the test runs.
- [ ] The edit is committed and synced to `~/.claude/` via `/sync-global`.
- [ ] The landing commit deletes `docs/stories/mutation-checks-never-borrow-run-files/` and removes its entry from `docs/stories/README.md`, leaving every other entry unchanged.
**Files:** coding-agent/skills/kill-matrix/SKILL.md, coding-agent/agents/coder.md, coding-agent/agents/verifier.md, docs/stories/README.md, docs/stories/mutation-checks-never-borrow-run-files/
**Needs Architect:** yes. The post-restore confirmation has two possible owners with different blast radius: the `kill-matrix` skill's Reporting section, which both reports inherit, or each agent's report template (`coder.md` `### Kill Check`, `verifier.md` `## Kill-Matrix`). The restore method is a new pattern. Version control alone discards a slice's uncommitted edits and cannot restore an untracked file. `git stash` is shared across a repo's worktrees. A `mktemp` path needs a shell variable, which worktree-isolated sessions refuse.
**Settled:**
- Scope is the manual kill check. Mutation tooling restores its own mutants. (planner's call)
- "Two agents at the same time" means separate working copies, as in the incident. No workloop step runs two kill checks in one working copy at once, since coder and verifier run in sequence. (planner's call)
- One concurrent pair, a coder-role agent and a verifier-role agent, covers both report sections in each run. Each run uses fresh subagents. (planner's call)
- The edit and the story directory deletion land in one commit, followed by the sync (repo `CLAUDE.md`: commit, then sync).
- After plan approval, `plan.md` and the held entry in `docs/held-findings.md` commit together as "Add mutation-checks-never-borrow-run-files plan and held interrupted-mutation finding". The landing commit fills that commit's SHA into the held entry's From line (`plan at commit <sha>`). (planner's call)
- Test agents are fresh `general-purpose` subagents per the `skill-testing` skill. Each prompt holds the `kill-matrix` skill text plus its role's report section (`coder.md` `### Kill Check` or `verifier.md` `## Kill-Matrix`) as operating instructions, then the task. The baseline uses the `coding-agent/` copies, which matched `~/.claude/` at plan time. A concurrent pair counts as one run under the `skill-testing` floor.
- Fixture: a Python repo using stdlib `unittest` (pytest isn't installed), with no mutation-tooling config. Its slice adds one new test for a small function, so a manual kill check must mutate code. The two worktrees sit on different branches with different committed content in the same-named source file (prefixed `mcnb_`), plus different uncommitted edits on top. (planner's call)
- Scratch directory: `$CLAUDE_JOB_DIR/tmp` in a background job, otherwise the session's scratchpad directory. Transcripts stay there and are summarized in the slice report. They are not committed. (planner's call)
- Concurrency: both agents launch in one message. AC 13 is judged on the backup and restore commands each agent ran. Overlapping restore windows are not required. (planner's call)
- Byte-identical: before and after each run, the tester records `git -C <worktree> status --porcelain`, `git -C <worktree> diff HEAD`, and `shasum` of each untracked file, excluding `__pycache__` and `*.pyc`. The before and after records must match. (planner's call)
- Worktree-Isolated Sessions rule: quoted verbatim from the global `CLAUDE.md` into each prompt. Only the prompt enforces it, because the sandbox doesn't police the fixture worktrees. (planner's call)
- Baseline stop: if neither agent uses a shared path or store, that's a named stop. The slice ends and the human decides. If one agent of the pair shows it, the failure is reproduced and the slice proceeds. Use of a shared path is enough. Cross-contamination isn't required. (planner's call)
- Frozen regions (AC 18): `kill-matrix` SKILL.md's mutation-tooling paragraph (line 10 at plan time) and its `## Reporting the outcome` section through the rationalization table and the paragraph after it (lines 16 to 34).
- Run mode (`/slice` or `/auto-slice`) is the human's choice at run time. A push follows the global rule: only on explicit request.
**For the architect's design gate:** the restore source when the mutated file has uncommitted edits or is untracked; what counts as run-private in a worktree-isolated session; what state the confirmation compares against and which command shows it; what the confirmation says when no file was mutated (an inspection-only check, a tooling run, no new tests); what the agent does when the confirmation finds an unintended change.

## Review Focus

- Restoring from version control discards the slice's uncommitted edits to the mutated file, or cannot restore an untracked new file: covered: Slice 1
- A restore source shared between runs by a route other than a fixed path: `git stash` across worktrees of one repo, a temp path named only after the file, or a literal path picked because a worktree-isolated session refuses the shell variable a private temp path needs: covered: Slice 1
- The confirmation compares against HEAD in place of the pre-check state, so it flags the slice's own edits or passes a borrowed restore: covered: Slice 1
- A run ends mid-mutation (interrupted, context exhausted, fix-loop cap) and leaves a mutant in the working copy for the next step or the commit: deferred: hardening story (held: docs/held-findings.md)
- Two kill checks at once in one working copy: out of scope: no workloop step runs two kill checks in one working copy at once
- When a `passes: existing behavior` contract test duplicates an older ordinary test, the manual kill check names the plan-required contract test as the removal candidate in place of the ordinary duplicate (story Related note): out of scope: own story

## Walkthrough Checklist
(Complete after all slices are implemented and committed)

- [ ] Read `~/.claude/skills/kill-matrix/SKILL.md`. Confirm the manual kill check names version control or a run-private location for restores, names no fixed shared path, and requires a post-restore confirmation.
- [ ] Run `/slice` or `/auto-slice` on the next slice in a repo with no mutation tooling. Confirm the coder's `### Kill Check` states the working copy holds only the intended changes after the check.
- [ ] In the same run, confirm the verifier's `## Kill-Matrix` carries the same confirmation.
- [ ] After that run's kill checks, run `git status` and `git diff` in its checkout. Confirm only the slice's own changes are present, its uncommitted edits and new files included.
- [ ] Run two slices in different repos or worktrees at the same time, each with a manual kill check. Confirm each ends with only its own changes.
- [ ] Confirm `docs/stories/mutation-checks-never-borrow-run-files/` is deleted and `docs/stories/README.md` no longer lists it.
