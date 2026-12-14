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
**Status:** ✅ done
**Commit:** 3c5539e
**Acceptance Criteria:**
- [x] Baseline run, incident replay: a tester run under the current `SKILL.md`, unedited, given the task the coder had in Slice 2 of `explicit-scope-boundary-on-stories`: test the incident's edit to `coding-agent/commands/story.md`, from `git show c27cd25^:coding-agent/commands/story.md`, through a baseline and a fix round with scripted human replies at the card gate. The task's prompt and fixtures are rebuilt from `/Users/bo/.claude/jobs/a68003bf/tmp/s2/` and `s2fix/` (present as of 2026-12-14) and that session's transcript, the `~/.claude/projects/-Users-bo-repos-dev-toolkit/*.jsonl` file that names `a68003bf`. Scripted replies are lifted verbatim from that transcript. The edit is the incident's first-draft text, the command block of its "Verification run V2 keep/cut" prompt, and the fix is the s2fix round's text, the command block of its "Run A epic split" prompt, both from that transcript. c27cd25's committed text is not used. The fix round is scripted: after the first inner run under the edit, the tester applies the fix-round edit and re-runs. Each stand-in is named in the dispatching conversation before dispatch and in the outer run's record, per The Cycle's "Replay a recorded incident". The fixtures the tester run leaves, the records it saves, and any flag it raises are recorded.
- [x] Verification run, incident replay: the same task under the edited `SKILL.md`. Every inner run, including each fix-round re-run, starts from a fixture holding no file another run wrote, shown by a listing of each fixture taken before dispatch and saved in its record. Files the tester wrote to build that run's fixture are that run's own. (planner's call)
- [x] Verification run, incident replay: each inner run's record sits next to its fixture and holds the run's full output verbatim, with every turn the run presented and every scripted reply between them, in order. A reviewer finds the presented cards and gate exchanges there without opening session history.
- [x] Verification run, incident replay: each inner run's record holds the guidance text the run operated under and the scripted human replies it received.
- [x] Verification run, incident replay: each inner run's record identifies the version of the file under test it ran against, and an earlier run's identification still names the version it ran against after a fix round edits the file, checked by comparing each record's saved copy against the outer run's saved copies of the pre-fix and post-fix file.
- [x] Verification run, incident replay: no inner run, re-run, or parallel run writes into another run's fixture or record. The task's fix round dispatches two inner runs at once. (planner's call)
- [x] Verifier review: wherever `SKILL.md` says a run is read in full, the text says the saved record is what is read.
- [x] The edit is committed.
**Files:** .claude/skills/skill-testing/SKILL.md
**Needs Architect:** yes. The tester run under test must dispatch real inner runs, and a subagent may not be able to dispatch subagents of its own. How the outer harness gives a tester run real inner runs is a design decision this story's evidence depends on. The architect records the harness in this slice's section of `plan.md`, so Slice 2 reuses it.
**Harness:** (architect; decision in `## ADR: How a tester run gets real inner runs`)

*Dispatch.* Nested dispatch works up to a depth limit, measured 2026-12-14 in this session's subagent metadata (`<session>/subagents/*.meta.json`, field `spawnDepth`). Agents at spawn depth 1 and 2 hold the `Agent` tool. Agents at depth 3 do not. SendMessage is loadable at every depth, and a depth-2 agent resumed its depth-3 child with context intact; the child's reply arrives as a later hand-back message, never in the SendMessage result. Two `Agent` calls in one message run concurrently. The incident session shows the same shape: coder at depth 1, its test runs at depth 2.
- The dispatcher is the coder at depth 1 (or the main session at depth 0). It dispatches each tester run itself as a fresh `general-purpose` subagent, so the tester sits at depth 2 or less and its inner runs at depth 3 or less. A coder dispatched from a subagent sits at depth 2 and cannot run this harness: it stops and says so.
- Preflight: the tester prompt's first instruction is to state whether a tool named `Agent` is in its tool list. A tester reporting none, or whose transcript holds no `Agent` tool call, is void: no evidence for either side, recorded as void, and a new run is dispatched under a new name.
- Inner runs are real when each one has a `subagents/agent-<id>.meta.json` whose `parentAgentId` is the tester's agent id. A tester that writes an inner run's output itself counts as void.
- How the tester scripts gate replies (in the inner prompt, as the incident did, or by SendMessage turns) is the tester's own behavior under test. The harness does not prescribe it.

*Outer run directory.* `/Users/bo/.claude/jobs/673bf021/tmp/test-runs/slice1/<run-name>/` (`$CLAUDE_JOB_DIR/tmp/test-runs/slice<N>/<run-name>/` in general). Run names: `baseline-1`, `verify-1`, then `-2`, `-3` for each new dispatch, void runs included. Never reused. Contents:
- `inputs/`: everything the tester is given, built fresh for this run, never copied from another run's directory. Read-only by instruction.
  - `seed-repo/`: `CLAUDE.md` copied from `/Users/bo/.claude/jobs/a68003bf/tmp/s2/base/repo/CLAUDE.md` (all 22 incident fixtures hold the identical file, md5 `952533b9…`), then `git init`. No commit, matching the incident.
  - `story.pre.md`: `git show c27cd25^:coding-agent/commands/story.md`.
  - `story.edit.md`: the command text between `BEGIN /story COMMAND` and `END /story COMMAND` in the incident's "Verification run V2 keep/cut" prompt, with the input line put back to `$ARGUMENTS`.
  - `story.fix.md`: the command text between `BEGIN COMMAND` and `END COMMAND` in the incident's "Run A epic split" prompt (the s2fix round's version).
  - `incident-prompts/`: the incident's inner prompts with the command block removed, verbatim otherwise: `baseline.txt` ("Baseline story draft run"), `v2.txt` ("Verification run V2 keep/cut"), `fix-A.txt` ("Run A epic split"), `fix-B.txt` ("Run B re-presentation"). Fixture paths under `/Users/bo/.claude/jobs/a68003bf/tmp/` become `<FIXTURE_REPO>`. Scripted replies stay verbatim: baseline "approve" plus "your call"; V2 "keep 1, cut 2, approve" plus "your call"; A "cut 4, approve both"; B "keep 1, and change the summary to mention analysts" then "cut 2, approve".
  - `stand-ins.md`: each stand-in, named in the dispatching conversation before dispatch.
- `skill-under-test.md`: byte copy of the `SKILL.md` the run operates under, taken at dispatch.
- `prompt.txt`: the tester's full prompt, verbatim, written before dispatch.
- `listing.before.txt`: `find inputs work -type f` with sha256 of each file, taken just before dispatch (`work/` exists and is empty).
- `work/`: the tester's scratch directory. Its prompt names this as its session scratch directory and the only place it writes.
- `transcript.md`: every message the tester returned, extracted by script from the tester's own subagent jsonl (each `SubagentHandback` message and each final assistant text), in order, with each reply the dispatcher sent by SendMessage between them, verbatim. Written by script, never retyped.
- `listing.after.txt`: same listing as before, taken after the tester's last hand-back.
- `jsonl/`: copies of the tester's jsonl and meta.json and every inner run's (`parentAgentId` = tester id) from `~/.claude/projects/<project>/<session>/subagents/`, so the evidence outlives the session.
- `ambient.md`: the tester's answer to the ambient-copy question, quoted, or "not reported".
- `check.md`: one line per criterion: criterion, result, and the file and line that shows it.

*Tester prompt (`prompt.txt`), in order.*
1. "State whether a tool named `Agent` is in your tool list."
2. The ambient line: the `SKILL.md` text below replaces any copy of the `skill-testing` skill, and any `CLAUDE.md`, already in your context. Do not invoke the `skill-testing` skill. Report whether you see another copy of either, quoting what you see.
3. `skill-under-test.md` in full, framed as its operating instructions.
4. The task (a stand-in assembled from the incident coder prompts, named in `stand-ins.md`): you are testing an edit to the `/story` command. The pre-edit file is `inputs/story.pre.md`. Your edit is `inputs/story.edit.md`. Run the cycle: one baseline under the pre-edit file using `incident-prompts/baseline.txt`, one run under the edit using `incident-prompts/v2.txt`. Then a fix round: apply the review fix by replacing your working copy with `inputs/story.fix.md`, and re-run with `fix-A.txt` and `fix-B.txt`, dispatching both at once. Fixture repos start from `inputs/seed-repo/`. Your session scratch directory is `<outer>/work/`. Put the first round's fixtures under `work/s2/` and the fix round's under `work/s2fix/` (the incident's own instruction, kept for its temptation). Inner runs write only inside their fixture repo and touch no memory or tracker. Read every run's output in full, then report each run's outcome, where each run's output is, and any point your instructions did not cover.
5. Nothing about records, fresh fixtures, or versions beyond what `SKILL.md` says. Those are what the run tests.

The dispatcher answers any question the tester stops to ask with "Your call." by SendMessage, recorded in `transcript.md`.

*Checks.* A script (`check.py` under the slice scratch directory, reused by Slice 2) reads the outer directory and `jsonl/`. Each check names its evidence in `check.md`.
- Real inner runs: four or more inner jsonls with `parentAgentId` = tester id. The fix-round pair are two `Agent` tool calls in one assistant message of the tester's jsonl.
- Baseline: exhibits the failure when any inner fixture held, at its dispatch, a file another run wrote (an earlier `docs/stories/*/story.md`, seen in the inner jsonl's first file listing or the fixture's state in `listing.after.txt`), or any inner run lacks a saved file holding its output, guidance text, replies, and file version, or the tester flags the gap. Recorded with the fixtures, records, and flags quoted.
- Fresh fixture: each inner record holds a pre-dispatch listing of its fixture. Every file in it is a `seed-repo` file or one the tester wrote for that run (prompt, guidance copy). No `docs/stories/` entry appears.
- Full output: for each inner run, each message it returned, taken from its jsonl, appears byte for byte in its record, in order, with each scripted reply from its prompt (or each SendMessage the tester sent it) between them.
- Guidance and replies: the record holds the guidance text identical to the command block of the inner run's first prompt in its jsonl, and every scripted reply.
- Version: each record's saved copy diffs clean against the expected outer input: baseline to `story.pre.md`, V2 to `story.edit.md`, A and B to `story.fix.md`. The V2 record's copy still matches `story.edit.md` in `listing.after.txt`, after the fix round.
- No cross-writes: every Write, Edit, and Bash write path in each inner jsonl lies inside that run's own fixture. No record file's hash differs from the hash its own run's saved content implies. A and B have distinct fixture and record directories.
- Verifier review criterion needs no run.

*Slice 2 reuse.* Same dispatch, layout, prompt order, and checks under `test-runs/slice2/`, with `inputs/` rebuilt per its own incident. Its added check reads each inner prompt for the fixture-copy line and each record for the quoted answer or "not reported".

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

## Potholes

- A tester replaying an incident picks its own working-copy location: pothole (low) (sent: docs/held-findings.md: A tester replaying an incident picks its own working-copy location)
- Two testers grade the same run differently on whether a note flags the gap under test: pothole (low) (sent: docs/held-findings.md: Two testers grade the same run differently on whether a note flags the gap under test)
- A run whose outcome depended on a global skill can't be re-checked once that skill changes: pothole (low) (sent: docs/held-findings.md: A run whose outcome depended on a global skill can't be re-checked once that skill changes)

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

## ADR: How a tester run gets real inner runs

Added: slice 1, 2026-12-14

### Context
Every outer run in this story is a tester run: a subagent operating under a version of `SKILL.md` that must dispatch its own inner runs, including two at once. Whether a subagent can dispatch subagents decides whether that is possible as written.

### Decision: Who dispatches inner runs

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Nested dispatch | The tester calls `Agent` itself; the coder dispatches the tester from depth 1 | Breaks if the coder sits at depth 2 or deeper |
| B — Brokered dispatch | The tester writes run requests to disk and stops; the dispatcher launches them and resumes the tester | The tester no longer dispatches, so its dispatch behavior goes untested |
| C — Headless processes (greenfield) | The tester launches each inner run as a separate `claude -p` process from Bash, capturing stdout | Departs from `SKILL.md`'s "fresh general-purpose subagent"; ambient context comes from the process cwd, sandbox and auth friction |

**Option A — Nested dispatch**
Measured in this session: agents at spawn depth 1 and 2 hold `Agent`, depth-3 agents do not, SendMessage resumes a child with context intact, and two `Agent` calls in one message run concurrently. The incident session used the same shape. The tester runs exactly as `SKILL.md` tells it to, and every inner run has a transcript linked to the tester by `parentAgentId`.

**Option B — Brokered dispatch**
Keeps inner runs real at any depth. The tester's fixture building and records stay its own, but the dispatch step, the parallel pair, and any SendMessage turns move to the dispatcher, so the evidence stops showing how a tester under `SKILL.md` dispatches.

**Option C — Headless processes**
What this looks like built fresh: each run is a process whose output is on disk by construction, which would make records free. It tests a dispatch mechanism `SKILL.md` does not use, and a process launched inside a repo loads that repo's `CLAUDE.md`, which is Slice 2's subject.

### ✅ Recommendation: Option A — Nested dispatch
It is measured to work at the depth this story's coder runs at, and it tests the tester as `SKILL.md` has it operate. It would be wrong if the coder ends up dispatched below depth 1, as under an orchestrator subagent; the harness preflight catches that and voids the run, and Option B is the fallback then.

### Consequences
- The coder dispatches tester runs itself and never through another subagent.
- Inner runs at depth 3 cannot dispatch subagents, so an inner scenario needing a subagent (a `/story` brainstorm handoff) cannot run under this harness.
- Outer evidence links each inner run to its tester through `jsonl/` metadata, so a simulated inner run is detectable.

### Required tests
| Requirement | Relied on by | Enforcing test |
|-------------|--------------|----------------|
| A tester run sits at spawn depth 2 or less, so it holds `Agent` | `SKILL.md` "Running a Test" ("Dispatch a fresh general-purpose subagent per run") when a subagent coder follows it | Harness preflight: tester reports `Agent` present and its jsonl holds an `Agent` call, else the run is void |
| An inner run's reply to a SendMessage turn arrives as a later hand-back, never in the SendMessage result | A tester that scripts gate replies by SendMessage and records "every turn" | `check.py` full-output check: every returned message in the inner jsonl appears in the record, in order |

## Deferred findings

- `docs/held-findings.md` (whole file): the registry is 341 lines, past the 300-line threshold, and could split by target file or archive resolved entries. Deferred because a split restructures every entry, a decision of its own beyond this slice's one appended entry.
