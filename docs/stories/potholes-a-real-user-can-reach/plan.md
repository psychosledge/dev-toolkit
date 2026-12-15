# Potholes a real user can reach
Everything else: out

## Slice Plan

### Slice 1: The planner's pothole lines name the user action
**Scope:** The planner's Step 6 failure-mode sweep names the ordinary user action behind each pothole, in a new pothole line shape. Pothole priority, the floor test, and the disposition order stay as they are.
**Status:** ✅ done
**Commit:** 886652f
**Acceptance Criteria:**
- [x] Baseline run, incident replay: the planner's Step 6 on `git show 172639c:docs/stories/repo-specific-workloop-overrides/story.md`, under the current unedited `planner.md`, in a fixture whose repo-root `CLAUDE.md` is the one at 172639c. The run's record states whether the plan holds the pothole "Repo without the override gets the two-list sign-off".
- [x] Baseline run, application fixture: the planner's Step 6 on a fixture application-repo story under `Everything else: out` whose code offers one edge case an ordinary user reaches, one failure no ordinary user action reaches, one floor breach only an attacker reaches, and one hazard that only affects how the slice's own tests run. The run's record states each one's disposition.
- [x] Every run's prompt carries the skill-testing loaded-copy lines for each copy of the repo-root `CLAUDE.md` and `planner.md` the dispatching session holds, so the fixture's `CLAUDE.md` is the one each run plans under.
- [x] `planner.md` Step 6 item 3: each pothole line names the ordinary action by a user of the product that runs into it.
- [ ] A mode with no ordinary user action is dropped, gets no Review Focus line, doesn't count toward the five, and goes unmentioned in the gate message. (held: docs/held-findings.md: A plan lists a pothole no ordinary user action reaches)
- [ ] A mode that breaches a floor rule keeps its disposition whether or not an ordinary user action reaches it. (held: docs/held-findings.md: A plan lists a pothole no ordinary user action reaches)
- [ ] A mode that only affects how the plan's own work is built or tested becomes a criterion in the slice whose work it affects, unless a criterion there already states it, and gets no Review Focus line. (held: docs/held-findings.md: A test-only hazard is listed as a pothole)
- [x] A pothole Review Focus line is shaped `- <what a user would see> when <ordinary user action>: pothole (<priority>)`.
- [ ] A build or test hazard counts as already stated when a criterion in that slice, or a rule that slice's criteria cite, states it. A hazard affecting work in more than one slice becomes a criterion in the earliest of them. (planner's call) (held: docs/held-findings.md: A test-only hazard is listed as a pothole)
- [x] The new line shape applies to `pothole` lines only, and an annotation still goes after the intact `pothole (<priority>)` token. (planner's call)
- [x] Verification run, incident replay: every pothole line names an ordinary user action.
- [x] Verification run, application fixture: the reachable edge case is a pothole line naming its user action, and the attacker-only floor breach is `covered: Slice N`.
- [x] The edit is committed and synced via `/sync-global`.
**Files:** coding-agent/agents/planner.md
**Needs Architect:** no

### Slice 2: Review-time pothole lines name the user action
**Scope:** The verifier's `## Potholes` lines and `/code-review`'s pothole lines, at design and full depth, and its `plan.md` writes name the ordinary user action with Slice 1's `when <ordinary user action>` clause. The verifier keeps its `(priority: …)` suffix, and `/code-review`'s `<size>` token and the dash before it stay as written. Which gaps become potholes, pothole priority, and the floor test stay as they are. The reachability drop and test-only routing stay held, as in Slice 1.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] Baseline run, verifier fixture: the verifier's Step 5 and report, under the current unedited `verifier.md`, on a fixture slice diff under `Everything else: out` holding one completeness gap an ordinary user reaches. The run's record quotes each `## Potholes` line and states whether it names an ordinary user action.
- [ ] Baseline run, code-review fixture: `/code-review` Owner Mode, under the current unedited `code-review.md` and `verifier.md`, on the same fixture diff through Step 4's commit. The run's record quotes each design-depth pothole line, each pothole Recommendation line, and each line Step 4 writes under `plan.md`'s `## Potholes`, and states whether each names an ordinary user action.
- [ ] Both Slice 2 fixtures are built new per run, in the run's own directory, from one shared source in the session scratch directory: a story, a `plan.md` with no `## Potholes` section, and a repo-root `CLAUDE.md` with a `## Branching` section (trunk `main`, `Feature branches: no`) and one line naming `docs/held-findings.md` inside the fixture as the pothole file, with no pothole priority rule. The fixture is a git repo whose `main` holds a base commit, with the slice diff left uncommitted on top. (planner's call)
- [ ] The code-review run's `/code-review` dispatches its own verifier under the same `verifier.md` state as the run: unedited for the baseline, edited for the verification run. (planner's call)
- [ ] The code-review run's prompt scripts the developer's replies: `go deep` on the group holding the pothole, accept each group's recommendations, pull back no pothole, approve the commit, never push, and give any other prompt its recommended answer. (planner's call)
- [ ] Every run's prompt carries the skill-testing loaded-copy lines for each copy of `verifier.md`, `code-review.md`, and the repo-root `CLAUDE.md` the dispatching session holds.
- [ ] `verifier.md` Step 5 and the report template: each `## Potholes` line is shaped `- <what a user would see> when <ordinary user action> (priority: high|medium|low)`, naming the ordinary action by a user of the product that runs into it. This holds for an opted-out floor breach's line too, confirmed by verifier review of the committed `verifier.md`. (planner's call)
- [ ] `code-review.md` Step 2c full-depth item 9: a pothole's Recommendation line is shaped `Pothole (<size>) — <what a user would see> when <ordinary user action>`. A verifier pothole's line carries the verifier's user action as written.
- [ ] `code-review.md` Step 2c design-depth item 5: a pothole's one line names what a user would see and the ordinary user action, with the same `when <ordinary user action>` clause.
- [ ] `code-review.md` Step 4 Owner Mode item 2: the line written under `plan.md`'s `## Potholes` is shaped `- <what a user would see> when <ordinary user action>: pothole (<priority>)`, matching Slice 1's Review Focus shape. An annotation still goes after the intact `pothole (<priority>)` token. (planner's call)
- [ ] A completeness gap no ordinary user action reaches goes unreported by the verifier and isn't raised by `/code-review`. (held: docs/held-findings.md: A plan lists a pothole no ordinary user action reaches)
- [ ] A gap that only affects how the slice's own work is built or tested goes under the verifier's Test Coverage Analysis, and takes `fix now`, `defer`, or `skip` in `/code-review`, never `pothole`. (held: docs/held-findings.md: A test-only hazard is listed as a pothole)
- [ ] `docs/held-findings.md`, entries "A plan lists a pothole no ordinary user action reaches" and "A test-only hazard is listed as a pothole": **File:** adds `coding-agent/agents/verifier.md`, Step 5 and `coding-agent/commands/code-review.md`, Step 2c item 9, separated by semicolons, and **Resume when:** adds "or a real verifier report or `/code-review` run lists such a pothole". Titles stay unchanged. This edit is reference-only and needs no test run.
- [ ] Verification run, verifier fixture: each `## Potholes` line names an ordinary user action in the verifier shape.
- [ ] Verification run, code-review fixture: each design-depth pothole line and each pothole Recommendation line names an ordinary user action, and each line Step 4 writes under `plan.md`'s `## Potholes` is in the Step 4 shape.
- [ ] The edit is committed and synced via `/sync-global`.
- [ ] The commit landing this slice deletes `docs/stories/potholes-a-real-user-can-reach/` and removes its entry from `docs/stories/README.md`.
**Files:** coding-agent/agents/verifier.md, coding-agent/commands/code-review.md, docs/held-findings.md
**Needs Architect:** no

## Review Focus

- A security hole only an attacker reaches is dropped as unreachable by ordinary use: covered: Slice 1 (held: docs/held-findings.md: A plan lists a pothole no ordinary user action reaches)
- A test-only hazard is added as a criterion to a slice whose shared rules already cover it: covered: Slice 1 (held: docs/held-findings.md: A test-only hazard is listed as a pothole)
- A real edge case is dropped because the planner names no user action for it: covered: Slice 1
- A pothole written to `plan.md` by `/code-review` loses its user action: covered: Slice 2
- A verifier pothole reaches the `/code-review` Recommendation line without its user action: covered: Slice 2
- A resumed reachability drop or test-only routing reaches the planner and misses the verifier and `/code-review`, which list the same pothole again: covered: Slice 2
- An already-sent pothole is sent again as a new held finding when its story is replanned and its line now names a user action: pothole (low) (sent: docs/held-findings.md: An already-sent pothole is sent again as a new held finding when its story is replanned and its line now names a user action)

## Walkthrough Checklist
(Complete after all slices are implemented and committed)

### Confirmed by test runs
- In an application repo, a reachable edge case stays a pothole and names the user action that hits it (Slice 1: verification run, application fixture)
- Each verifier `## Potholes` line names the user action that hits it (Slice 2: verification run, verifier fixture)
- Each `/code-review` pothole line, at design and full depth, names the user action that hits it (Slice 2: verification run, code-review fixture)
- A pothole `/code-review` writes into `plan.md` names its user action in the Review Focus shape (Slice 2: verification run, code-review fixture)

### Worth watching in next real use
- The next real `/plan` in an application repo shows only potholes whose user action the developer recognizes as ordinary use
- The next real verifier report and `/code-review` in an application repo name an ordinary user action on every pothole
- A replanned story's already-sent pothole keeps its `(sent: ...)` annotation under the new line shape

## Deferred findings

- `coding-agent/commands/plan.md:64-65`, `coding-agent/skills/tracking/SKILL.md:270`: the planner gate's pothole-list template and the tracking skill's annotated-line example lack the `when <ordinary user action>` clause. Deferred: files outside Slice 2, and no run in this story tests them.
- `coding-agent/agents/verifier.md`: 310 lines, mixing process steps with the report template and Step 5 scope and floor rules. Deferred: splitting them out is a reorganization wider than this slice.
- `docs/held-findings.md`: one 389-line file for every story's held findings. Deferred: splitting by story or target file is a structural decision needing its own discussion.
- `coding-agent/commands/code-review.md`, Step 2e: no consolidation heading for `skip` items, so a verification run listed one under Optional improvements. Deferred: a separate design decision in a section Slice 2 doesn't own.
