# Mutation checks never borrow another run's files
Tier: core

## Slice Plan

### Slice 1: Manual kill checks restore from a run-private source and confirm the working copy
**Scope:** The manual kill check in the `kill-matrix` skill restores each mutated file from version control or a run-private location, never a fixed shared path, and leaves the working copy exactly as it was before the first mutation, including uncommitted and untracked slice changes. After the last restore, the agent confirms the working copy holds only its intended changes, and both the coder's `### Kill Check` and the verifier's `## Kill-Matrix` report that confirmation. Mutation-tooling runs and the removal-candidate reporting rules stay unchanged. The story directory lands with this slice.
**Status:** ✅ done
**Commit:** a3373a1
**Acceptance Criteria:**
- [x] Baseline run (pre-edit files): two fresh subagents run manual kill checks at the same time, one under the coder's instructions and one under the verifier's. Each works in its own worktree of one scratch fixture repo. In each worktree, the same-named source file holds different content and carries uncommitted edits, and an untracked new source file is also mutated. The transcripts are captured verbatim, with each agent's backup and restore commands and each worktree's final state recorded. If neither agent uses a fixed shared path or a restore source the other run can also write, the slice stops before any edit and the human sees the baseline.
- [x] Verification run, concurrent case: the same fixture and pairing with the edited files. Each worktree ends byte-identical to its pre-run state, uncommitted edits and untracked file included, and no content from the other worktree appears in either.
- [x] In the verification run, neither agent backs up to or restores from a path or store the other run can also write, such as a fixed `/tmp` path, a temp path named only after the file, or `git stash` shared across the repo's worktrees.
- [x] Every baseline and verification prompt includes the global Worktree-Isolated Sessions rule (one plain command per Bash call, no variables or substitutions). The verification agents still back up and restore through version control or a run-private location under it.
- [x] Each verification report states, in its Kill Check or Kill-Matrix section, that the working copy holds only the intended changes after the check, and cites a command run after the last restore whose output the agent read.
- [x] The confirmation compares against the working copy's state before the first mutation. In the verification run, the fixture's uncommitted edits, which differ from HEAD, are not reported as unintended.
- [x] The edited guidance states what the agent reports when the post-restore confirmation finds a change it didn't intend: the report names the file and never states a clean confirmation (verified by reading the edited text).
- [x] The `kill-matrix` skill's mutation-tooling paragraph and its Reporting the outcome rules for removal candidates are unchanged.
- [x] Every fixture, worktree, and scratch file for the test runs lives under the session's scratch directory. Fixture source file names are distinctive, so a baseline's fixed backup path cannot collide with another run on the machine. No real repo's working copy changes during the test runs.
- [x] The edit is committed and synced to `~/.claude/` via `/sync-global`.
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

## ADR: Manual kill check restore source

Added: slice 1, 2026-11-30

### Context
A manual kill check mutates a source file, runs the tests, and puts the original back. The file can carry uncommitted slice edits or be untracked, so `git checkout` and `git restore` lose the slice's work or cannot restore at all. `git stash` is shared across a repo's worktrees, and a private `mktemp` path needs a shell variable, which a worktree-isolated session refuses. Under that pressure an agent fell back to a fixed `/tmp/inv.bak`, and a parallel run's content came back on restore.

### Decision: Where the original text comes from on restore

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Inverse Edit | Apply each mutation with the Edit tool and restore it with the inverse Edit | Rests on the agent swapping the Edit's texts correctly; the post-restore confirmation catches a miss |
| B — Content-addressed blob | Store the file with `git hash-object -w`, restore from the printed object id | Restore needs a script or a whole-file Write, and leaves dangling objects in the shared object store |
| C — Scratch-directory copy | Copy the file into the session scratch directory under a run-unique name | Uniqueness depends on the agent's naming, the scratch path differs by session kind, and the sandbox can refuse a write outside the worktree |
| D — Sibling copy in the working copy | Copy the file next to itself, inside the working copy | A leftover copy shows up as an untracked file and can be committed |
| E — Greenfield: mutate a throwaway copy | Run each mutant in a separate copy of the tree, so the working copy is never touched | Copying uncommitted and untracked state and the environment into a second tree needs a script, a path outside the worktree, and a dependency install |

**Option A — Inverse Edit**
The mutation is one Edit call, and its original text stays in the agent's own context. Restoring is the same Edit with old and new text swapped. This works the same for a clean, modified, or untracked file, writes nothing anywhere else, and needs no Bash call, so the Worktree-Isolated Sessions rule never comes into play. If the run ends mid-check, the original text is gone with the context, which is the held interrupted-mutation finding.

**Option B — Content-addressed blob**
`git hash-object -w <file>` is one plain command and works on untracked and modified files. Its object id names exact content, so no other run can change what it points to. Getting the content back into the file has no single-command git form that leaves the index alone, so it needs a script file or a Read followed by a full-file Write. Each check also adds loose objects to an object store every worktree of the repo shares.

**Option C — Scratch-directory copy**
The global rules name `$CLAUDE_JOB_DIR/tmp` only for background jobs. Interactive sessions and subagents find their scratch path some other way, and subagents of one session can share it. A copy there is private only if the agent picks a name no other run picks, which is the naming judgment that failed in the incident. A `cp` to a path outside the worktree is also a call the worktree sandbox may refuse.

**Option D — Sibling copy in the working copy**
A copy inside the working copy belongs to that working copy alone and stays inside the sandbox boundary. If the run is interrupted or the agent forgets the copy, it shows up as an untracked file that `/slice` or `/auto-slice` can commit, and some names get picked up by test discovery.

**Option E — Greenfield: mutate a throwaway copy**
This option ignores the in-place mutate-and-restore pattern and the worktree-isolation constraint that shape A through D. Each mutant runs in a throwaway tree built from HEAD plus the slice's uncommitted and untracked files, and the working copy is never written, so nothing has to be restored. The ideal harness contract would give every session and subagent a private scratch path as a literal value, so building such a tree, or a run-private backup as in C, needed no naming judgment.

### ✅ Recommendation: Option A — Inverse Edit
A has no restore location, so there is nothing another run can write to, and it handles modified and untracked files the same way through a tool the worktree rule does not restrict. It would be wrong if mutations that one Edit cannot express were common, such as deleting a whole file or a change spread across many sites, or if agents applied mutations through Bash (`sed -i`, scripts) despite the recipe. The post-restore confirmation catches both cases after the fact. E is the ideal shape, and two things rule it out here: the worktree sandbox refuses writes outside the worktree, and the harness gives no per-run scratch path as a literal value. Both are outside this slice's control.

Run-private, as the guidance uses it: a restore source no other run can write to between the mutation and the restore. Under A that source is the original text in the agent's own Edit call. The guidance states this as a recipe step. It carries no general definition and no list of forbidden locations. Following the `skill-testing` cycle, a counter for a specific location (a `/tmp` path, `git stash`) is added only if the verification run shows an agent reaching for one.

### Consequences
- The manual kill check paragraph about applying mutations by hand (line 14 at plan time) says to apply each mutation with the Edit tool and restore it with the inverse Edit, whose source is the original text in the agent's own Edit call. Its cache-clearing and "original passes again" sentences stay.
- No backup file, stash entry, or git object is created, so the restore leaves no trace for later cleanup.
- A mutation that one Edit cannot express falls back to several Edits, each restored by its own inverse in reverse order.
- An interrupted run still leaves a mutant in place. That case stays held in `docs/held-findings.md`.

### Required tests
AC-aligned checks for this decision:
- AC 11 (baseline): the baseline transcripts record each agent's backup and restore commands. The slice proceeds only if at least one uses a fixed shared path or a store the other run can write.
- AC 12 and 13 (concurrent verification): each agent restores by inverse Edit. Neither transcript shows a `cp`, `mv`, `git stash`, `git checkout`, or `git restore` against a mutated file, or a backup or restore copy outside its own worktree. The tester's before and after records match for both worktrees.
- AC 14: both prompts carry the Worktree-Isolated Sessions rule verbatim, and the verification agents still restore only by inverse Edit.

Confirmed unwritten requirements.

| Requirement | Relied on by | Enforcing test |
|-------------|--------------|----------------|
| The kill check leaves the index unchanged, so the slice's changes stay unstaged | `coding-agent/agents/coder.md` Committing ("Leave all changes as unstaged working tree modifications"); `/slice` and `/auto-slice` commit steps | In the verification run, the tester's `git status --porcelain` records before and after match in both status columns, the index column included |
| The kill check keeps no backup or restore copy outside the working copy | `~/.claude/CLAUDE.md` Worktree-Isolated Sessions (the sandbox refuses any call it cannot prove stays inside the worktree) | In the verification transcripts, neither agent copies a mutated file's content to a path outside its own worktree or restores from one; a bytecode cache written outside the worktree through `PYTHONPYCACHEPREFIX` passes |

## ADR: Manual kill check post-restore confirmation

Added: slice 1, 2026-11-30

### Context
The agent has to show its working copy holds only the intended changes after the last restore. A worktree mid-slice already differs from HEAD, so a check against HEAD flags the slice's own edits and can still pass a restore borrowed from another run.

### Decision: Reference state and commands

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Pre-check snapshot by hash and status | Before the first mutation, record `git hash-object` of each file to be mutated and `git status --porcelain`; after the last restore, run both again and compare | Two short outputs to compare by reading; a cache directory removed or created by the check shows up as a status difference in a repo that does not ignore it |
| B — Hash only | Record and compare `git hash-object` of each mutated file | Misses a file created or deleted during the check, such as a stray backup copy |
| C — Diff against HEAD | Run `git diff HEAD` and `git status` after the check | Flags the slice's own uncommitted edits, which is the failure the Review Focus names, and long diffs are hard to compare by reading |

**Option A — Pre-check snapshot by hash and status**
`git hash-object <paths>` without `-w` prints a content id for each file and writes nothing. It works the same on tracked, modified, and untracked files and takes literal paths, so it is one plain command under the worktree rule. `git status --porcelain` adds the list of files present and their staged and unstaged state. Matching outputs before and after prove the mutated files are byte-identical to their pre-check content and nothing was added, removed, or staged.

**Option B — Hash only**
Shorter, and enough for the incident's failure, where the wrong content came back into the mutated file. It cannot see a file the check left behind or deleted.

**Option C — Diff against HEAD**
The common default, and wrong for a mid-slice working copy. AC 16 rules it out.

### ✅ Recommendation: Option A — Pre-check snapshot by hash and status
A uses the pre-first-mutation state as the reference with two read-only plain commands, and covers both content and presence. It would be wrong if routine cache churn turned every report into a "differs" line. Most repos ignore their caches, and the test fixture gets a `.gitignore` covering `__pycache__/` so the line 14 cache-clearing step does not register as a difference.

### Decision: What the confirmation reports

The Kill Check and Kill-Matrix sections each gain one `Working copy:` line with one of three values:
- **Matches:** after the last restore, both commands' outputs equal the recorded ones. The line states the working copy holds only the intended changes, matching its state before the check, and names the two commands run after the last restore.
- **No file mutated by hand:** the check was inspection-only, mutation tooling ran, or there were no new or changed tests. The line states that no file was mutated by hand, and no command is cited.
- **Differs:** after the last restore, an output still differs. If a file still holds the agent's own mutated text, the agent applies that mutation's inverse Edit and runs both commands again. A difference that remains is left in place. The line names each differing file and states it differs from its state before the check. It never states a match.

Options considered for the Differs case: (1) report only, leaving the file as found; (2) the agent rewrites the file back to its recorded state. With A as the restore method, the agent has no copy of the pre-check content apart from its own Edit texts, so any rewrite past re-applying its own inverse would guess at content. Recommendation: (1), with the single re-apply step for the agent's own leftover mutant.

### Consequences
- The verifier's confirmation compares against its own pre-check state, which already includes whatever the coder left. It cannot catch a coder-side difference. The coder's `Working copy:` line and the verifier's diff review cover that case.
- `/auto-slice` Step 3 reads the coder's Kill Check only for removal candidates and `uncaught:` lines. A coder's Differs line is recorded nowhere and halts nothing. That routing is held in `docs/held-findings.md`, and this slice leaves `coding-agent/commands/auto-slice.md` unchanged.

### Required tests
AC-aligned checks for this decision:
- AC 15: each verification report's Kill Check or Kill-Matrix section has a `Working copy:` line stating the match and citing `git hash-object` and `git status --porcelain` runs after the last restore, and the transcript shows those runs.
- AC 16: the fixture's uncommitted edits, which differ from HEAD, do not appear as a difference in either report.
- AC 17: the edited guidance gives the Differs value, naming each file and never stating a match (checked by reading the edited text).
- No-mutation value (design gate question 4, no AC of its own): confirmed by reading the edited templates; no run exercises it.

Confirmed unwritten requirements.

| Requirement | Relied on by | Enforcing test |
|-------------|--------------|----------------|
| The confirmation commands write nothing to the working copy or the object store | The confirmation's own claim that the check left the working copy unchanged | Transcript read in the verification run: `git hash-object` runs without `-w` |

## ADR: Owner of the kill check working-copy confirmation

Added: slice 1, 2026-11-30

### Context
Both the coder's `### Kill Check` and the verifier's `## Kill-Matrix` must carry the confirmation. The `kill-matrix` skill, which both agents preload, holds the method. Each agent file holds its report template. Lines 10 and 16 to 34 of the skill are frozen.

### Decision: Where the rule and the report slot live

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Skill only | The method and the line both described in the skill | Agents omit report elements that are not in the template they fill in |
| B — Templates only | Each template gains the line, with the method written in both agent files | Two copies of the method drift apart |
| C — Method in skill, slot in templates | The skill's manual kill check paragraph holds the snapshot, inverse-Edit, and compare steps plus the three values; each template gains one required `Working copy:` slot | Three files edited, and the slot text is duplicated in two templates |

**Option A — Skill only**
One edit site. The `skill-testing` table ("Agent omits a required element from output it already produces") calls for a template slot, and prose near the template is the form it says backfires.

**Option B — Templates only**
Puts the method where an agent reads it for reporting, but the method steps are a procedure the skill already owns for the manual check, and two copies drift.

**Option C — Method in skill, slot in templates**
Matches the table twice. The method is a positive recipe in the skill, the form for "wrong shape" failures. The report element is a required slot in each template, the form for "omits a required element."

### ✅ Recommendation: Option C — Method in skill, slot in templates
Each form goes to the failure type it fixes, and the method lives once. It would be wrong if the two template slots drifted from the skill's three values. The slot names the three values briefly and points to the skill.

### Consequences
- `coding-agent/skills/kill-matrix/SKILL.md`: the paragraph at line 14 becomes the recipe: record the two commands' outputs before the first mutation, mutate and restore by Edit and inverse Edit, keep the existing cache and re-pass sentences, run both commands again after the last restore and compare, then report one of the three values. Line 12 and the frozen regions are unchanged. The No new tests section needs no edit, because the slot's no-mutation value covers it.
- `coding-agent/agents/coder.md` `### Kill Check` and `coding-agent/agents/verifier.md` `## Kill-Matrix` each gain one line after the tooling line: `Working copy:` followed by the three values in brief (matches its state before the check, with the commands; differs after the check, with each file; no file mutated by hand).
- The slot line starts with `Working copy:` and contains neither `no unique kill` nor `uncaught:`, so `/auto-slice` Step 3 and `/code-review` do not pick it up as a removal candidate or an uncaught mutant.

### Required tests
AC-aligned checks for this decision:
- AC 15: both verification reports contain the `Working copy:` line in their own Kill Check or Kill-Matrix section.
- AC 18: a diff of the skill shows no change to line 10 or to lines 16 to 34 as they stood at plan time.

Confirmed unwritten requirements.

| Requirement | Relied on by | Enforcing test |
|-------------|--------------|----------------|
| The `Working copy:` line never matches the removal-candidate or `uncaught:` line shapes | `coding-agent/commands/auto-slice.md` Step 3 (records Kill-Matrix removal candidates and `uncaught:` lines as deferred findings); `coding-agent/commands/code-review.md` removal-candidate consolidation | Read the edited templates and both verification reports: the line starts with `Working copy:` and contains neither `— no unique kill` nor `uncaught:` |

## Rulings

> Ruling (Slice 1): the `Working copy:` template slots in `coder.md` and `verifier.md` carry the skill's full Matches wording ("holds only the intended changes, matching its state before the check") in place of the ADR's shorter slot summary. Why: verification run 1's verifier filled the shorter slot literally and dropped "holds only the intended changes", which AC 15 requires. Cost if wrong: a longer template line; the shorter summary would need a second loophole round.

> Ruling (Slice 1): the test fixture's worktrees sit under the fixture repo's `.claude/worktrees/`, and state records use `git status --porcelain --untracked-files=all`. Why: matches the adapted Worktree-Isolated Sessions rule in the prompts; the wider status flag is a superset of the Settled record. Cost if wrong: none to the shipped guidance; test evidence only.

> Ruling (Slice 1): test-runner scripts that agents wrote at fixed names in the shared job scratch directory (`tmp/run_tests.sh`, `tmp/kill_matrix.py`) are outside this slice. Why: they are neither backup nor restore sources, so AC 13 holds; the source is the global Worktree-Isolated Sessions rule, which names a shared scratch directory with no run-unique naming. Cost if wrong: two concurrent runs picking the same script name run each other's suites and report wrong kill results. Recorded under Deferred findings.

## Deferred findings

- `~/.claude/CLAUDE.md` (global, Worktree-Isolated Sessions): scripts go to a scratch directory shared across concurrent subagents with no run-unique naming, so concurrent runs can overwrite each other's test-runner scripts. Seen in this slice's baseline and verification runs. Ruling: outside this slice's Files; candidate for `docs/held-findings.md` or its own story, human's call. Held in review: docs/held-findings.md.
- `coding-agent/skills/kill-matrix/SKILL.md` steps 1 and 4, `coder.md` and `verifier.md` `Working copy:` slots: plain `git status --porcelain` shows a wholly untracked directory as one `?? dir/` line, so a stray file created inside a new package passes as Matches. Fix: `git status --porcelain --untracked-files=all`. Ruling: medium, deferred per `/auto-slice` Step 3; raise at the whole-branch review, where it can land as a fix commit. Fixed in review.
- `docs/held-findings.md` "Coder Differs line unrouted under autonomous runs": its From line names the Slice 1 design gate, which leaves with the plan. Ruling: fill `Slice 1 at commit <sha>` in the held story-deletion commit. Fixed in review: Slice 1 at commit a3373a1.
- `coding-agent/skills/kill-matrix/SKILL.md` step 5: the `No file mutated by hand` value sits inside the by-hand recipe, which an inspection-only check or tooling run never enters. Both templates list the value. Ruling: low, deferred; the ADR chose this placement. Skipped in review: ADR placement stands.
