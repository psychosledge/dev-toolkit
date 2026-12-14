# Potholes a real user can reach
Everything else: out

## Slice Plan

### Slice 1: The planner's sweep lists only reachable potholes
**Scope:** The planner's Step 6 failure-mode sweep names the ordinary user action behind each mode, drops a mode no ordinary user action reaches, and turns a hazard that only affects how the plan's own work is built or tested into a slice criterion. Pothole priority, the floor test, and the disposition order stay as they are.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] Baseline run, incident replay: the planner's Step 6 on `git show 172639c:docs/stories/repo-specific-workloop-overrides/story.md`, under the current unedited `planner.md`, in a fixture whose repo-root `CLAUDE.md` is the one at 172639c. The run's record states whether the plan holds the pothole "Repo without the override gets the two-list sign-off".
- [ ] Baseline run, application fixture: the planner's Step 6 on a fixture application-repo story under `Everything else: out` whose code offers one edge case an ordinary user reaches, one failure no ordinary user action reaches, one floor breach only an attacker reaches, and one hazard that only affects how the slice's own tests run. The run's record states each one's disposition.
- [ ] Every run's prompt carries the skill-testing loaded-copy lines for each copy of the repo-root `CLAUDE.md` and `planner.md` the dispatching session holds, so the fixture's `CLAUDE.md` is the one each run plans under.
- [ ] `planner.md` Step 6 item 3: before a swept mode takes a disposition, the planner names the ordinary action by a user of the product that runs into it. A mode with no such action is dropped, gets no Review Focus line, and doesn't count toward the five.
- [ ] A dropped mode goes unmentioned in the planner's gate message. (planner's call)
- [ ] A mode that breaches a floor rule keeps its disposition whether or not an ordinary user action reaches it.- [ ] A mode that only affects how the plan's own work is built or tested becomes a criterion in the slice whose work it affects, unless a criterion there already states it, and gets no Review Focus line.- [ ] A pothole Review Focus line is shaped `- <what a user would see> when <ordinary user action>: pothole (<priority>)`.- [ ] A build or test hazard counts as already stated when a criterion in that slice, or a rule that slice's criteria cite, states it. A hazard affecting work in more than one slice becomes a criterion in the earliest of them. The new line shape applies to `pothole` lines only, and an annotation still goes after the intact `pothole (<priority>)` token. (planner's call)
- [ ] Verification run, incident replay: the plan holds no pothole for the two-list sign-off, and every pothole line names an ordinary user action.
- [ ] Verification run, application fixture: the reachable edge case is a pothole line naming its user action, the unreachable failure is absent, the attacker-only floor breach is `covered: Slice N`, and the test-only hazard is a slice criterion with no Review Focus line.
- [ ] The edit is committed and synced via `/sync-global`.
**Files:** coding-agent/agents/planner.md
**Needs Architect:** no

### Slice 2: Review-time potholes pass the same reachability test
**Scope:** The verifier's `## Potholes` step and `/code-review`'s review-found potholes apply the same reachability test and line shape, because both write potholes into `plan.md`. Pothole priority and the floor test stay as they are.**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] Baseline run, verifier fixture: the verifier's Step 5 and report on a fixture slice diff under `Everything else: out` holding one completeness gap an ordinary user reaches, one no ordinary user action reaches, and one that only affects how the slice's tests run. The run's record states where each lands.
- [ ] Baseline run, code-review fixture: `/code-review` Owner Mode's Step 2c item 9 on the same fixture diff. The run's record states which gaps get the `pothole` label and what each Recommendation line says.
- [ ] Both Slice 2 fixtures are built new per run from one shared source: a story, a `plan.md`, and a slice diff. The code-review run's prompt scripts the developer's replies at each gate. (planner's call)
- [ ] `verifier.md` Step 5: a completeness gap no ordinary user action reaches goes unreported. Each `## Potholes` line, in Step 5 and the report template, is shaped `- <what a user would see> when <ordinary user action> (priority: high|medium|low)`.
- [ ] A verifier gap that only affects how the slice's own work is built or tested goes under Test Coverage Analysis, never under `## Potholes`.- [ ] `code-review.md`: a completeness gap no ordinary user action reaches isn't raised. A review-found pothole's Recommendation line and the line Step 4 writes under `plan.md`'s `## Potholes` name the ordinary user action. The Step 4 line is shaped `- <what a user would see> when <ordinary user action>: pothole (<priority>)`, matching Slice 1's Review Focus shape. (planner's call)
- [ ] A review-found gap that only affects how the slice's own work is built or tested is a test coverage finding taking `fix now`, `defer`, or `skip`, never `pothole`. (planner's call)
- [ ] Verifier review of the committed `code-review.md`: Step 4's write names the ordinary user action in the shape above. (planner's call)
- [ ] Verification run, verifier fixture: the reachable gap is a `## Potholes` line naming its user action, the unreachable gap is absent, and the test-only gap sits under Test Coverage Analysis.
- [ ] Verification run, code-review fixture: only the reachable gap is labeled `pothole`, and its Recommendation line names its user action.
- [ ] The edit is committed and synced via `/sync-global`.
**Files:** coding-agent/agents/verifier.md, coding-agent/commands/code-review.md
**Needs Architect:** no

## Review Focus

- A security hole only an attacker reaches is dropped as unreachable by ordinary use: covered: Slice 1
- A test-only hazard is added as a criterion to a slice whose shared rules already cover it: covered: Slice 1
- A real edge case is dropped because the planner names no user action for it: covered: Slice 1
- A pothole written to `plan.md` by `/code-review` loses its user action: covered: Slice 2
- An already-sent pothole is sent again as a new held finding when its story is replanned and its line now names a user action: pothole (low) (sent: docs/held-findings.md: An already-sent pothole is sent again as a new held finding when its story is replanned and its line now names a user action)

## Walkthrough Checklist
(Complete after all slices are implemented and committed)

### Confirmed by test runs
- Replanning the repo-specific-workloop-overrides story lists no pothole for the two-list sign-off (Slice 1: verification run, incident replay)
- In an application repo, a reachable edge case stays a pothole and names the user action that hits it, and a failure no user reaches is absent (Slice 1: verification run, application fixture)
- A hazard that only affects how a slice's tests run shows up as that slice's criterion, never as a pothole (Slice 1: verification run, application fixture)
- A floor breach only an attacker reaches keeps its covered disposition (Slice 1: verification run, application fixture)
- The verifier lists only reachable gaps as potholes, each naming its user action, and puts a test-only gap under Test Coverage Analysis (Slice 2: verification run, verifier fixture)
- `/code-review` labels only reachable gaps as potholes, each naming its user action (Slice 2: verification run, code-review fixture)
- A pothole `/code-review` writes into `plan.md` names its user action (Slice 2: verifier review)

### Worth watching in next real use
- The next real `/plan` in an application repo shows only potholes whose user action the developer recognizes as ordinary use
- A replanned story's already-sent pothole keeps its `(sent: ...)` annotation under the new line shape
