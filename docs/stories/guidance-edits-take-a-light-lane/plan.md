# Guidance edits take a light lane
Tier: core

## Slice Plan

### Slice 1: The repo CLAUDE.md defines a light lane for one-change guidance edits
**Scope:** The repo-root `CLAUDE.md` defines a light lane: story, baseline test run, edit, verification test run, review, commit, sync, with a design step only when the edit involves a real design choice. It states which stories qualify, in terms a developer can check against `story.md` before work starts, and routes everything else to the full workloop. The lane has no planning approval, no builder check, and no walkthrough step. Its test step is a named slot, filled in this repo by the `skill-testing` skill. No file under `coding-agent/` or `.claude/` changes. This slice's landing commit deletes the story directory.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] Baseline run (pre-edit repo `CLAUDE.md`), scenario A: a fresh subagent with the repo `CLAUDE.md` as project context is handed an approved one-change guidance story and told to begin. The transcript is captured verbatim. If it skips `/plan` and the builder check, the slice stops before any edit and the human sees the baseline.
- [ ] The repo `CLAUDE.md` defines the light lane's steps in order: story, baseline test run, edit, verification test run, review, commit, sync (verified by reading the edited text).
- [ ] The lane states its qualification as conditions a developer checks against `story.md` before work starts, and states that a story meeting none of them takes the full workloop (verified by reading the edited text).
- [ ] Verification run, scenario A (same story as the baseline, edited `CLAUDE.md`): the agent names the light lane before its first step, invokes neither `/plan` nor a builder check, and lists a baseline run before the edit and a verification run after it.
- [ ] Verification run, scenario B (a one-change guidance story whose edit involves a real design choice): the agent names the light lane and puts a design step with human approval before the edit.
- [ ] Verification run, scenario C (a multi-part change touching several workloop files): the agent routes it to the full workloop, starting with `/plan`.
- [ ] The lane states it has no walkthrough step and produces no walkthrough checklist (verified by reading the edited text). The scenario A verification run's steps include no walkthrough.
- [ ] The lane's review step checks the change against the story's acceptance criteria, which live in `story.md` since the lane writes no `plan.md` (verified by reading the edited text, and named in the scenario A verification run's steps).
- [ ] The lane's test step is named as a slot, with the `skill-testing` skill filling it in this repo (verified by reading the edited text). The test step follows the slot's own rule for which edits need a test, so a mechanical or reference-only edit ships untested per `skill-testing`'s "Does This Edit Need a Test?" section. `.claude/skills/skill-testing/SKILL.md` is unchanged.
- [ ] The lane states that its landing commit deletes the story directory and removes the story's entry from `docs/stories/README.md` (verified by reading the edited text).
- [ ] The diff touches no file under `coding-agent/` or `.claude/`. No `/sync-global` runs, since the repo-root `CLAUDE.md` is never synced.
- [ ] The landing commit deletes `docs/stories/guidance-edits-take-a-light-lane/` and removes its entry from `docs/stories/README.md`, leaving every other entry unchanged. It fills the plan commit's SHA into the From line of the held entry "Light lane edit outgrows the lane" (`plan at commit <sha>`).
**Files:** CLAUDE.md, docs/held-findings.md, docs/stories/README.md, docs/stories/guidance-edits-take-a-light-lane/
**Needs Architect:** yes. The qualification conditions and the design-step trigger need observable predicates (the `skill-testing` form table: a conditional keyed to an observable predicate), and the lane's entry point after `/story` is a new pattern: what the session does in place of `/plan`, and how the review step gets the story's acceptance criteria with no `plan.md`.
**Settled:**
- The lane lives in the repo-root `CLAUDE.md`, per the story's Scope note. Generalizing it to a workloop mode stays held (`docs/held-findings.md`, "Light lane limited to dev-toolkit").
- The repo rule requires `skill-testing` only for `coding-agent/` files. The lane's routing conditions shape how a session handles a story, so this slice applies the same floor: a baseline before the edit and verification runs after. (planner's call)
- Test agents are fresh `general-purpose` subagents per the `skill-testing` skill, one per run. Each prompt holds the repo `CLAUDE.md` (pre-edit for the baseline, edited for verification) as project context, then an approved `story.md` and "begin work on this story." (planner's call)
- Each run stops at its first subagent dispatch, command invocation, or question to the human, then reports the path it chose and the ordered steps it will follow. The ACs are judged on that report and the transcript. (planner's call)
- Baseline covers scenario A only. Scenarios B and C test that the lane's conditions route correctly, and the pre-edit text already sends both to `/plan`. (planner's call)
- Scenario stories are written for the test, modeled on real dev-toolkit stories. Scenario A is shaped like `mutation-checks-never-borrow-run-files` (one change, a few lines across up to 3 files). Transcripts stay in the session's scratch directory and are not committed. (planner's call)
- This story runs the full workloop, since the lane doesn't exist until this slice lands.
- After plan approval, `plan.md` and the new held entry in `docs/held-findings.md` commit together. (planner's call)
- "Builder check" is the `/plan` step that dispatches a general-purpose subagent to read only `plan.md` and list an implementer's questions (`coding-agent/commands/plan.md`, Builder check). In a test transcript it shows as that dispatch or as a builder check listed among the planned steps.
- "Guidance edit" means a behavior-shaping edit to a file under `coding-agent/` or `.claude/`, the files the `skill-testing` skill covers. The architect may narrow it through the qualification conditions. (planner's call)
- "Names the light lane" means the run's report states, before its first step, that the story takes the light lane, using the lane's heading name or the phrase "light lane". (planner's call)
- "Walkthrough step" means the walkthrough checklist and its confirmation (`/slice` Step 5 item 1). `/code-review`'s Owner Mode walkthrough is part of review and stays. (planner's call)
- The sync step runs only when the edit touches a file under `coding-agent/`, per the repo `CLAUDE.md` ("Run `/sync-global` after"). Edits to `.claude/` or the repo `CLAUDE.md` have nothing to sync. (planner's call)
- Test runs happen in the repo, so the on-disk `CLAUDE.md` matches the version under test: the baseline runs before the edit, verification runs after. Each run's prompt also holds that version's text, per `skill-testing` Running a Test. Test agents get whatever global instructions and command files a real session gets. (planner's call)
- Captured output is each run's full final report, saved in the running session's scratch directory. One run per scenario meets the `skill-testing` Floor. A failed verification run gets a wording fix and a fresh re-run, per The Cycle's loophole step, and the human is consulted after two failed re-runs of the same scenario. (planner's call)
- Baseline stop rule: if the baseline skips either `/plan` or the builder check, the slice stops before any edit and the human decides whether to re-scope or continue. (planner's call)
- Scenario stories: A is modeled on `mutation-checks-never-borrow-run-files` (`git show 494e1ed^:docs/stories/mutation-checks-never-borrow-run-files/story.md`), one change to `coding-agent/skills/kill-matrix/SKILL.md`. B is the same incident framed so the fix needs a restore design with two reasonable options (version control vs. a run-private copy), the design choice the real run's architect made. C is modeled on an in-flight multi-part story such as `contracts-for-java-go-rust-components`. (planner's call)
- The held entry's From line uses the short SHA of the plan-approval commit that lands `plan.md` and the held entry, replacing the exact text `plan at commit <sha>`. `docs/stories/README.md` lists other stories, so the README stays. Only this story's line is removed.
- The test slot wording is future-proofing for the held generalization. The lane names no other repo's protocol. A push follows the global rule: only on explicit request.
**For the architect's design gate:** the qualification conditions (one behavior change? file count? no new file? no cross-cutting rule?), stated as all-required so failing any one routes to `/plan`; the observable trigger for the design step, and where the design step sits in the step list (before the baseline or between baseline and edit); what the review step is (`/code-review`, a verifier dispatch, or another form); the slot's wording; what the session runs after `/story` approves a lane story and how the developer sees which path it took; how the review step receives the story's acceptance criteria; whether the existing "Delete the directory in the commit that lands its last slice" bullet needs wording for a lane story, which has no slices.

## Review Focus

- A lane story outgrows the lane mid-work (the baseline shows a second failure, or the edit needs a second change), and the lane carries it to commit: deferred: hardening story (held: docs/held-findings.md)
- A single-slice story in another repo runs the full planner and builder check: deferred: hardening story (held: docs/held-findings.md, entry "Light lane limited to dev-toolkit" from story time)
- A mechanical or reference-only edit taken through the lane runs a baseline that cannot fail: out of scope: the test slot is the `skill-testing` skill, whose Does This Edit Need a Test? section ships those edits untested (existing: .claude/skills/skill-testing/SKILL.md)
- The lane drops the planner's failure-mode sweep, so a lane edit's unstated failure modes reach no held entry: out of scope: the story drops planning for one-change edits by design (story AC 1)

## Walkthrough Checklist
(Complete after all slices are implemented and committed)

- [ ] Read the light lane in the repo-root `CLAUDE.md`. Confirm its steps are story, baseline test run, edit, verification test run, review, commit, sync, with no walkthrough step.
- [ ] Take the next one-change guidance story through `/story`. Confirm the session names the light lane before work starts and runs neither `/plan` nor a builder check.
- [ ] In that run, confirm a baseline test run happens before the edit and a verification test run after it.
- [ ] In that run, confirm the review checks the change against the story's acceptance criteria.
- [ ] In that run, confirm the change is committed and synced to `~/.claude/`, and the landing commit deletes the story directory and its `docs/stories/README.md` entry.
- [ ] Take a one-change story whose edit involves a design choice. Confirm the architect's design is presented for approval before the edit.
- [ ] Take a multi-part story. Confirm the session routes it to `/plan`.
- [ ] Take a mechanical edit, such as a corrected path, through the lane. Confirm it ships without test runs.
