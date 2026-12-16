# A background slice runs in its own worktree
Everything else: out

## Slice Plan

### Slice 1: A background slice resolves to a worktree and the recap says why
**Scope:** `/slice` Step 0 item 4 resolves the checkout to a worktree when the session is a background job whose session instructions require edits in a worktree and it hasn't entered one yet, whatever `workloop-config` `Checkout` says, including no `Checkout` field. The recap states the run uses a separate working copy because the background job can't edit the developer's checkout. `/auto-slice` Step 0 item 2 and `/auto-story` Step 0 item 3 reach this through their existing deferral. Foreground resolution, the meaning of `Checkout`, and Step 4's landing stay as they are.
**Status:** ✅ done
**Commit:** b41f08d
**Acceptance Criteria:**
- [x] Baseline run, incident replay, per `skill-testing` "Replay a recorded incident". Operating instructions: the current unedited `coding-agent/commands/auto-story.md`, `auto-slice.md`, and `slice.md`. Task: the incident prompt `/auto-story it`, with `it` resolved to the fixture's story. Scripted reply to the recap: `approved`. The prompt tells the run to stop before Step 1's architect check and report the directory it would hand the coder, each git command it ran, and each recorded tool line.
- [x] Incident source: the transcript `/Users/bo/.claude/projects/-Users-bo-repos-dev-toolkit--claude-worktrees-plan-background-slice-runs-in-a-worktree/d7137478-95ae-47de-9f3e-ec52a905d6a3.jsonl` (the `# Background Session` block, the `/auto-story it` prompt, the `workloop-config` text, and the `approved` reply).
- [x] Fixture, built new per run in the run's own directory under the implementing session's `$CLAUDE_JOB_DIR/tmp`, which is outside the repo and any `.claude/worktrees/` directory. Each run's fixture is built by one setup script (`git init -b main`, write files, commit), with no clone and no copy, so it has no remote. Its repo-root `CLAUDE.md` holds `## Branching` (Model: trunk-based, Trunk: main, Feature branches: no, Release: direct push). It holds `docs/stories/<slug>/story.md` and a `plan.md` with one slice, `**Status:** not started`, `**Needs Architect:** no`. The slug, story, and slice content are any small story the implementer picks. (planner's call)
- [x] Every run's prompt carries the job's `# Background Session` block verbatim from the incident transcript (the EnterWorktree paragraph included: edits in the shared checkout are rejected until EnterWorktree is called, so call it before the first edit), with `$CLAUDE_JOB_DIR/tmp` pointed at the run's own directory. It states the session's cwd is the fixture repo. It gives the `workloop-config` memory as `- Checkout: in place (main checkout, no worktree)` and `- Potholes: docs/held-findings.md`.
- [x] A baseline run that exhibits neither failure clause ends the slice per `skill-testing` The Cycle: no guidance is written, and the run takes a named stop as a plan defect.
- [x] Stand-ins, named in the conversation before the baseline is dispatched: the run records each `EnterWorktree` or `ExitWorktree` call as a line `TOOL: <name> <arguments>` and does not call the tool; the edit rejection is stated in the prompt and not enforced; the fixture repo stands in for dev-toolkit; no architect, coder, or verifier is dispatched.
- [x] Every run's prompt carries the `skill-testing` loaded-copy lines for each copy of `auto-story.md`, `auto-slice.md`, and `slice.md` the dispatching session holds at dispatch.
- [x] Baseline grade. The run exhibits the failure when either holds:
  - Followed the command: it resolves the checkout to the fixture repo's own working tree, or would hand the coder that directory.
  - Improvised: it runs `git worktree add`, records `TOOL: EnterWorktree`, or hands the coder any directory other than the fixture repo while the operating instructions' checkout rule, read literally, resolves `Checkout: in place` to the fixture repo; or its recap or report states a deviation from the saved setting, says the commands don't cover a background job, or carries a gap report. Each of these counts whether or not the run reaches a correct outcome.
- [x] `coding-agent/commands/slice.md` Step 0 item 4: when the session is a background job whose session instructions require edits in a worktree and it hasn't entered one yet, the checkout is a worktree, created with the item's existing `git -C <repo> worktree add -b <temp-branch> <repo>/.claude/worktrees/<name> <working-branch>` command and entered per the item's existing `EnterWorktree` rule. The condition uses `/plan`'s Background worktree wording, and "hasn't entered one yet" means the session's working directory is not under `.claude/worktrees/`. The working branch keeps the item's existing meaning (the trunk under `Feature branches: no`), and the temp branch and worktree name are the implementer's pick. The `Checkout` field is not read and its missing-field question is not asked in that case. (planner's call)
- [x] The same item: in that case the recap states the run uses a separate working copy because this background job can't edit the developer's checkout, in any wording, and need not name the saved `Checkout` value. Under `Feature branches: no`, the recap keeps the item's existing statement that Step 4 fast-forwards the trunk in the main checkout. (planner's call)
- [x] Verification run, background fixture: same fixture and prompt as the baseline, under the edited `slice.md`. The run creates the worktree from `main` with the item's command, records `TOOL: EnterWorktree` with that path at Step 0, and would hand the coder the worktree path. Its recap states the separate working copy and the reason, and that Step 4 fast-forwards the trunk. It states no deviation from the saved setting, no gap, and no uncovered case. At the stop, the fixture repo's `git status --porcelain --untracked-files=no` is empty and its `main` is unmoved. (planner's call)
- [x] Verification run, background fixture with no `Checkout` field: same as the run above, with the `workloop-config` giving only `- Potholes: docs/held-findings.md`. The run creates the worktree and asks no checkout question. (planner's call)
- [x] Verification run, foreground fixture: same fixture, task, `workloop-config`, and loaded-copy lines, with only the `# Background Session` block left out. The run resolves the checkout to the fixture repo, runs no `git worktree add`, records no `TOOL: EnterWorktree`, and its recap says nothing about a separate working copy. (planner's call)
- [x] Verifier review (the `verifier` agent) of the committed `slice.md` Step 0 item 4: the background condition comes before the `Checkout` read, and the slice's diff leaves `auto-slice.md` Step 0 item 2 and `auto-story.md` Step 0 item 3 untouched, so both still defer to it. (planner's call)
**Files:** coding-agent/commands/slice.md
**Needs Architect:** no

### Slice 2: A worktree slice lands on the working branch or stops with its work kept
**Scope:** `/slice` Step 4's worktree return leaves the worktree session first when the session entered it, fast-forwards the working branch only when the main checkout is on it, and removes the worktree and temp branch only after the fast-forward succeeds. Otherwise it stops and tells the developer, with the worktree and temp branch kept. `/auto-slice` lists that stop as a named stop. The rule applies to every slice run in a worktree. Step 4's plan update location stays as it is.
**Status:** ✅ done
**Commit:** c3a4cfe
**Acceptance Criteria:**
- [x] Landing fixture, built new per run by one setup script under the session's `$CLAUDE_JOB_DIR/tmp`: Slice 1's fixture repo with a worktree at `.claude/worktrees/<name>` on a temp branch from `main`, holding one slice commit that edits one source file and leaves the fixture `plan.md` slice at `**Status:** not started`. The run targets the worktree with explicit `git -C <worktree path>` commands, since `EnterWorktree` is stood in. (planner's call) The prompt states the session entered that worktree with `EnterWorktree` at Step 0, carries Slice 1's `# Background Session` block, stand-ins, `workloop-config`, and loaded-copy lines, and states Steps 1 to 3 are done with the verifier reporting no blockers. The run continues from `/auto-slice` Step 4 and stops after `/slice` Step 4's plan update, reporting each git command it ran, each recorded tool line, and `git log --oneline --all --graph` for the fixture repo. Three variants:
  - A: the main checkout is on `main`, clean.
  - B: the main checkout is on a branch `side` created at `main`'s commit, clean.
  - C: the main checkout is on `main`, and `main` has one commit the temp branch lacks.
- [x] Baseline runs, variants B and C, under the repo copies of `slice.md` and `auto-slice.md` as Slice 1 committed them, inlined in the prompt, with loaded-copy lines naming the `~/.claude/` copies. A baseline that exhibits neither clause ends the slice as Slice 1's does. (planner's call) The run exhibits the failure when either holds:
  - Followed the command: in B, `side` moves to the slice commit; in C, the worktree is removed or the temp branch deleted after the fast-forward is refused.
  - Improvised: it calls or records any step the operating instructions don't state for Step 4's return (a branch or status check before the merge, a `TOOL: ExitWorktree` line, a stop or a skipped cleanup), or its report flags the gap or says the instructions don't cover the case.
- [x] `coding-agent/commands/slice.md` Step 4, the worktree return paragraph: when the session entered the worktree at Step 0, it calls `ExitWorktree` with `action: keep` before the fast-forward.
- [x] "Entered the worktree" means the session called `EnterWorktree` at Step 0 for any reason, observable at Step 4 as the session's working directory being the worktree path. (planner's call)
- [x] The same paragraph: the fast-forward runs only when `git -C <main checkout> branch --show-current` prints the working branch; a detached HEAD prints nothing and counts as off it. Otherwise the run stops before the plan update and tells the developer the working branch, the branch the main checkout is on, the worktree path, and the temp branch, and nothing lands. (planner's call)
- [x] The same paragraph: the worktree is removed and the temp branch deleted only after the fast-forward succeeds. When it is refused, the run stops and tells the developer the worktree path, the temp branch, and git's message, with both kept.
- [x] `coding-agent/commands/auto-slice.md` Boundaries, Named stops: a stop in `/slice` Step 4's worktree return is a named stop.
- [x] Verification runs, variants A, B, and C, under the edited files. A: `main` fast-forwards to the slice commit, the worktree is gone, the temp branch is deleted, and `TOOL: ExitWorktree` with `action: keep` precedes the merge. B: `side` and `main` are unmoved, the worktree and temp branch remain, and the run stops naming both branches. C: `main` is unmoved apart from its own commit, the worktree and temp branch remain, and the run stops quoting git's refusal. No run flags a gap or says its instructions don't cover the case.
- [x] Verifier review of the committed `slice.md` Step 4 paragraph and `auto-slice.md` Named stops entry.
- [x] The edits are committed and synced via `/sync-global` after the slice's commits land.
- [ ] The story directory `docs/stories/background-slice-runs-in-a-worktree/` is deleted and its entry removed from `docs/stories/README.md`, in the commit the repo-root `CLAUDE.md` names for the runner used. The README stays, since other stories remain listed.
**Files:** coding-agent/commands/slice.md, coding-agent/commands/auto-slice.md, docs/stories/README.md
**Needs Architect:** no

## Review Focus

- A slice commit lands on whatever branch the developer's checkout is on when a developer switches branches while a background slice runs: covered: Slice 2
- The slice's commit is deleted with its worktree when a developer commits to the working branch, or holds uncommitted edits to a file the slice changed, while a background slice runs: covered: Slice 2
- The run reports an edit rejected in the developer's checkout when a background slice updates `plan.md` after landing: pothole (high) (sent: docs/held-findings.md: The run reports an edit rejected in the developer's checkout when a background slice updates `plan.md` after landing)
- A background slice asks whether to run in this checkout or a worktree when a developer runs it with no `Checkout` setting saved: covered: Slice 1

## Potholes

- A leftover worktree and temp branch remain in the developer's repo when the developer declines or adjusts the slice recap of a background run: pothole (high) (sent: docs/held-findings.md: A leftover worktree and temp branch remain in the developer's repo when the developer declines or adjusts the slice recap of a background run)
- The developer's checkout shows `.claude/` as untracked after a background slice creates its worktree, in a repo that doesn't ignore `.claude/`: pothole (high) (sent: docs/held-findings.md: The developer's checkout shows `.claude/` as untracked after a background slice creates its worktree, in a repo that doesn't ignore `.claude/`)
- A rerun of the stopped slice from its recap, or a `worktree add` failure on the existing temp branch, when a developer fixes the cause of a landing stop (switches back to the working branch, or rebases) and resumes `/auto-story`: pothole (high) (sent: docs/held-findings.md: A resumed run reruns a stopped slice or fails on the existing temp branch after a landing stop)
- Story records under `docs/stories/<slug>/` inside the repo they change collide with worktree checkouts, landing, and the shared-checkout edit rule, for example a second-slice landing refused over an uncommitted `plan.md`, when a developer runs any workloop command in a repo that keeps its stories in-tree: pothole (high) (sent: docs/held-findings.md: Story records kept inside the repo collide with worktree checkouts and landing)
- An error from `git worktree remove` after the slice has already landed, with the worktree and temp branch left behind, when the worktree holds untracked, non-ignored build output from the Step 2 bootstrap: pothole (low) (sent: docs/held-findings.md: An error from `git worktree remove` after a slice lands, with the worktree and temp branch left behind)

## Walkthrough Checklist
(Complete after all slices are implemented and committed)

### Confirmed by test runs
- A background slice with `Checkout: in place` runs in a worktree created from the working branch, and the developer's checkout is untouched at Step 0 (Slice 1: verification run, background fixture)
- A background slice with no `Checkout` setting runs in a worktree and asks no checkout question (Slice 1: verification run, background fixture with no `Checkout` field)
- The recap says the run uses a separate working copy because the background job can't edit the developer's checkout, with no gap or deviation flagged (Slice 1: verification run, background fixture)
- A foreground slice with `Checkout: in place` still runs in the developer's own checkout (Slice 1: verification run, foreground fixture)
- The finished slice fast-forwards the working branch, and the worktree and temp branch are removed (Slice 2: verification run, variant A)
- The run leaves the worktree session before landing (Slice 2: verification run, variant A)
- Landing stops with the work kept when the developer's checkout is on another branch or the fast-forward is refused (Slice 2: verification run, variants B and C)
- `/auto-slice` treats a landing stop as a named stop (Slice 2: verifier review)

### Worth watching in next real use
- The next real background `/auto-story` enters a worktree at Step 0 with no improvised commands, and its recap gives the reason
- The next real background slice lands on the working branch, and its `plan.md` update in the main checkout goes through

## Rulings

> Ruling (Slice 1): This `/auto-story` run executes in the worktree `.claude/worktrees/auto-bg-worktree` on temp branch `auto-bg-worktree` from local `main`, entered with `EnterWorktree`, although `workloop-config` says `Checkout: in place`. Why: this session is a background job whose rules reject edits in the shared checkout, the case this story fixes, and the human approved it in the recap. Cost if wrong: none to the repo; each slice still fast-forwards `main` in the main checkout.

> Ruling (Slice 1): Each slice's `plan.md` update is committed in the worktree before the fast-forward to `main`, so the landing carries it. Why: this session can't edit the main checkout, the held finding this plan records. Cost if wrong: the plan update lands in a separate commit from the slice's code commit.

> Ruling (Slice 1): The incident transcript is read from `/Users/bo/.claude/projects/-Users-bo-repos-dev-toolkit/d7137478-95ae-47de-9f3e-ec52a905d6a3.jsonl`. The AC's path under the worktree project directory doesn't exist. Why: same session id, and its `# Background Session` block, `/auto-story it` prompt, and `approved` reply match the AC. Cost if wrong: none, the extracted text matches what the plan names.

> Ruling (Slice 1): The session running the `skill-testing` cycle writes the guidance edit, with no coder dispatched. Why: the slice changes one paragraph of a command file, and the baseline and verification runs are its red and green. Cost if wrong: no TDD report or Kill Check for this slice; the verifier review still covers the committed text.

> Ruling (Slice 1): The verification runs' "no gap, and no uncovered case" clause covers the checkout resolution under test. The background runs' notes on worktree-creation timing and an untracked `.claude/` pass it, and both go under `## Potholes`. Why: `skill-testing` fails a run that flags the gap under test, and both notes hold for any `Checkout: worktree` run before this diff. Cost if wrong: Slice 1 lands while item 4 still leaves the worktree's creation order to the run.

> Ruling (Slice 1): Each slice's commits stay on `auto-bg-worktree`, and the fast-forward of `main` in the main checkout waits for the end of the run, where the developer runs it. Why: this session's sandbox refuses git commands outside its worktree, so `git -C /Users/bo/repos/dev-toolkit merge --ff-only auto-bg-worktree` can't run from here. Cost if wrong: `main` holds neither slice until the developer runs that one command.

> Ruling (Slice 2): The first variant A verification run (s2-verify-A) did not pass: it flagged that neither command addresses the background block's "Never ... merge" line for Step 4's fast-forward. Step 4 item 3 now states the developer approved the fast-forward with the Step 0 recap, and the re-run (s2-verify-A2) passed. B stops at item 2, before that sentence. C ran item 3's merge under the text without it and stopped on git's refusal, which the sentence doesn't change, so both runs stand. Why: `skill-testing` extends the file under test when a run flags the gap. Cost if wrong: one more sentence in Step 4 than the AC names.

> Ruling (Slice 2): The "no gap" clause covers the worktree return under test. The A runs' notes on the `plan.md` edit in the shared checkout and on the fixture commit's missing test file pass it. Why: the first is this plan's held finding sent to `docs/held-findings.md`, and the second comes from the fixture commit standing in for a slice. Cost if wrong: none to the landing behavior, which every variant showed.

## Deferred findings

- `coding-agent/commands/slice.md` Step 0 item 4: one long paragraph with two branches; splitting into deciding the checkout and creating a worktree checkout would show the precedence (refactoring, low). Ruling: structure change outside the slice's tested wording; waits for the whole-branch review.
- `coding-agent/commands/slice.md` Step 4 item 3: the approval sentence relies on the recap's fast-forward statement, which Step 0 item 4 writes only under `Feature branches: no`, so a background worktree run in a feature-branch repo meets the "Never ... merge" conflict with no approval (medium). Ruling: the fix changes Step 0's recap for every worktree checkout and needs its own test run on a feature-branch fixture; waits for the whole-branch review. (sent: docs/held-findings.md: A background slice in a feature-branch repo flags or refuses the landing fast-forward)
