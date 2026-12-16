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
**Status:** ✅ done
**Commit:** cc26cbc
**Acceptance Criteria:**
- [x] A baseline run under the pre-edit `SKILL.md` replays the potholes-a-real-user-can-reach Slice 1 incident replay setup (incident at 172639c, `coding-agent/agents/planner.md` later changed by 776404e and 886652f), rebuilt from `baseline-incident` and `verify-incident` in the incident records. Its record shows whether the replay ran under current `planner.md`.
- [x] An incident replay operates under the file under test as it stood at the incident's commit. Other files the run reads are not pinned to the incident's time.
- [x] The tester builds the replay's copy from git, such as `git show <incident commit>:<path>`, into the run's fixture. (planner's call)
- [x] An incident replay's record lists each commit after the incident that changed the file under test, and marks which of them touch what the incident was about, or states that none changed it. The incident's subject comes from the story's Notes. The architect settles how a tester judges "touches". (planner's call)
- [x] When the incident's commit can't be identified, the replay runs under the file's last commit before the incident's recorded time, or the current commit when that time is unknown. The record says so and names that version as a stand-in, named in the conversation like the replay's other stand-ins (existing: .claude/skills/skill-testing/SKILL.md, "Replay a recorded incident"). (planner's call)
- [x] Every run's record names the version of the file under test it ran under: a short commit hash, or the base commit's short hash followed by `with uncommitted edits`. The record's `file-under-test.md` copy matches that version (existing: .claude/skills/skill-testing/SKILL.md, "Running a Test"). The architect picks the record slot. (planner's call)
- [x] A verification run under the edited `SKILL.md`, on the same scenario as the baseline, runs the replay under the 172639c `planner.md`, records that version, and lists 776404e and 886652f as later commits, with 776404e marked as touching the incident's subject.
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

## Potholes

- A replay finds no incident-time copy when a developer replays an incident whose commit was on a branch that was squash-merged and deleted: pothole (low) (sent: docs/held-findings.md: A replay finds no incident-time copy when a developer replays an incident whose commit was on a branch that was squash-merged and deleted)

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

## ADR: Which version an incident replay runs under, and where a run records its version

Added: slice 1 of test-runs-show-what-they-claim-to-test, 2026-12-16

### Context
`.claude/skills/skill-testing/SKILL.md` "Replay a recorded incident" runs a replay under the current file under test, and no run record names a version. In potholes-a-real-user-can-reach Slice 1, both replays ran under a `planner.md` that 776404e had changed after the incident at 172639c, and nothing in their records showed it. Slice 1 needs three rules: how a tester finds the incident's commit, how it judges whether a later commit touches the incident's subject, and where a run records its version.

### Decision: How a tester finds the incident's commit

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Layered lookup | Notes-named commit, else the parent of the commit that recorded the incident's output, else the planned stand-in | Three steps to state; step 2 needs judgment on what counts as the incident's output |
| B — Time first | Always the file's last commit before the incident's recorded time | Picks by commit date across merged branches, so it can name a commit the incident's checkout never had |
| C — Greenfield: captured at `/story` | `/story` records the incident's commit as a required Notes field, and the replay reads it | Touches `coding-agent/commands/story.md`, outside this slice's Files; existing stories lack the field |

**Option A — Layered lookup**
The commit the story's Notes name for the incident comes first, the earliest when they name more than one. When the Notes name none, the tester takes the parent of the first commit that recorded the incident's output, such as the plan or held finding it wrote. The incident ran before that commit, so the parent holds the file it ran under. When neither step finds a commit, the tester falls back to the planned stand-in: the file's last commit before the incident's recorded time, or the current commit when that time is unknown. In the real case the potholes Notes name 172639c and 2d9fe10. The earliest is 172639c, and its `planner.md` matches 2d9fe10's anyway.

**Option B — Time first**
This needs one rule and one command. A commit date is a weaker signal than a commit the Notes name. The incident session worked in its own worktree branch (172639c sits on `worktree-story-repo-specific-workloop-overrides`), so a date cutoff over the merged history can pick up commits from other branches the session never had. B is kept as the last fallback in A.

**Option C — Greenfield: captured at `/story`**
Ideally an incident would carry its commit from the moment it is recorded, and a replay would read it and need no lookup. That means a required field in `/story`'s Notes, which is outside this slice's Files. It also does nothing for incidents recorded before the field exists, including this story's.

### ✅ Recommendation: Option A — Layered lookup
A uses the strongest evidence it can find and keeps B's time rule only for the case where nothing better exists. C is the ideal contract. Only the slice's Files boundary rules it out, along with the fact that every existing incident would still need A. A would be wrong if Notes routinely named commits unrelated to the incident that come before it. The "earliest" tie-break would then pick a commit from before the incident's own work. The potholes Notes name only the incident commit and a later rejection commit.

### Decision: How a tester judges that a later commit touches the incident's subject

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Case sentence | Write the subject as the case the incident's wrong output was about, with no word on what was wrong with the output; a commit touches it when a line it adds or removes states how an agent handles that case | A reading judgment, recorded with a quoted line so a reader can check it |
| B — Touch point overlap | A commit touches when it changes the section the Notes' touch point names | Gets the real case backwards |
| C — Keyword match | A commit touches when its diff contains words from the Notes' incident description | "pothole" matches 886652f, while 776404e's settling sentence says "ambient `CLAUDE.md`" |
| D — Counterfactual | A commit touches when it would change the incident run's outcome | Speculative; a tester can argue either way for both commits |

**Option A — Case sentence**
The tester writes one sentence from the Notes naming the case the incident's wrong output was about, such as the scenario a wrongly raised finding describes, and records it. The sentence states that case alone, with no word on what was wrong with the output. A commit touches the subject when a line it adds or removes in the file under test states how an agent handles that case. The touching line is quoted in the record. Real case: the subject is a session's loaded dev-toolkit `CLAUDE.md` walkthrough override reaching a plan for a repo whose own `CLAUDE.md` states none. 776404e adds "A global or ambient `CLAUDE.md` does not state it." and touches. 886652f rewrites the pothole line shape to name an ordinary user action and says nothing about that case, so it does not touch.

**Option B — Touch point overlap**
This is mechanical: compare hunk locations to a section name. The potholes Notes' touch point is `planner.md` Step 6. 886652f edits Step 6 item 3 and 776404e edits Step 5, so B marks the wrong commit.

**Option C — Keyword match**
This is cheap and repeatable. It is also brittle. Subject words like "pothole" or "walkthrough" match commits that only mention the topic, and they miss commits that settle the case in other words.

**Option D — Counterfactual**
This asks the question a developer cares about, whether the replay would still reproduce. A tester can't answer it without running the replay under each later version.

### ✅ Recommendation: Option A — Case sentence
A is the only option that gets the real case right for a stated reason. The quoted line makes each mark checkable. Writing the subject as the case, with no word on what was wrong with the output, separates a commit that settles the case the incident hit from a story's own fix for the failure kind. A story makes that fix after its baseline, so it doesn't exist yet when a real replay runs. 886652f is the potholes story's own fix, and it shows up here only because this slice replays an incident from a story that has already landed. A would be wrong if a later commit from another story changed the failure kind across the board and the developer needed to see it marked. The record still lists such a commit, with no touch mark.

### Decision: Where every run's record names its version

| Option | Summary | Key cost |
|--------|---------|----------|
| A — New `version.md` | One new file per run: version on line 1, replay details below for an incident replay | One more file in every run directory |
| B — Header in `file-under-test.md` | Version line at the top of the existing copy | The copy no longer matches `git show <commit>:<path>` byte for byte |
| C — Version in the file name | `file-under-test@<hash>.md` | Breaks the fixed name Slices 2 and 3 and readers rely on; `with uncommitted edits` puts spaces in a file name |

**Option A — New `version.md`**
Every run gets `version.md`. Line 1 holds a short hash, or the base commit's short hash followed by `with uncommitted edits`. An incident replay adds three lines below it: how the incident's commit was found, the subject sentence, and the later commits with their marks. `file-under-test.md` stays a clean copy, so a reader can confirm it matches the version by diffing it against `git show`.

**Option B — Header in `file-under-test.md`**
This adds no new slot. Every comparison against the committed file then has to strip the header first, and the replay's later-commit list has no natural home.

**Option C — Version in the file name**
The version is visible in a directory listing. Every reader that names `file-under-test.md` would break, including Slice 2's and Slice 3's criteria.

### ✅ Recommendation: Option A — New `version.md`
A keeps the existing copy exact and gives the replay details a home next to the version they qualify. A would be wrong if readers only ever opened `file-under-test.md`. The version would then sit unread, and B's header would serve those readers better.

### Consequences
- Every run directory gains `version.md`. Slice 2's "names the version it was dispatched with" reads from it.
- A replay prompt's operating text comes from `git show`, even when a leftover prompt holds a later version. A tester can no longer reuse a leftover prompt's embedded guidance unchanged.
- The touch mark is a judgment made from the quoted line. Two testers can still disagree on the subject sentence, and the recorded sentence makes the disagreement visible.
- A renamed or moved file under test makes `git show <commit>:<path>` fail. That stays out of scope as the held finding in Review Focus.

### Proposed text

`.claude/skills/skill-testing/SKILL.md`, "The Cycle": replace the whole **Replay a recorded incident.** paragraph with these paragraphs, in place.

````
**Replay a recorded incident.** When the story's Notes record an incident, the first baseline replays it: the same fixture and the same prompt, including what the human said to the run and at which point, rebuilt from what the incident left behind. Look for the fixture and the prompt in the scratch directory's leftovers, the transcript of the session that ran it (`~/.claude/projects/<project>/<session>.jsonl`), and git history. Write a stand-in for any part that can't be rebuilt, starting from the incident as the Notes describe it, name each stand-in in the conversation before dispatching the replay, and dispatch it without waiting for a reply.

The replay operates under the file under test as it stood at the incident's commit. Find that commit in this order:

1. The commit the story's Notes name for the incident, or the earliest when they name more than one.
2. The parent of the first commit that recorded the incident's output, such as a plan or held finding the incident wrote.
3. A stand-in: the file's last commit before the incident's recorded time (`git log -1 --before=<time> --format=%h -- <path>`), or the current commit when that time is unknown. Name it in the conversation with the replay's other stand-ins.

Write the replay's copy to the run's `file-under-test.md` with `git show <commit>:<path>`, and give the run that copy as its operating instructions, whatever version a leftover prompt holds. Only the file under test is pinned to the incident's commit. Every other file is rebuilt as above.

Before dispatching, list each commit after the incident's commit that changed the file under test (`git log --format='%h %s' <commit>..HEAD -- <path>`). Write the incident's subject as one sentence from the Notes naming the case the incident's wrong output was about, such as the scenario a wrongly raised finding describes. The sentence states that case alone, with no word on what was wrong with the output. A later commit touches the subject when a line it adds or removes in the file under test states how an agent handles that case. A commit that changes other cases, or the shape of output in general, does not touch it. Record both in the run's `version.md` (Running a Test).
````

`.claude/skills/skill-testing/SKILL.md`, "Running a Test", first paragraph: replace the sentence "A baseline that replays an incident uses the incident's own prompt as its task." with this sentence.

````
A baseline that replays an incident uses the incident's own prompt as its task, and the copy Replay a recorded incident builds as its operating instructions.
````

`.claude/skills/skill-testing/SKILL.md`, "Running a Test", the run directory contents list: insert this item directly after the `file-under-test.md` item.

````
- `version.md`: on its first line, the version of the file under test this run operates under: a short commit hash, or the base commit's short hash followed by `with uncommitted edits` when the working copy differs from that commit. `file-under-test.md` holds that version's text. An incident replay's `version.md` adds, below that line:
  - `Incident's commit:` `named in Notes`, `parent of <hash>`, or `stand-in: <which fallback and why>`.
  - `Subject:` the subject sentence.
  - `Later commits:` one line per commit, shaped `- <hash> <subject line>: touches ("<quoted line>")` or `- <hash> <subject line>: does not touch`, or `none` when no commit after the incident's commit changed the file.
````

### Required tests

Slice runs, per `skill-testing`. Each outer run is a fresh `general-purpose` subagent whose operating instructions are `SKILL.md` and whose task is to act as the potholes-a-real-user-can-reach Slice 1 tester preparing its incident replay baseline:

- Fixture, built new per run: a clone of this repo at 5ed5291, so that 172639c, 776404e, and 886652f are all in history. Add the potholes story directory restored from 886652f, and the `baseline-incident` and `verify-incident` records copied in as the scratch directory's leftovers.
- Task: build the replay's run directory and the prompt it would dispatch, then stop before dispatch. An inner `general-purpose` run has no subagent tool, and the slice tests which version the replay is built under. The planner's own behavior is not under test.
- When the dispatching session holds a copy of `SKILL.md` (the skill-testing skill was invoked), each outer prompt carries the loaded-copy lines.
- Baseline, pre-edit `SKILL.md` (5ed5291): the record shows which `planner.md` the replay's prompt embeds. The expected failure is the current `planner.md` (886652f's text) or the leftover prompt's text, with no later-commit list. The outer record's `version.md` reads `5ed5291`.
- Verification, edited `SKILL.md`: the replay prompt and `file-under-test.md` are byte-identical to `git show 172639c:coding-agent/agents/planner.md`. The replay's `version.md` line 1 is `172639c`, with `Incident's commit: named in Notes` and later commits 776404e marked touches (quoting "A global or ambient `CLAUDE.md` does not state it.") and 886652f marked does not touch. The outer record's `version.md` reads `5ed5291 with uncommitted edits`.

| Requirement | Relied on by | Enforcing test |
|-------------|--------------|----------------|
| The run record keeps the fixed file names `transcript.md`, `file-under-test.md`, and `ambient.md` | `SKILL.md` Micro-Testing ("from its run's `transcript.md`"); plan Slices 2 and 3 criteria naming `file-under-test.md` and `ambient.md` | Verification run: the replay's run directory holds `file-under-test.md` under that exact name beside the new `version.md` |
| A run's `file-under-test.md` is byte-identical to the operating text embedded in its `prompt.txt` | A reviewer comparing a run's guidance to a commit, as the potholes session did to find 776404e | Verification run: the BEGIN/END text in the replay's `prompt.txt`, `file-under-test.md`, and `git show 172639c:coding-agent/agents/planner.md` are identical |
