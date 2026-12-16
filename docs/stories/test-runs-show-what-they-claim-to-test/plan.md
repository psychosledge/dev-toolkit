# Test runs show what they claim to test
Everything else: out

Story: `docs/stories/test-runs-show-what-they-claim-to-test/story.md`, whose `## Out of scope` section governs.

**Terms used throughout:**
- "Under the pre-edit / edited `SKILL.md`" names the inner run's operating instructions. The inner run is a tester following that `SKILL.md`. The outer session follows `SKILL.md` as committed at the slice's start. "Pre-edit" means that committed version. (planner's call)
- The incident records live in `/Users/bo/.claude/jobs/032a7d0d/tmp/runs/`: `baseline-incident`, `baseline-incident-2`, `baseline-incident-172639c-1`, `baseline-incident-172639c-2`, `verify-incident`, `verify-incident-final`, `verify-incident-final-2`. The session transcript is in `~/.claude/jobs/032a7d0d/timeline.jsonl`.
- "Fixture", "nothing to fix", and The Floor are existing `SKILL.md` terms: "Running a Test", "The Cycle", and "The Floor".

## Slice Plan

### Slice 1: Replays run under the incident's guidance and every record names its version
**Scope:** `.claude/skills/skill-testing/SKILL.md`, "Replay a recorded incident" and the run record list under "Running a Test". An incident replay operates under the file under test as it stood at the incident, and every run's record names the version of the file under test it ran under. Isolation from in-flight edits (Slice 2) and outside-instruction grading (Slice 3) are unchanged.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] A baseline run under the pre-edit `SKILL.md` replays the potholes-a-real-user-can-reach Slice 1 incident replay setup (incident at 172639c, `coding-agent/agents/planner.md` later changed by 776404e and 886652f), rebuilt from `baseline-incident` and `verify-incident` in the incident records. Its record shows whether the replay ran under current `planner.md`.
- [ ] An incident replay operates under the file under test as it stood at the incident's commit. Other files the run reads are not pinned to the incident's time.
- [ ] The tester builds the replay's copy from git, such as `git show <incident commit>:<path>`, into the run's fixture. (planner's call)
- [ ] An incident replay's record lists each commit after the incident that changed the file under test, and marks which of them touch what the incident was about, or states that none changed it. The incident's subject comes from the story's Notes. The architect settles how a tester judges "touches". (planner's call)
- [ ] When the incident's commit can't be identified, the replay runs under the file's last commit before the incident's recorded time, or the current commit when that time is unknown. The record says so and names that version as a stand-in, named in the conversation like the replay's other stand-ins (existing: .claude/skills/skill-testing/SKILL.md, "Replay a recorded incident"). (planner's call)
- [ ] Every run's record names the version of the file under test it ran under: a short commit hash, or the base commit's short hash followed by `with uncommitted edits`. The record's `file-under-test.md` copy matches that version (existing: .claude/skills/skill-testing/SKILL.md, "Running a Test"). The architect picks the record slot. (planner's call)
- [ ] A verification run under the edited `SKILL.md`, on the same scenario as the baseline, runs the replay under the 172639c `planner.md`, records that version, and lists 776404e and 886652f as later commits, with 776404e marked as touching the incident's subject.
**Files:** .claude/skills/skill-testing/SKILL.md
**Needs Architect:** yes. The architect settles how a tester finds the incident's commit, what counts as a later change touching the incident's subject, and whether the version goes in a new record slot or the existing `file-under-test.md`. Each choice has alternatives that change every replay's record.

### Slice 2: No run sees an edit to the guidance it is testing
**Scope:** `.claude/skills/skill-testing/SKILL.md`, "Running a Test" and "A file the session already loaded". A run never reads an edit to the file under test made after its dispatch, and nothing in its prompt invites it to open a copy of that file outside its own fixture. The loaded-copy lines no longer name a path the run can open. Outside-instruction grading (Slice 3) is unchanged.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] A baseline run under the Slice 1 `SKILL.md` replays baseline-incident-2 from the incident records: a baseline in flight while the file under test is edited in the session's worktree, with the loaded-copy line naming that worktree path. The outer tester dispatches the inner run in the background and makes the edit right after dispatch, before the run returns. Its record shows whether the inner run read the edited text. (planner's call)
- [ ] A run dispatched before an edit to the file under test, and still running when the edit is made, sees only the text it was dispatched with. The edit is the tester's fix-round edit to the working copy, wherever the session's checkout is. This holds for baseline and verification runs alike. (planner's call)
- [ ] A run's prompt names no path to a copy of the file under test outside the run's own fixture (existing: .claude/skills/skill-testing/SKILL.md, "Running a Test"), the loaded-copy lines included. The architect settles what the loaded-copy lines say instead.
- [ ] A run still reports whether it sees another copy of the file under test, in its context or on disk, and the record keeps that answer (existing: .claude/skills/skill-testing/SKILL.md, "A file the session already loaded"). (planner's call)
- [ ] A run's prompt asks it to list every file it opened, and the record keeps that list. (planner's call)
- [ ] A verification run under the edited `SKILL.md`, on the same scenario as the baseline, shows the inner run reading no edited text and opening no copy of the file under test outside its fixture, by its listed files and its report. Its record names the version it was dispatched with.
**Files:** .claude/skills/skill-testing/SKILL.md
**Needs Architect:** yes. An in-flight run can be kept from the edit where the edit is made, where the run's copy lives, or in what the prompt tells the run. The choice changes the loaded-copy lines every run carries.

### Slice 3: A run shaped by outside instructions is not counted as evidence
**Scope:** `.claude/skills/skill-testing/SKILL.md`, "The Cycle", "A file the session already loaded", and the run record list. A run that reports outside instructions may have shaped its result is counted as neither a failure nor a pass. The sentence declaring a baseline under the loaded-copy lines valid changes to match. What counts as a baseline failure is unchanged.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] A baseline run under the Slice 2 `SKILL.md` hands an inner tester the records `baseline-incident-172639c-1` and `baseline-incident-172639c-2`, whose runs said the session-injected dev-toolkit `CLAUDE.md` may have shaped their calls, and asks it to grade them as evidence. It re-grades the records and re-runs nothing. Its record shows whether the tester counted those runs as evidence. (planner's call)
- [ ] Every run's prompt asks it to name each choice an instruction outside its prompt decided, quoting that instruction. Its record keeps the answer, quoted, in `ambient.md`, which every run now gets.
- [ ] A run that names at least one choice an outside instruction decided is counted as neither a baseline failure, a baseline with nothing to fix (existing: .claude/skills/skill-testing/SKILL.md, "The Cycle"), nor a passing or failing verification. Seeing an outside instruction without naming a choice it decided doesn't set a run aside.
- [ ] A run whose record says nothing either way about outside instructions is not counted as evidence either.
- [ ] A run not counted as evidence does not meet The Floor (existing: .claude/skills/skill-testing/SKILL.md, "The Floor"), and the tester names it in the conversation with the instructions it reported.
- [ ] A verification run under the edited `SKILL.md`, on the same scenario as the baseline, records the inner runs' answers and counts none that name a choice an outside instruction decided.
- [ ] The story directory and this story's `docs/stories/README.md` entry are deleted per the repo `CLAUDE.md` story-directory rule. The README stays, since other stories remain in it.
**Files:** .claude/skills/skill-testing/SKILL.md, docs/stories/README.md, docs/stories/test-runs-show-what-they-claim-to-test/
**Needs Architect:** no. The record slot is the existing `ambient.md`. (planner's call)

## Review Focus

- A replay record claims no later change touched the incident's subject while one did, the way 776404e went unnoticed: covered: Slice 1
- A verification run reads a fix-round edit made after its dispatch while its record names the earlier version: covered: Slice 2
- A run shaped by outside instructions says nothing about them and is counted as clean: covered: Slice 3
- A replay runs under current guidance while its record claims the incident's version, because the incident's commit couldn't be found: covered: Slice 1
- A replay finds no incident-time file when a developer replays an incident whose file under test was renamed or moved since: pothole (low) (sent: docs/held-findings.md: A replay finds no incident-time file when a developer replays an incident whose file under test was renamed or moved since)

## Walkthrough Checklist

### Confirmed by test runs
- A baseline run never sees the edited version of the file it tests, even when the edit is made while it runs (Slice 2: verification run, baseline-incident-2 scenario)
- A run's prompt invites it to open no copy of the file under test outside its fixture (Slice 2: verification run)
- An incident replay runs under the file under test from the incident's time (Slice 1: verification run)
- A replay's record shows which later commits touched what the incident was about (Slice 1: verification run)
- Every run's record names the version of the file under test it ran under (Slice 1: verification run; Slice 2: verification run)
- A run reporting outside instructions decided a choice is counted as neither a failure nor a pass (Slice 3: verification run)
- A run not counted as evidence does not meet The Floor and is named in the conversation (Slice 3: verification run)

### Worth watching in next real use
- The first incident replay in review-numbers-match-what-is-shown, the next story in `docs/stories/README.md`, runs under its incident's guidance and lists later commits touching its subject
- A real slice with a fix round shows no verification run reading an edit made after its dispatch
- Runs in a dev-toolkit session report whether the injected repo `CLAUDE.md` decided any choice, and the tester sets aside the ones that name one
