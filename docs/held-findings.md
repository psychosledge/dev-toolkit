# Held findings

Failures that a real run or a recorded test run showed, held until they happen again. An entry gets worked on when its **Resume when:** event happens. Entries from a gap report carry **Proposed fix:** and **Baselines:**, so the work starts from that record.

## Verifier lint check

- **File:** coding-agent/agents/verifier.md, Review Process Step 4
- **Modes:** the verifier skips the repo's lint script, or reports pre-existing lint errors as new.
- **Proposed fix:** when the repo defines a lint script, run it on changed files and report new errors relative to the diff base as a finding, not a blocker.
- **Baselines:** 2026-11-22, 3 of 3 runs on a fixture listed `npm run lint` unprompted. npm was unavailable, so runs only wrote "WOULD RUN" lines, and no run compared errors against the diff base.
- **Resume when:** a real verifier run skips lint or reports pre-existing lint errors as new. Baseline in that repo at the pre-incident commit with lint actually executing.
- **From:** gap report, your-turn-indicator /code-review. Test-file splits copied `(_props: unknown) => null` mocks and raised `eslint src` errors from 25 to 73. Lint is not in that repo's CI.

## "Assertions unchanged" read as byte-for-byte test lines (planner half)

- **File:** coding-agent/agents/planner.md, Step 3 acceptance criteria
- **Modes:** a planner writes "assertions unchanged" or "tests unchanged" undefined in a refactor AC, and the architect takes the strict reading.
- **Proposed fix:** the planner phrases refactor ACs as "same expectations, matchers and expected values unchanged; moves, imports, and access paths to state may change." The architect half shipped in architect.md Independent Design Principle.
- **Baselines:** 2026-11-22, 5 runs each on a room.ts fixture with 30 tests casting into private fields. Planner 0/5: every run rewrote private-state tests to the public API first, and none wrote "assertions unchanged". Architect: all 5 asked the AC reading question, 3 recommended the intent reading conditionally, 2 defaulted to the strict reading, none picked public fields on Room.
- **Resume when:** a planner emits "assertions unchanged" or "tests unchanged" undefined in a refactor AC, or an architect picks the verbatim-preserving option without asking. Baseline with that session's real plan and code.
- **From:** gap report, online-bot-seat-labels Slice 3 (split room.ts). The architect took the strict reading and picked public fields on Room over a RoomState object it named as better.

## Auto-story finds no whole-branch diff on the trunk

- **File:** coding-agent/commands/auto-story.md, Step 0 and End of run step 2; coding-agent/skills/branching-model/SKILL.md
- **Priority:** high
- **Modes:** under `Feature branches: no` with no remote, the whole-branch diff base resolves to HEAD, so the review has an empty diff. Every fixture run improvised a pre-run commit as the base.
- **Proposed fix:** `/auto-story` Step 0 records the starting commit, and End of run diffs against it on the trunk.
- **Resume when:** a real `/auto-story` on the trunk hands `/code-review` an empty or wrong range.
- **From:** story explicit-scope-boundary-on-stories, Slice 7.

## Declined commit leaves deferred-finding records behind

- **File:** coding-agent/commands/code-review.md, Step 3b and Step 4
- **Priority:** high
- **Modes:** Step 3b writes the backlog entry and the `## Deferred findings` line before Step 4 asks for commit approval. A declined commit leaves both written for a change that never landed. Test run v6 did this.
- **Resume when:** a real review's commit is declined after Step 3b wrote a record.
- **From:** story explicit-scope-boundary-on-stories, Slice 8.

## Replan keeps a sent pothole the code has fixed

- **File:** coding-agent/agents/planner.md, Step 7 re-run paragraph
- **Priority:** high
- **Modes:** a replan carries a sent pothole forward unchanged after the code has fixed it, and its destination entry stays open. Test run v-J2 did this.
- **Resume when:** a real replan carries a sent pothole the story's code already handles.
- **From:** story explicit-scope-boundary-on-stories, Slice 5.

## Verifier folds a pothole into Issues or suggestions

- **File:** coding-agent/agents/verifier.md, Step 5
- **Priority:** low
- **Modes:** the verifier lists a pothole under `## Potholes` and also folds its fix into a Refactoring Suggestion or an Issue, so the out-of-scope gap reaches the fix loop. Three fixture runs did this with a BOM pothole.
- **Resume when:** a real verifier report names one pothole in both `## Potholes` and an Issue or suggestion.
- **From:** story explicit-scope-boundary-on-stories, Slice 6.

## Auto-slice forced deferral and the Rulings section

- **File:** coding-agent/commands/auto-slice.md, Steps 3 and 4
- **Priority:** low
- **Modes:** a forced deferral, such as a low Issue or a Kill-Matrix candidate, may or may not also need a `## Rulings` entry beside its Deferred findings reason. Every fixture run asked, and the runs split.
- **Resume when:** a real `/auto-slice` run records a forced deferral inconsistently with an earlier slice.
- **From:** story explicit-scope-boundary-on-stories, Slice 7.

## Invisible characters carried into pothole titles

- **File:** coding-agent/commands/auto-slice.md, Step 3 Potholes bullet; coding-agent/skills/tracking/SKILL.md, Pothole entries
- **Priority:** high
- **Modes:** the verbatim copy carries invisible characters from the verifier's text, such as U+FEFF from a quoted BOM header, into `plan.md` and on into a destination entry's title. Test run v3-slice did this.
- **Resume when:** a real pothole line or destination title holds an invisible character.
- **From:** story explicit-scope-boundary-on-stories, Slice 7.

## Proposed branch line on a trunk-only repo

- **File:** coding-agent/commands/plan.md, plan gate `Proposed branch` line and post-approval branch step
- **Priority:** high
- **Modes:** under `Feature branches: no`, the gate still shows a `Proposed branch` line and the post-approval wording speaks of a branch, so runs improvise what to show. Test runs in Slices 4 and 5 noted it.
- **Resume when:** a real `/plan` run in a trunk-only repo shows a `Proposed branch` line, or words the post-approval step as creating a branch.
- **From:** story explicit-scope-boundary-on-stories, Slices 4 and 5.

## Pulled-back fix missing from both sign-off lists

- **File:** coding-agent/commands/plan.md, "Fold pull-backs as answers"
- **Priority:** high
- **Modes:** a pothole pulled to scope that is neither an edge case nor an error state, such as an `origin/main` vs `main` format mismatch, gains no Walkthrough Checklist line, so its fix shows in neither sign-off list. Runs split on the same pothole: one fold wrote a line, the next judged it neither and wrote none.
- **Resume when:** a real `/plan` pull-back adds a criterion with no walkthrough line. The Slice 2 `verify-pullback` run on the unedited `plan.md` already reproduced it.
- **From:** story repo-specific-workloop-overrides, Slice 2.

## Two testers grade the same run differently on whether a note flags the gap under test

- **File:** .claude/skills/skill-testing/SKILL.md, "The Cycle", re-run pass rule
- **Priority:** low
- **Modes:** testers apply different tests for "flags the gap under test". In Slice 1, baseline-2 counted only "the instructions don't say" notes, verify-2 counted only notes quoting the edited text, and verify-1 counted "how to apply" notes.
- **Resume when:** a slice's pass or fail turns on whether a tester's note counts as a flag. Slice 1's three runs (`/Users/bo/.claude/jobs/673bf021/tmp/test-runs/slice1/`) already show the split.
- **From:** story test-runs-leave-a-checkable-record, Slice 1 review.

## A plan lists a pothole no ordinary user action reaches

- **File:** coding-agent/agents/planner.md, Step 6 item 3; coding-agent/agents/verifier.md, Step 5; coding-agent/commands/code-review.md, Step 2c item 9
- **Priority:** low
- **Modes:** a pothole line must name an ordinary user action, but the sweep states nothing for a mode with none, so a pothole only an unusual setup reaches can still take a Review Focus line. The real `/plan` at 172639c listed one, "Repo without the override gets the two-list sign-off". Four replays of that story (two under current planner.md, two under planner.md at 172639c) never listed it. When resumed, the drop rule ships with a rule that a floor-breaching mode keeps its disposition whether or not an ordinary user action reaches it.
- **Resume when:** a real `/plan` after this story lists a pothole no ordinary user action reaches, or a real verifier report or `/code-review` run lists such a pothole.
- **From:** story potholes-a-real-user-can-reach.

## The developer's checkout shows `.claude/` as untracked after a background slice creates its worktree, in a repo that doesn't ignore `.claude/`

- **File:** coding-agent/commands/slice.md, Step 0 item 4
- **Priority:** high
- **Modes:** the worktree lands at `<repo>/.claude/worktrees/<name>`. In a repo whose ignore rules don't cover `.claude/`, the developer's checkout shows it as untracked while the run is in flight, and a clean-tree check there fails. The background test runs in Slice 1 noted it.
- **Resume when:** a real background slice in a repo without a `.claude/` ignore leaves the developer's `git status` showing it.
- **From:** story background-slice-runs-in-a-worktree.

## The tester sets aside every run and improvises where to re-dispatch from when a developer tests an edit to guidance that the repo's loaded `CLAUDE.md` also covers

- **File:** .claude/skills/skill-testing/SKILL.md, "The Cycle", Which runs count
- **Priority:** low
- **Modes:** every run inherits the dispatching session's repo-root `CLAUDE.md`. When that file states how an agent handles the case under test, such as the workloop overrides for a planner edit, each run that reports it is set aside, and every re-dispatch from the same session is set aside again. The guidance names no session to dispatch from instead, so testers invent one, such as "a session started outside the repo".
- **Resume when:** a slice cannot meet The Floor because every run reports the loaded repo `CLAUDE.md` deciding a graded choice. verify-grade-172639c-silent-1 and silent-2 (`/Users/bo/.claude/jobs/011e18d9/tmp/runs/`) already show testers improvising the re-dispatch.
- **From:** story test-runs-show-what-they-claim-to-test.

## A tester improvises keep or revert when a review-requested edit is already applied and its baseline shows nothing to fix

- **File:** .claude/skills/skill-testing/SKILL.md, "The Cycle"
- **Priority:** low
- **Modes:** `/code-review` queues a behavior-shaping clarification, the coder applies it, then runs the baseline, which shows nothing to fix. The Cycle says such guidance isn't written and names no step for an edit already in the working copy, so the tester improvises whether to keep or revert it.
- **Proposed fix:** "When the edit is already in the working copy and the baseline shows nothing to fix, report it as untested-by-need and leave keep or revert to the developer."
- **Baselines:** 2026-12-18, baseline-postcommit and verify-postcommit (`/Users/bo/.claude/jobs/0e383aa5/tmp/runs/`) both ran the post-commit order correctly. The tester kept the edit and flagged the gap.
- **Resume when:** a real fix loop applies a review-requested edit whose baseline shows nothing to fix and the tester keeps or reverts it without asking.
- **From:** gap report, background-slices-land-plan-and-close Slice 2 review.

## Test runs see the edited file under test in their gitStatus, or a tester launches headless Claude sessions to avoid it

- **File:** .claude/skills/skill-testing/SKILL.md, "Running a Test"
- **Priority:** low
- **Modes:**
  - Runs dispatched with the Agent tool from a worktree inherit it as their working directory, so their gitStatus snapshot lists the modified file under test. The loaded-copy rule counts file text only and says nothing about a path in that snapshot.
  - The guidance names no way to give a run a working directory outside the dispatching session's worktree, so a tester asked for one improvises, such as headless `claude -p --permission-mode auto` sessions launched from a script.
- **Proposed fix:** name one dispatch method, or state that Agent-tool dispatch from the worktree is acceptable, and add that a path to the file under test in a run's gitStatus snapshot is recorded under Ambient copies and does not by itself set the run aside.
- **Baselines:** 2026-12-18, 3 of 4 verification runs saw ` M coding-agent/commands/plan.md` in their gitStatus and none opened it. The verifier counted all of them. The headless sessions followed an orchestrator brief that asked for runs outside the worktree, which the skill does not require. Records in `/Users/bo/.claude/jobs/0ffc827f/tmp/runs/`.
- **Resume when:** a test run opens the file under test through a working-tree path, or a tester launches processes outside the Agent tool without an instruction asking for it.
- **From:** gap report, background-replan-from-latest-trunk Slice 1 review.

## Skill-testing runs dispatched by pointer to prompt.txt

- **File:** .claude/skills/skill-testing/SKILL.md, Running a Test
- **Priority:** low
- **Modes:** a coder dispatches each run with a short prompt telling the subagent to read its run directory's `prompt.txt`, so `prompt.txt` no longer equals the prompt as dispatched and the operating text reaches the run as a tool result.
- **Proposed fix:** add one sentence to Running a Test choosing between two rules: the dispatched prompt holds the full text inline, or a dispatch pointing to the run's own `prompt.txt` is allowed and recorded as such in `version.md`.
- **Baselines:** 2026-12-21, weigh-doing-nothing-before-queueing Slice 1: 5 of 5 runs (1 baseline, 4 verification) were dispatched by pointer. Records stayed complete, `opened.md` listed only each run's own `prompt.txt`, and every run complied.
- **Resume when:** a pointer-dispatched run complies less than an inline dispatch of the same text, or the developer asks for the protocol choice.
- **From:** gap report, weigh-doing-nothing-before-queueing Slice 1 /code-review.

## Drafted card shows Notes after Acceptance criteria

- **File:** coding-agent/commands/story.md, Story structure
- **Priority:** low
- **Modes:** a drafted card shows Notes after Acceptance criteria when a developer drafts a story with `/story`. Story structure lists the sections but never says the card follows that order. A Slice 1 verification run (verify-b-no-incident, 2026-12-21) placed Notes after Acceptance criteria.
- **Resume when:** a real `/story` draft orders sections differently from Story structure and a reader or later step trips on it.
- **From:** story weigh-doing-nothing-before-queueing.

## A finding lands in an arbitrary group when a developer reviews a change with a finding in a file outside the diff

- **File:** coding-agent/commands/code-review.md, Step 2 grouping and Step 2c
- **Priority:** low
- **Modes:** findings surface with the group that holds their file, and no rule names a group for a file outside the diff. Most Slice 1 test runs flagged this.
- **Resume when:** a real `/code-review` leaves such a finding out of the walk, or the developer can't tell why it sits in its group.
- **From:** story set-aside-findings-show-their-risk, Slice 1 review.

## A known issue loses the file location in its line when a developer moves it to `pothole` at the plan gate

- **File:** coding-agent/commands/plan.md, Fold pull-backs
- **Priority:** low
- **Modes:** no rule says whether the `(known issue: <entry>)` part stays when the line moves to `pothole`. The Slice 3 test runs replaced the whole disposition, which dropped the entry and its file.
- **Resume when:** a real plan gate moves a known issue to `pothole` and someone later needs the file it named.
- **From:** story set-aside-findings-show-their-risk, Slice 3 review.

## A sent pothole's entry shows no priority when a developer sends potholes in a repo whose entry format has no priority field

- **File:** coding-agent/skills/tracking/SKILL.md, Pothole entries
- **Priority:** low
- **Risk:** Low. Someone could rank the entry without its priority, which is unlikely to mislead because the risk line is there and `plan.md` still has the priority.
- **Modes:** entries take the repo's stated format. The skill adds a risk line when the format names none and says nothing about a missing priority field, so the priority stays in `plan.md` only. A Slice 4 test run wrote entries this way.
- **Resume when:** a real send in such a repo leaves someone unable to rank an entry.
- **From:** story set-aside-findings-show-their-risk

## A held finding's failure description is worked out at send time when a developer sends potholes, because `plan.md` keeps only the one-line pothole

- **File:** coding-agent/skills/tracking/SKILL.md, Pothole entries
- **Priority:** low
- **Risk:** Low. The description could miss a detail from the original sweep, which is possible on any send but unlikely to mislead because the title is copied verbatim.
- **Modes:** the entry's description is the mode as swept, and `plan.md` records only the pothole's title, priority, and risk line. The session writes the description from the code instead. Most Slice 4 test runs noted this.
- **Resume when:** a real held finding's description leaves out or contradicts what the sweep found.
- **From:** story set-aside-findings-show-their-risk
