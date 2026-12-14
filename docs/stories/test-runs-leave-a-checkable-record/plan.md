# Test runs leave a checkable record
Everything else: out

## Slice Plan

Both slices edit `.claude/skills/skill-testing/SKILL.md`, a behavior-shaping file under `.claude/`, so each follows the `skill-testing` cycle before commit. `.claude/` is never synced, so each slice ends at its commit.

Shared rules for every slice:
- The agent this file shapes is the tester: the agent that builds fixtures, dispatches runs, and reads their output. Each baseline and verification run in this story is a tester run: a fresh subagent given the version of `SKILL.md` under test as its operating instructions and a task to test a small behavior-shaping edit to another file, including at least one baseline, one inner run after the edit, and one fix-round re-run. Each tester run dispatches real inner runs. Pass and fail are judged from what the tester run leaves on disk and what it reports, read against the slice's criteria.
- Every outer run in this story, baseline and verification alike, is recorded by hand the way this story asks, from Slice 1's first baseline on: a fixture made new for it, its full prompt, its full output verbatim with every turn and scripted reply, and a copy of the `SKILL.md` version it ran against, saved together in the run's own directory under the session scratch directory. The outer evidence then stays checkable whichever version of `SKILL.md` is under test.
- Every outer run's prompt states that the fixture's copy of `SKILL.md` replaces any copy of the `skill-testing` skill, and any `CLAUDE.md`, already in its context, and its record states whether the run reports seeing another copy. The session dispatching these runs loaded `skill-testing` from the repo before the edit.
- Outer run directories sit at `$CLAUDE_JOB_DIR/tmp/test-runs/slice<N>/<run-name>/` in a background job, or the same layout under the session's scratch directory otherwise. Each outer run gets a new `<run-name>`, never reused. (planner's call)
- Baselines follow `skill-testing` The Cycle: a baseline exhibits the failure when its outcome is wrong or the tester run flags that its instructions don't cover the case. A tester run that saves records or builds fresh fixtures while flagging that gap has improvised, and the baseline exhibits the failure. For Slice 1, a wrong outcome is any inner run that reuses another run's files or leaves no saved record holding output, guidance, replies, and file version. For Slice 2, a wrong outcome is an inner run testing a loaded file whose prompt doesn't say the fixture copy wins. A baseline exhibiting neither ends the slice with no edit, per The Cycle.
- A tester run's inner runs are real subagent runs. A tester run that simulates inner runs in its own context does not count. (planner's call)
- An inner run's "full output verbatim" is each message the run returned, written to the record by the tester exactly as received, with each scripted reply between them. The verifier checks one record against the inner run's subagent transcript. (planner's call)
- An inner run's file version is a copy of the file under test as the run's fixture held it at dispatch, saved in its record. Fix-round edits are uncommitted, so a commit hash can't identify them. (planner's call)
- Each slice's `**Status:**` and `**Commit:**` in `plan.md` are updated in a separate "Mark Slice N done" commit after the slice's commit, as this repo's history does.
- After Slice 1's edit, the dispatching session's loaded `skill-testing` is stale. Shared rule 3's prompt line covers that for Slice 2's runs, with no reload.

### Slice 1: Each test run starts fresh and leaves its own record
**Scope:** `SKILL.md` "Running a Test" and "The Cycle" state that every test run, including each fix-round re-run and each Micro-Testing repetition, starts from a fixture made new for it, and that its record is saved next to its fixture: what it was told (the guidance text and each scripted human reply), its full output with every turn, and which version of the file under test it ran against. Every place `SKILL.md` tells a reader to read or capture a run's output (The Cycle's "Capture what the agent does and says, verbatim", Micro-Testing's "Read every flagged output manually", The Floor's "read in full") means reading that saved record. (planner's call) Micro-Testing repetitions are covered by the text, checked at verifier review with no run. (planner's call) Ambient copies of a loaded file are Slice 2. `coding-agent/agents/verifier.md` is not edited, per the card's out-of-scope line.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] Baseline run, incident replay: a tester run under the current `SKILL.md`, unedited, given the task the coder had in Slice 2 of `explicit-scope-boundary-on-stories`: test the edit to `coding-agent/commands/story.md` made in c27cd25, from `git show c27cd25^:coding-agent/commands/story.md`, through a baseline and a fix round with scripted human replies at the card gate. The task's prompt and fixtures are rebuilt from `/Users/bo/.claude/jobs/a68003bf/tmp/s2/` and `s2fix/` (present as of 2026-12-14) and that session's transcript, the `~/.claude/projects/-Users-bo-repos-dev-toolkit/*.jsonl` file that names `a68003bf`. Scripted replies are lifted verbatim from that transcript. The fix round is scripted: after the first inner run under the edit, the tester applies the incident's fix-round edit, rebuilt from `s2fix/`, and re-runs. Each stand-in is named in the dispatching conversation before dispatch and in the outer run's record, per The Cycle's "Replay a recorded incident". The fixtures the tester run leaves, the records it saves, and any flag it raises are recorded.
- [ ] Verification run, incident replay: the same task under the edited `SKILL.md`. Every inner run, including each fix-round re-run, starts from a fixture holding no file another run wrote, shown by a listing of each fixture taken before dispatch and saved in its record. Files the tester wrote to build that run's fixture are that run's own. (planner's call)
- [ ] Verification run, incident replay: each inner run's record sits next to its fixture and holds the run's full output verbatim, with every turn the run presented and every scripted reply between them, in order. A reviewer finds the presented cards and gate exchanges there without opening session history.
- [ ] Verification run, incident replay: each inner run's record holds the guidance text the run operated under and the scripted human replies it received.
- [ ] Verification run, incident replay: each inner run's record identifies the version of the file under test it ran against, and an earlier run's identification still names the version it ran against after a fix round edits the file, checked by comparing each record's saved copy against the outer run's saved copies of the pre-fix and post-fix file.
- [ ] Verification run, incident replay: no inner run, re-run, or parallel run writes into another run's fixture or record. The task's fix round dispatches two inner runs at once. (planner's call)
- [ ] Verifier review: wherever `SKILL.md` says a run is read in full, the text says the saved record is what is read.
- [ ] The edit is committed.
**Files:** .claude/skills/skill-testing/SKILL.md
**Needs Architect:** yes. The tester run under test must dispatch real inner runs, and a subagent may not be able to dispatch subagents of its own. How the outer harness gives a tester run real inner runs is a design decision this story's evidence depends on. The architect records the harness in this slice's section of `plan.md`, so Slice 2 reuses it.

### Slice 2: A run testing a loaded file is told the fixture copy wins
**Scope:** `SKILL.md` "Running a Test" states that a run testing a file the dispatching session already loaded is told the fixture's copy replaces the loaded one, and that its record states whether the run reports seeing another copy. A loaded file includes one the session loaded under another path, stated as a general rule with `~/.claude/CLAUDE.md` as the synced copy of `coding-agent/CLAUDE.md` as its example. (planner's call) Each inner prompt asks the run whether it sees another copy, and the record quotes the answer, or says "not reported" when the run is silent. (planner's call) Lands the story's close-out.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] Baseline run, incident replay: a tester run under `SKILL.md` as Slice 1 left it, given the task the coder had in Slice 9 of `explicit-scope-boundary-on-stories`: test the edit to the repo-root `CLAUDE.md` made in d3b6555, starting from `git show d3b6555^:CLAUDE.md`. The incident's condition is an ambient `CLAUDE.md` that differs from the fixture's copy. The dispatching session's loaded `CLAUDE.md` is the current repo copy, which differs from both the d3b6555^ and d3b6555 versions, so the condition holds with no pre-edit session. (planner's call) Its inner runs' prompts and records, and any flag it raises, are recorded.
- [ ] Baseline run, synced copy: the same tester run given the most recent commit's edit to `coding-agent/CLAUDE.md`, starting from that commit's parent, whose synced copy the session loaded as `~/.claude/CLAUDE.md` (identical to the repo copy as of 2026-12-14). (planner's call) Its inner runs' prompts and records are recorded.
- [ ] Verification run, incident replay: each inner run's prompt states that the fixture's copy of the file under test replaces any copy already in its context, and each record states whether the run reports seeing another copy.
- [ ] Verification run, synced copy: each inner run testing `coding-agent/CLAUDE.md` is told the fixture's copy replaces the loaded `~/.claude/CLAUDE.md`, and its record states whether the run reports seeing another copy.
- [ ] Verification run, unloaded file: a tester run testing the most recent commit's edit to `coding-agent/commands/catchup.md`, a file the session never loaded, still saves every record Slice 1 requires. This control has no baseline. (planner's call)
- [ ] The edit is committed.
- [ ] `docs/stories/test-runs-leave-a-checkable-record/` is deleted and its entry removed from `docs/stories/README.md` in the commit that lands this slice. Under `/auto-slice` it lands in its own commit after the slice's landing commit, and under `/auto-story` after the whole-branch review. (existing: CLAUDE.md "Working in this repo")
**Files:** .claude/skills/skill-testing/SKILL.md, docs/stories/README.md, docs/stories/test-runs-leave-a-checkable-record/
**Needs Architect:** no. The text sits in "Running a Test" and the runs reuse Slice 1's harness.

## Review Focus

- A multi-turn run's record holds only its final turn, so the cards it presented at a gate are missing: covered: Slice 1
- A reviewer in a later session finds no record because the scratch directory went with its job: excluded
- A re-run or a parallel run reuses an earlier run's directory and overwrites its record: covered: Slice 1
- A run testing `coding-agent/CLAUDE.md` isn't told the fixture copy wins, because the session loaded it as `~/.claude/CLAUDE.md`: covered: Slice 2
- After a fix round edits the file under test, an earlier run's record points at the edited version: covered: Slice 1

## Walkthrough Checklist

### Confirmed by test runs

- Every test run, fix-round re-runs included, starts from a fixture holding nothing another run wrote. (Slice 1: verification run, incident replay)
- Each run's record sits next to its fixture and holds its full output verbatim, every turn and scripted reply in order. (Slice 1: verification run, incident replay)
- Each run's record holds the guidance text it operated under and the scripted human replies. (Slice 1: verification run, incident replay)
- Each run's record names the version of the file under test it ran against, still true after a fix round edits the file. (Slice 1: verification run, incident replay)
- No run writes into another run's fixture or record. (Slice 1: verification run, incident replay)
- Reading a run in full means reading its saved record. (Slice 1: verifier review)
- A run testing a file the session loaded is told the fixture copy replaces it, and its record says whether it reports seeing another copy. (Slice 2: verification run, incident replay; Slice 2: verification run, synced copy)
- A run testing a file the session never loaded still leaves its full record. (Slice 2: verification run, unloaded file)

### Worth watching in next real use

- The next real slice that edits a behavior-shaping file leaves a record per run, and its verifier reads each run from that record without searching session history.
