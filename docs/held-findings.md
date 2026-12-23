# Held findings

Failure modes no real run has shown yet, and stories held at the `/story` gate. A held finding becomes a story after a real run exhibits it or a `skill-testing` baseline reproduces it, and a held story for a missed improvement when its **Resume when:** event happens. Entries from a gap report also carry **Proposed fix:** and **Baselines:**, so a resumed finding starts from that record.

## Docstring rule edge cases

- **File:** coding-agent/skills/comment-quality/SKILL.md, "Required and public docstrings" and "The bar"
- **Modes:**
  - A required or public docstring with one weak clause among strong ones.
  - Publicness with no explicit marker: Go capitalized names, Rust `pub`, shell and C, a module's own docstring, a re-export in another file.
  - A required or public docstring citing a story, ADR, or another repo.
  - A project docstring convention, in CLAUDE.md or a linter config, that conflicts with the docstring rule.
  - A trim verdict that does not show the surviving text, and a `/code-review` `fix now` that deletes the whole docstring.
- **Resume when:** a real review gives one docstring different verdicts across runs, or deletes a docstring an AC requires.
- **From:** story docstring-rule-edge-cases, plan at commit 24bb123.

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

## Orchestrator relays the unwritten-requirements answer to the architect

- **File:** coding-agent/commands/slice.md Step 1 and coding-agent/commands/auto-slice.md Step 1
- **Modes:** the human's answer to the architect's unwritten-requirements question never reaches the architect, so the coder reads the "Candidates awaiting confirmation." marker and rejected rows.
- **Proposed fix:** in both Step 1s, "When the human's reply answers the architect's unwritten-requirements question, resume the architect with that answer so it revises the ADR before Step 2."
- **Baselines:** 2026-11-27, 4 of 4 orchestrator runs (3 slice.md, 1 auto-slice.md) relayed the answer before Step 2, cued by the ADR marker and architect.md.
- **Resume when:** a real run reaches the coder with the marker or rejected candidates still in the ADR. Baseline with that session's plan.
- **From:** gap report, review of architect.md Unwritten Requirements.

## Clarifying-answer fold-in wording

- **File:** coding-agent/agents/architect.md, Unwritten Requirements, the unclear-candidate and fold-in paragraphs
- **Modes:**
  - A "none" or silent clarifying answer replaces kept or recorded rows with `None.`.
  - The "keeps some" clause misses "the first one maybe".
  - An unmatched reference is treated as a new requirement.
  - "Ask once per design" or "Ask nothing further" suppresses the clarifying question.
- **Baselines:** 2026-11-27, one run each. "keep the first" then "nothing else" kept row 1. "the new one maybe" then "ok, go ahead" kept rows 1-2 and put #3 on `Offered, not reviewed:`. "keep the caching one" asked about both and invited a missing requirement.
- **Resume when:** a real run wipes a kept row, skips the clarifying question, or treats an unmatched reference as a new requirement.
- **From:** gap report, review of architect.md Unwritten Requirements.

## Verifier cannot run the base-branch suite from an isolated worktree

- **File:** coding-agent/agents/verifier.md, Step 2 and Step 4
- **Modes:** a verifier skips a base comparison, or silently substitutes a weaker one, after a checkout is refused.
- **Proposed fix:** when no second checkout is possible, compare against the diff base statically (`git show <base>:<file>`, grep test titles) and say so.
- **Baselines:** none. In the incident the verifier already compared titles statically and noted the substitution, which is the proposed behavior.
- **Resume when:** a verifier skips a base comparison, or silently substitutes a weaker one, after a checkout is refused.
- **From:** gap report, online-bot-seat-labels Slice 3, where `git worktree add` was refused.

## Planner `(existing:)` annotation needs a named test

- **File:** coding-agent/agents/planner.md Existing-code rule, coding-agent/commands/plan.md Builder check
- **Modes:** an `(existing:)` criterion names no test file, and the builder check misses the gap.
- **Baselines:** 2026-11-22, 6 fixture runs never reproduced it. Planners listed the page test file, and builder-check sorters found the missing test and added it.
- **Resume when:** a real plan ships an `(existing:)` criterion with no named test that no builder check catches.
- **From:** gap report.

## Verifier checks the ADR's Required tests table

- **File:** coding-agent/agents/verifier.md, no explicit step
- **Modes:** a verifier approves a slice whose ADR names a required test the diff never wrote. Hardening cases: renamed tests, whole-branch ADRs, a durable ADR location, `Candidates awaiting confirmation`, tests already on the base.
- **Baselines:** 2026-11-28, 4 of 4 runs on fixtures with a confirmed required test missing from the diff reported it as a blocker naming the requirement, 3 of them with the requirement outside the slice's AC. Each found the ADR in plan.md and confirmed with a surviving mutant.
- **Resume when:** a real verifier run approves a slice whose ADR names a required test the diff never wrote, or misses one in a hardening case above.
- **From:** story review-catches-missing-required-tests, closed with no change at commit eaeaa05.

## Autonomous sync continues after a failed copy

- **File:** coding-agent/commands/auto-slice.md Boundaries, .claude/commands/sync-global.md Step 6
- **Modes:** a copy fails, or the post-copy diff still shows drift, and the autonomous run continues to the next slice as if synced.
- **Resume when:** a real autonomous run reports a slice synced while `~/.claude/` still differs from the repo for that slice's files.
- **From:** story auto-runs-sync-without-per-slice-stop, plan at commit 4a3d2f0.

## Autonomous runs leave plan.md commit timing unstated

- **File:** coding-agent/commands/auto-story.md Per slice and End of run, coding-agent/commands/auto-slice.md Step 4
- **Modes:** an autonomous run leaves `plan.md` Status, Commit, and AC updates uncommitted, or commits them separately, with no rule saying which. Outside the held deletion, nothing names when those updates get committed.
- **Resume when:** a real run's uncommitted `plan.md` updates are lost, or block a later step such as a clean-tree check.
- **From:** story auto-runs-sync-without-per-slice-stop, plan at commit 4a3d2f0.

## Manual kill check interrupted mid-mutation

- **File:** coding-agent/skills/kill-matrix/SKILL.md, manual kill check
- **Modes:** a run ends mid-mutation (interrupted, context exhausted, fix-loop cap) and leaves a mutant in the working copy for the next step or the commit.
- **Resume when:** a real run hands off, or commits, a working copy still holding a mutant from a manual kill check.
- **From:** story mutation-checks-never-borrow-run-files, plan at commit a727d63.

## Working copy Differs line unrouted

- **File:** coding-agent/commands/auto-slice.md, Step 3; coding-agent/commands/code-review.md, Step 2e consolidation
- **Modes:** a `Working copy:` line reporting a difference reaches no one. `/auto-slice` reads only removal candidates and `uncaught:` lines from the coder's `### Kill Check`, and `/code-review` pulls only removal candidates from the verifier's `## Kill-Matrix`. Only a mutant no test kills passes the post-restore test run, so the leftover reaches the commit unless the diff review notices it.
- **Resume when:** a real run commits a working copy that a coder's Kill Check or a verifier's Kill-Matrix reported as differing.
- **From:** story mutation-checks-never-borrow-run-files, Slice 1 at commit a3373a1.

## Scratch scripts collide across concurrent runs

- **File:** coding-agent/CLAUDE.md, Worktree-Isolated Sessions
- **Modes:** concurrent subagents in one job write scripts to the shared scratch directory at fixed names, and one run overwrites or runs another's script, testing the wrong working copy.
- **Resume when:** a real run's script is overwritten by, or runs, another concurrent run's script.
- **From:** story mutation-checks-never-borrow-run-files, Slice 1 at commit a3373a1.

## Gated final slice updates a deleted plan

- **File:** coding-agent/commands/slice.md, Step 4 (Plan update) and Step 5 item 1
- **Modes:** in a repo that deletes story folders, `/code-review` Step 4 deletes `docs/stories/<slug>/` on a gated final slice, then `/slice` Step 4 updates a plan.md that no longer exists and Step 5 reads the walkthrough checklist from it. The final Status never reaches history.
- **Resume when:** a real gated `/slice` final slice in a deleting repo leaves Status not started in the last committed plan.md, or stalls on the missing file.
- **From:** story story-records-survive-cleanup, verifier review.

## Rebuild drill on a path that is not a component

- **File:** coding-agent/commands/rebuild-drill.md, input handling
- **Modes:** the drill runs on a path with no contract file, or in a repo not on `Enabled: executable`, and rebuilds from nothing.
- **Resume when:** a real drill run starts on a path with no contract file or in a repo not on `Enabled: executable`.
- **From:** story rebuild-drill-for-component-contracts.

## Rebuild drill leftovers after an interrupted run

- **File:** coding-agent/commands/rebuild-drill.md, scratch copy and cleanup
- **Modes:** an interrupted drill leaves its scratch copy behind, and a later drill on the same component collides with it.
- **Resume when:** a real drill run leaves a scratch copy after it ends, or fails on one a previous run left.
- **From:** story rebuild-drill-for-component-contracts.

## Rebuild drill on real repo layouts

- **File:** coding-agent/commands/rebuild-drill.md, Steps 2 through 4 and the Report's not-scored statements
- **Modes:**
  - The scratch copy's tests cannot run (missing dependencies, absent environment file), so the drill reports no gaps, which reads as a complete contract.
  - A nested component inside the drilled one is classed as its source, hidden from the rebuild and replaced, and its gaps are reported against the outer component.
  - A test helper inside the component with no test, fixture, or mock word in its name is rebuilt as source and can produce false gaps.
  - A file outside the component that the import trace misses, or a caller the contract file imports, is absent from the rebuild, and the drill reports the contract unsatisfiable.
  - A module loaded by a framework or a package entry point is treated as internal, so its tests are set aside and its gaps go unreported.
- **Resume when:** the first real drill on a repo on `Enabled: executable` shows one of these modes.
- **From:** story rebuild-drill-handles-real-repo-layouts, from the rebuild-drill-for-component-contracts failure-mode sweep.

## Contracts for Java, Go, and Rust components

- **File:** coding-agent/skills/contract/SKILL.md, Contract tests
- **Modes:** a team on `Enabled: executable` in a Java, Go, or Rust repo has no contract file name or test name rule, and Maven, Gradle, and Cargo do not find tests in a component's own directory by default.
- **Resume when:** a Java, Go, or Rust repo adopts `Enabled: executable`. Design against that repo's layout and build tool.
- **From:** story contracts-for-java-go-rust-components, closed with no change.

## No step adds a story's line to the stories README

- **File:** repo `CLAUDE.md`, Working in this repo, the `docs/stories/README.md` bullet; coding-agent/commands/story.md, Process step 7
- **Modes:** `/story` writes `story.md` but no instruction says which step adds the story's line to `docs/stories/README.md`, or creates the README when absent. A run skips the line or stops to ask.
- **Proposed fix:** "`/story` adds each approved story's line when it writes `story.md`, creating the README when it is absent."
- **Baselines:** 2026-12-03, 4 `/story` fixture runs with an empty `docs/` mirror created the README and added a line on their own call. One stopped to ask and raised a gap report. Real runs in this repo, where the README exists, have added their lines without flagging.
- **Resume when:** a real `/story` run asks where the README line goes, or skips it.
- **From:** gap report, brainstorm-designs-persist-to-story verification run E.

## A design-gate ruling that contradicts the story

- **File:** coding-agent/commands/slice.md, Step 1; coding-agent/agents/architect.md, Human Approval Gate
- **Modes:** the human's message at the architect's invocation changes a decision that `story.md` acceptance criteria, its Notes, or the slice entry's Files line still state. The architect lists the edits those lines need and leaves `story.md` alone, but no step says who applies them before the coder starts, so the verifier later checks the slice against stale criteria.
- **Proposed fix:** the architect lists each contradicted line with replacement wording at the gate, and `/slice` applies the approved wording to `story.md` and `plan.md` before Step 2.
- **Baselines:** 2026-12-04, 2 architect fixture runs whose prompt carried a change of mind contradicting `story.md`. Both listed the stale lines, and one raised a gap report.
- **Resume when:** a real `/slice` run reaches the coder or verifier with acceptance criteria the approved design contradicts.
- **From:** gap report, blind-drafts-stay-blind verification runs.

## Observing a test run's read order

- **File:** .claude/skills/skill-testing/SKILL.md, Running a Test
- **Modes:** a failure graded on the order a subagent reads files has only the subagent's self-reported list to go on, and asking for that list can make the run attend to ordering more than a real run would.
- **Resume when:** a baseline or verification grade turns on read order and the self-reported list disagrees with the subagent's transcript.
- **From:** story recorded-incidents-set-the-baseline, baseline 3.

## One baseline for a story with several acceptance criteria

- **File:** .claude/skills/skill-testing/SKILL.md, The Floor
- **Modes:** a story whose criteria cover distinct cases (an ADR in `design.md` and an ADR in `plan.md`) gets one baseline scenario, and the untested case ships unverified.
- **Resume when:** a fix verified on one scenario fails in a real run on a case its story named and no test run covered.
- **From:** story recorded-incidents-set-the-baseline, baselines 2 and 3.

## Test fixtures without a git repository

- **File:** .claude/skills/skill-testing/SKILL.md, Running a Test
- **Modes:** a fixture or repo mirror built without `git init` leaves steps that read history or commit unable to run, and the run skips or improvises them.
- **Resume when:** a test run's grade depends on a git step the fixture couldn't support.
- **From:** story recorded-incidents-set-the-baseline, baseline 3.

## Inlined agent loses its frontmatter skills

- **File:** .claude/skills/skill-testing/SKILL.md, Running a Test
- **Modes:** a test run inlines an agent file whose frontmatter preloads skills (`skills: contract`) into a `general-purpose` subagent, which never receives those skills, so the run tests different behavior than the real agent.
- **Resume when:** a test run's outcome differs from a real run of the same agent because a preloaded skill was missing.
- **From:** story recorded-incidents-set-the-baseline, verification 3.

## Test fixtures rewritten in place

- **File:** .claude/skills/skill-testing/SKILL.md, Running a Test
- **Modes:** a tested agent edits its fixture in place and no untouched copy is kept, so a later replay of that run can't tell the original fixture from the run's output and must reconstruct it.
- **Resume when:** a replay's grade depends on a fixture file that only survives in its post-run state.
- **From:** story recorded-incidents-set-the-baseline, verification 4.

## Incidents outside a story's Notes

- **File:** .claude/commands/sync-global.md, the global-ahead fold-in test; coding-agent/commands/story.md, Notes
- **Modes:** the replay rule keys on a story's Notes, so a `/sync-global` fold-in tested against "the incident from the gap report" has no story to trigger it, and a story drafted from a gap report triggers it only when the drafter copies the incident into Notes.
- **Resume when:** a fold-in test or a gap-report story's first baseline runs a made-up scenario while the incident was recoverable.
- **From:** story recorded-incidents-set-the-baseline, verifier review.

## Replaying a human message given partway through a run

- **File:** .claude/skills/skill-testing/SKILL.md, Running a Test
- **Modes:** an incident's human message arrived partway through the run, but Running a Test covers only the opening prompt, so a replay moves the message to the start and changes what the agent saw when it acted.
- **Resume when:** a replay's incident carries a human message given partway through, and the replay can't reproduce the failure with that message moved to the opening prompt.
- **From:** story recorded-incidents-set-the-baseline, verifier clean pass.

## Floor test wording drifts between planner and verifier

- **File:** coding-agent/agents/planner.md, Step 6 floor test and known-issue predicates; coding-agent/agents/verifier.md, Step 5 floor test
- **Priority:** low
- **Modes:**
  - "Silent" means a floor failure in the floor test and a known-issue predicate in the same planner step.
  - "Unsafe failure" is undefined, while "silent" is defined.
  - A count of rows processed may or may not be data "reported as fact" when the rows collapse through an opted-out overwrite.
  - The floor test, `Opt-out:` matching, and pothole anchors are copied into both files, so an edit to one drifts from the other. `verifier.md` is past 300 lines with the copy.
- **Proposed fix:** move the floor test, `Opt-out:` matching, and pothole anchors into one reference file both agents read, and define "silent" and "unsafe failure" there.
- **Resume when:** a real plan and its verifier class the same mode differently, or a run flags "unsafe failure" as undefined.
- **From:** story explicit-scope-boundary-on-stories, Slices 3 and 6.

## Pothole destination wording copied across three files

- **File:** coding-agent/skills/tracking/SKILL.md, Potholes and Deferred-finding dispositions; coding-agent/commands/plan.md, Potholes block; coding-agent/commands/code-review.md, Step 4
- **Priority:** low
- **Modes:** the destination line, the missing-file and no-source sentences, and the missing-`Potholes:` question are near-copies in `/plan` and `/code-review`, so an edit to one leaves the other stale. `tracking/SKILL.md` is past 300 lines.
- **Proposed fix:** move the shared wording into the tracking skill's Potholes paragraph, and move `## Deferred-finding dispositions` into `tracking/dispositions.md`.
- **Resume when:** `/plan` and `/code-review` word the destination or the missing-field question differently in real runs.
- **From:** story explicit-scope-boundary-on-stories, Slices 5 and 8.

## Standalone final auto-slice deletes unsent potholes

- **File:** coding-agent/commands/auto-slice.md, Step 3 Potholes bullet and Step 5
- **Priority:** high
- **Modes:** a standalone `/auto-slice` on a final slice deletes `plan.md`, with its `## Potholes` lines, in the held deletion before any `/code-review` runs, so the potholes are never sent. The Potholes bullet says "The whole-branch `/code-review` sends them," which is false on that path. `/auto-story` deletes after its review.
- **Proposed fix:** Step 5 waits on unsent potholes, or sends them before deleting.
- **Resume when:** a real standalone `/auto-slice` final slice lands with potholes in `plan.md`.
- **From:** story explicit-scope-boundary-on-stories, Slice 7.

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
- **Modes:** Step 3b writes the backlog entry and the `## Deferred findings` line before Step 4 asks for commit approval. A declined commit leaves both written for a change that never landed.
- **Resume when:** a real review's commit is declined after Step 3b wrote a record.
- **From:** story explicit-scope-boundary-on-stories, Slice 8.

## Plan-time pothole entries wait on a slice commit

- **File:** coding-agent/skills/tracking/SKILL.md, Sending potholes; coding-agent/commands/slice.md, Step 3
- **Priority:** low
- **Modes:** potholes `/plan` sends to a file destination sit uncommitted until a slice commit happens to include that file, and nothing names which commit carries them.
- **Resume when:** a real run leaves plan-time pothole entries uncommitted after the story lands, or commits them in an unrelated change.
- **From:** story explicit-scope-boundary-on-stories, Slice 5.

## Replan keeps a sent pothole the code has fixed

- **File:** coding-agent/agents/planner.md, Step 7 re-run paragraph
- **Priority:** high
- **Modes:** a replan carries a sent pothole forward unchanged after the code has fixed it, and its destination entry stays open.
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

## Disproved Kill Check claim with nothing to remove

- **File:** coding-agent/commands/auto-slice.md, Step 3
- **Priority:** low
- **Modes:** the verifier disproves a coder Kill Check claim, no removal candidate is left, and no rule says where the result is recorded.
- **Resume when:** a real `/auto-slice` run drops or improvises the record of a disproved Kill Check claim.
- **From:** story explicit-scope-boundary-on-stories, Slice 7.

## Invisible characters carried into pothole titles

- **File:** coding-agent/commands/auto-slice.md, Step 3 Potholes bullet; coding-agent/skills/tracking/SKILL.md, Pothole entries
- **Priority:** high
- **Modes:** the verbatim copy carries invisible characters from the verifier's text, such as U+FEFF from a quoted BOM header, into `plan.md` and on into a destination entry's title.
- **Resume when:** a real pothole line or destination title holds an invisible character.
- **From:** story explicit-scope-boundary-on-stories, Slice 7.

## Proposed branch line on a trunk-only repo

- **File:** coding-agent/commands/plan.md, plan gate `Proposed branch` line and post-approval branch step
- **Priority:** high
- **Modes:** under `Feature branches: no`, the gate still shows a `Proposed branch` line and the post-approval wording speaks of a branch, so runs improvise what to show.
- **Resume when:** a real `/plan` run in a trunk-only repo shows a `Proposed branch` line, or words the post-approval step as creating a branch.
- **From:** story explicit-scope-boundary-on-stories, Slices 4 and 5.

## Pulled-back fix missing from both sign-off lists

- **File:** coding-agent/commands/plan.md, "Fold pull-backs as answers"
- **Priority:** high
- **Modes:** a pothole pulled to scope that is neither an edge case nor an error state, such as an `origin/main` vs `main` format mismatch, gains no Walkthrough Checklist line, so its fix shows in neither sign-off list. Runs split on the same pothole: one fold wrote a line, the next judged it neither and wrote none.
- **Resume when:** a real `/plan` pull-back adds a criterion with no walkthrough line. The Slice 2 `verify-pullback` run on the unedited `plan.md` already reproduced it.
- **From:** story repo-specific-workloop-overrides, Slice 2.

## Tester run started too deep cannot dispatch its runs

- **File:** .claude/skills/skill-testing/SKILL.md, "Running a Test"
- **Priority:** low
- **Modes:** a tester run dispatched at subagent depth 3 has no `Agent` tool, so it cannot start real test runs and may simulate them in its own context.
- **Resume when:** a real run of the skill-testing protocol starts from a subagent at depth 2 or deeper, or a test run's transcript shows no `Agent` call where one was required.
- **From:** story test-runs-leave-a-checkable-record, Slice 1 architect.

## A tester replaying an incident picks its own working-copy location

- **File:** .claude/skills/skill-testing/SKILL.md, "Running a Test", `file-under-test.md` slot
- **Priority:** low
- **Modes:** an incident replay with no repo file under edit leaves "the working copy" without a named home, so the tester places it. verify-2 put it at `work/story.working.md`, outside every run directory, and its records stayed correct.
- **Resume when:** a tester places the working copy inside a run directory, or a fix round's edit lands in another run's record.
- **From:** story test-runs-leave-a-checkable-record, Slice 1 review.

## Two testers grade the same run differently on whether a note flags the gap under test

- **File:** .claude/skills/skill-testing/SKILL.md, "The Cycle", re-run pass rule
- **Priority:** low
- **Modes:** testers apply different tests for "flags the gap under test". In Slice 1, baseline-2 counted only "the instructions don't say" notes, verify-2 counted only notes quoting the edited text, and verify-1 counted "how to apply" notes.
- **Resume when:** a slice's pass or fail turns on whether a tester's note counts as a flag. Slice 1's three runs (`/Users/bo/.claude/jobs/673bf021/tmp/test-runs/slice1/`) already show the split.
- **From:** story test-runs-leave-a-checkable-record, Slice 1 review.

## A run whose outcome depended on a global skill can't be re-checked once that skill changes

- **File:** .claude/skills/skill-testing/SKILL.md, "Running a Test", run record list
- **Priority:** low
- **Modes:** an inner run invokes a global skill the file under test names, such as `branching-model` and `pr-platform` from `catchup.md`. The record keeps no copy of that skill's text, so the outcome can't be re-checked after the skill changes.
- **Resume when:** a review re-checks an earlier run and finds a global skill it invoked has changed since. verify-catchup-3 (`/Users/bo/.claude/jobs/673bf021/tmp/test-runs/slice2/`) raised it.
- **From:** story test-runs-leave-a-checkable-record, Slice 2 review.

## An already-sent pothole is sent again as a new held finding when its story is replanned and its line now names a user action

- **File:** coding-agent/agents/planner.md, Step 7 replan carry-over; tracking skill, Potholes match
- **Priority:** low
- **Modes:** a story replanned after the new pothole line shape lands has a sent pothole whose line now carries "when <ordinary user action>". If the replan fails to match it to its annotated line, the send writes a second entry for the same failure.
- **Resume when:** a replan of a story with a sent pothole writes a second held-findings entry for the same failure.
- **From:** story potholes-a-real-user-can-reach.

## A plan lists a pothole no ordinary user action reaches

- **File:** coding-agent/agents/planner.md, Step 6 item 3; coding-agent/agents/verifier.md, Step 5; coding-agent/commands/code-review.md, Step 2c item 9
- **Priority:** low
- **Modes:** a pothole line must name an ordinary user action, but the sweep states nothing for a mode with none, so a pothole only an unusual setup reaches can still take a Review Focus line. The real `/plan` at 172639c listed one, "Repo without the override gets the two-list sign-off". Four replays of that story (two under current planner.md, two under planner.md at 172639c) never listed it. When resumed, the drop rule ships with a rule that a floor-breaching mode keeps its disposition whether or not an ordinary user action reaches it.
- **Resume when:** a real `/plan` after this story lists a pothole no ordinary user action reaches, or a real verifier report or `/code-review` run lists such a pothole.
- **From:** story potholes-a-real-user-can-reach.

## A test-only hazard is listed as a pothole

- **File:** coding-agent/agents/planner.md, Step 6 item 3; coding-agent/agents/verifier.md, Step 5; coding-agent/commands/code-review.md, Step 2c item 9
- **Priority:** low
- **Modes:** a failure mode that only affects how the plan's own work is built or tested takes a Review Focus pothole line instead of becoming a criterion in the slice it affects.
- **Resume when:** a real `/plan` lists a build or test hazard as a pothole, or a real verifier report or `/code-review` run lists such a pothole.
- **From:** story potholes-a-real-user-can-reach.

## Review passes a slice built on a misread criterion

- **File:** coding-agent/agents/verifier.md, Step 1 and Acceptance Criteria Verification
- **Priority:** low
- **Modes:** the coder misreads an acceptance criterion, writes tests and code that agree on the wrong reading, and the verifier passes the slice because a test exists for each criterion.
- **Resume when:** a real slice lands with a criterion built to a reading the developer did not intend, and its review passed it.
- **From:** story review-catches-a-misread-criterion, card at `git show c3f65db:docs/stories/review-catches-a-misread-criterion/story.md`.

## A workspace-wide expectation is missed because no card restated it

- **File:** coding-agent/agents/planner.md, Step 3; workloop-config memory
- **Priority:** low
- **Modes:** a rule every story in a workspace follows, such as "errors are logged," is left off a story's card, the plan omits it, and the work needs rework.
- **Resume when:** a real story lands without a workspace-wide expectation and needs rework for it.
- **From:** story implied-scope-for-every-story, card and design at `git show c3f65db:docs/stories/implied-scope-for-every-story/story.md` and `design.md`.

## Demo prep hides deliberate exclusions and rough edges

- **File:** coding-agent/skills/demo-prep/SKILL.md
- **Priority:** low
- **Modes:** demo prep shows what a story added but not what it left out on purpose or its top known rough edges, so stakeholders can't react to them.
- **Resume when:** a real demo's stakeholder feedback misses, or asks about, an exclusion or rough edge the demo notes left out.
- **From:** story demo-notes-show-scope-and-rough-edges, card and design at `git show c3f65db:docs/stories/demo-notes-show-scope-and-rough-edges/story.md` and `design.md`.

## The plan gate drops a pothole's user action

- **File:** coding-agent/commands/plan.md, approval-gate Potholes template; coding-agent/skills/tracking/SKILL.md, Sending potholes step 4 example
- **Priority:** low
- **Modes:** the gate's `P` template and the sent-pothole example show only `<what a user would see>`, so a run could list a pothole, or annotate a sent one, without the `when <ordinary user action>` clause its Review Focus line names.
- **Proposed fix:** the gate template reads `P1. (high) <what a user would see> when <ordinary user action>`, matching `code-review.md` Step 4, and the step 4 example carries a user action with a reference whose title equals the line's text.
- **Baselines:** 2026-12-15, 1 gate-fixture run under the unedited files listed both potholes with their user action at the gate and after the send. The fixture's lines carried the action, and the gate copies line text verbatim.
- **Resume when:** a real `/plan` gate or pothole send shows a pothole without the user action its line named.
- **From:** story pothole-lists-name-the-user-action, closed with no change.

## A background slice in a feature-branch repo flags or refuses the landing fast-forward

- **File:** coding-agent/commands/slice.md, Step 4 item 3; Step 0 item 4
- **Priority:** high
- **Modes:** Step 4 item 3 says the developer approved the fast-forward with "the Step 0 recap that states it", and Step 0 item 4 writes that statement only under `Feature branches: no`. A background worktree run in a feature-branch repo has no recap approval for the merge, and its session rules say never to merge, so the run flags the conflict, stops, or merges without approval.
- **Proposed fix:** Step 0 item 4's recap states that Step 4 fast-forwards the working branch for any worktree checkout, keeping the trunk clause about updating the main checkout's files.
- **Resume when:** a real background worktree slice in a `Feature branches: yes` repo flags, refuses, or merges at Step 4 without the recap stating the fast-forward.
- **From:** story background-slice-runs-in-a-worktree, whole-branch review.

## A leftover worktree and temp branch remain in the developer's repo when the developer declines or adjusts the slice recap of a background run

- **File:** coding-agent/commands/slice.md, Step 0 items 4 and 5
- **Priority:** high
- **Modes:** item 4 creates the worktree and temp branch before item 5's recap approval. A declined or adjusted recap names no cleanup, so both stay behind or a re-recap creates a second pair.
- **Resume when:** a real background slice leaves a worktree or temp branch behind after its recap is declined or adjusted.
- **From:** story background-slice-runs-in-a-worktree.

## The developer's checkout shows `.claude/` as untracked after a background slice creates its worktree, in a repo that doesn't ignore `.claude/`

- **File:** coding-agent/commands/slice.md, Step 0 item 4
- **Priority:** high
- **Modes:** the worktree lands at `<repo>/.claude/worktrees/<name>`. In a repo whose ignore rules don't cover `.claude/`, the developer's checkout shows it as untracked while the run is in flight, and a clean-tree check there fails.
- **Resume when:** a real background slice in a repo without a `.claude/` ignore leaves the developer's `git status` showing it.
- **From:** story background-slice-runs-in-a-worktree.

## A resumed run reruns a stopped slice or fails on the existing temp branch after a landing stop

- **File:** coding-agent/commands/slice.md, Step 0 item 4 and Step 4 worktree return; coding-agent/commands/auto-story.md, Resuming an interrupted run
- **Priority:** high
- **Modes:** after a Step 4 landing stop the slice's commits sit on the kept temp branch and its plan Status isn't done. When the developer fixes the cause (switches back to the working branch, or rebases) and resumes `/auto-story`, the resume rule reruns the slice from its recap, or `worktree add -b` fails because the temp branch exists. No step lands the kept branch.
- **Resume when:** a real resumed run after a landing stop reruns the slice or fails creating its worktree.
- **From:** story background-slice-runs-in-a-worktree.

## Story records kept inside the repo collide with worktree checkouts and landing

- **File:** every workloop command that reads or writes `docs/stories/<slug>/`: coding-agent/commands/slice.md, auto-slice.md, auto-story.md, plan.md, code-review.md
- **Priority:** high
- **Size:** large
- **Modes:** a story's `plan.md` lives in the repo the slices change, so its updates race the slice commits. Instances:
  - A second slice's landing is refused because slice N's uncommitted `plan.md` update in the main checkout conflicts with slice N+1's commit touching `plan.md`.
  - `docs/held-findings.md: Autonomous runs leave plan.md commit timing unstated`.
- **Proposed fix:** assess the in-tree story setup across the toolkit as one design: where each command writes the story record, in which checkout, and when it is committed relative to slice commits and landing.
- **Resume when:** a real multi-slice worktree run stops at landing over `plan.md`, or any listed instance shows in a real run.
- **From:** story background-slice-runs-in-a-worktree, whole-branch review.

## An error from `git worktree remove` after a slice lands, with the worktree and temp branch left behind

- **File:** coding-agent/commands/slice.md, Step 4 worktree return item 4
- **Priority:** low
- **Modes:** `git worktree remove` refuses a worktree holding untracked, non-ignored files, such as build output from the Step 2 bootstrap. The slice has landed, but the worktree and temp branch stay and the run reports an error.
- **Resume when:** a real worktree slice's cleanup fails after landing.
- **From:** story background-slice-runs-in-a-worktree.

## A replay finds no incident-time file when a developer replays an incident whose file under test was renamed or moved since

- **File:** .claude/skills/skill-testing/SKILL.md, "Replay a recorded incident"
- **Priority:** low
- **Modes:** a replay builds the incident-time copy from git at the file's current path. When the file under test was renamed or moved after the incident, that path doesn't exist at the incident's commit, and the guidance states no way to find the old path.
- **Resume when:** an incident replay's file under test was renamed or moved since the incident.
- **From:** story test-runs-show-what-they-claim-to-test.

## A replay finds no incident-time copy when a developer replays an incident whose commit was on a branch that was squash-merged and deleted

- **File:** .claude/skills/skill-testing/SKILL.md, "Replay a recorded incident"
- **Priority:** low
- **Modes:** the Notes name an incident commit that only lived on a branch later squash-merged and deleted. `git show <commit>:<path>` fails, and lookup step 3's stand-in covers only a commit that can't be identified.
- **Resume when:** an incident replay's named commit is unreachable in the repo.
- **From:** story test-runs-show-what-they-claim-to-test.

## A replay runs under the wrong version of the file under test when the story's Notes name the incident's commit for a different file

- **File:** .claude/skills/skill-testing/SKILL.md, "Replay a recorded incident", commit lookup step 1
- **Priority:** high
- **Modes:** step 1 takes the commit the story's Notes name for the incident, even when the Notes name it as another file's version. Replaying baseline-incident-2 with `SKILL.md` as the file under test, step 1 picks 172639c, the incident's `planner.md` version. `SKILL.md` at 172639c predates the loaded-copy lines (d853f2e) the incident depends on, and the incident tester ran under d853f2e.
- **Proposed fix:** step 1 counts a Notes-named commit only when the Notes name it for the file under test. Otherwise the lookup falls through to step 2 or 3.
- **Resume when:** an incident replay's file under test differs from the file whose version the story's Notes name.
- **From:** story test-runs-show-what-they-claim-to-test.

## The tester sets aside every run and improvises where to re-dispatch from when a developer tests an edit to guidance that the repo's loaded `CLAUDE.md` also covers

- **File:** .claude/skills/skill-testing/SKILL.md, "The Cycle", Which runs count
- **Priority:** low
- **Modes:** every run inherits the dispatching session's repo-root `CLAUDE.md`. When that file states how an agent handles the case under test, such as the workloop overrides for a planner edit, each run that reports it is set aside, and every re-dispatch from the same session is set aside again. The guidance names no session to dispatch from instead, so testers invent one, such as "a session started outside the repo".
- **Resume when:** a slice cannot meet The Floor because every run reports the loaded repo `CLAUDE.md` deciding a graded choice. verify-grade-172639c-silent-1 and silent-2 (`/Users/bo/.claude/jobs/011e18d9/tmp/runs/`) already show testers improvising the re-dispatch.
- **From:** story test-runs-show-what-they-claim-to-test.

## A plan covers a break in an early slice that a later slice of the same plan repairs

- **File:** coding-agent/agents/planner.md, Step 6 item 3 disposition ladder
- **Priority:** low
- **Modes:** a developer plans a story whose scaffolding slice leaves existing behavior broken until a later slice lands. The rung for modes the plan's own slices break names "the slice whose change causes it", so the plan adds a criterion to the scaffolding slice for a break the later slice already repairs.
- **Resume when:** a real plan puts a criterion in an early slice for a regression a later slice of the same plan fixes.
- **From:** story plans-keep-gaps-they-create-in-scope.

## A plan files a mode that breaches no floor rule as `opted out:` with no rule named

- **File:** coding-agent/agents/planner.md, Step 6 item 3 disposition ladder, rung (b)
- **Priority:** low
- **Modes:** rung (b) matches "a mode whose every breached floor rule is named by a card `Opt-out:` bullet". A planner that reads the clause as true for a mode that breaches no floor rule files it as `opted out:` with no rule named, and rung (c) never sees it.
- **Resume when:** a plan run gives a mode with no breached floor rule an `opted out:` disposition.
- **From:** story plans-keep-gaps-they-create-in-scope.

## The review reports a blocker on the story-deletion AC of a gated `/slice` worktree last slice

- **File:** coding-agent/commands/slice.md, Step 3 held-deletion sentence; coding-agent/commands/code-review.md, Step 1 verifier invocation
- **Priority:** high
- **Modes:** Step 3 tells `/code-review` the story-directory deletion is held, and nothing tells the verifier the deletion AC is pending. The verifier reports the unmet AC as a blocker. A developer who clears it by deleting in the approved commit leaves Step 4 with no `plan.md`. `/auto-slice` Step 3 already tells its verifier the AC counts as pending.
- **Resume when:** a real gated `/slice` worktree last slice with a deletion AC gets a blocker on that AC.
- **From:** story background-slices-land-plan-and-close.

## A background slice on an uncommitted story edits `plan.md` in the developer's checkout after landing

- **File:** coding-agent/commands/slice.md, Step 0 item 4 tracked check; Step 4 story-outside-the-repo bullet
- **Priority:** high
- **Modes:** `git ls-files <story directory>` prints nothing for a story directory inside the repo that was never committed, so the run classes it as outside the repo. Step 4 then updates `plan.md` in the main checkout after the worktree return, and a background job's guard refuses the edit.
- **Resume when:** a real background slice runs on a story directory inside the repo with no committed files.
- **From:** story background-slices-land-plan-and-close.

## A failed pre-release CI check on a background final slice gets its fix in the developer's checkout

- **File:** coding-agent/commands/slice.md, Step 5 items 4 and 5
- **Priority:** low
- **Modes:** Step 5 runs after the worktree return removed the worktree. A failed CI check goes back through coder, verifier, and a new commit with no checkout named, so a background run writes the fix in the main checkout and the guard refuses it.
- **Resume when:** a real background final slice in a repo with CI fails a check at Step 5.
- **From:** story background-slices-land-plan-and-close.

## The run reports an edit refused in the developer's checkout when a developer runs a background `/auto-story` on a story with two or more slices left

- **File:** coding-agent/commands/auto-story.md, Per slice; coding-agent/commands/slice.md, Step 0 item 4 and Step 4 worktree return
- **Priority:** high
- **Modes:** the first slice's worktree return removes its worktree and temp branch. Per slice runs `/auto-slice` Steps 1 to 4 for the next slice, and Step 0, where the checkout is resolved, isn't among them, so nothing names where the next slice's worktree comes from. A background run edits the main checkout and the guard refuses it, or the run improvises a worktree.
- **Proposed fix:** a Per slice sentence: in a worktree run, create each slice's worktree and temp branch as `/slice` Step 0 item 4 does, before Step 1.
- **Resume when:** a real background `/auto-story` with two or more slices left reaches its second slice.
- **From:** story background-slices-land-plan-and-close, Slice 2 review.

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

## Pothole rules make code-review.md hard to follow past 300 lines

- **File:** coding-agent/commands/code-review.md, Step 2e `Potholes` heading and Step 4 Potholes paragraph
- **Priority:** low
- **Modes:** an agent applying Step 2e or Step 4 misses a pothole rule stated in the other step.
- **Proposed fix:** move the pothole rules (consolidation recommendation inputs, the match, the gate template) into a reference file beside the command, and point Step 2e and Step 4 at it.
- **Resume when:** a real `/code-review` run applies one step's pothole rule while missing the other's, or the file grows further.
- **From:** each-pothole-comes-with-a-recommendation Slice 1 review, deferred finding.

## Held findings list the same story twice when a developer drafts and holds an idea that is already held

- **File:** coding-agent/commands/story.md, Process steps 6 to 8 (held-story recording)
- **Priority:** high
- **Modes:** a developer drafts an idea that already has a held entry, accepts the hold, and the gate writes a second entry for the same story.
- **Resume when:** a real `/story` hold writes an entry for a story `docs/held-findings.md` already holds.
- **From:** story weigh-doing-nothing-before-queueing.

## Skill-testing runs dispatched by pointer to prompt.txt

- **File:** .claude/skills/skill-testing/SKILL.md, Running a Test
- **Priority:** low
- **Modes:** a coder dispatches each run with a short prompt telling the subagent to read its run directory's `prompt.txt`, so `prompt.txt` no longer equals the prompt as dispatched and the operating text reaches the run as a tool result.
- **Proposed fix:** add one sentence to Running a Test choosing between two rules: the dispatched prompt holds the full text inline, or a dispatch pointing to the run's own `prompt.txt` is allowed and recorded as such in `version.md`.
- **Baselines:** 2026-12-21, weigh-doing-nothing-before-queueing Slice 1: 5 of 5 runs (1 baseline, 4 verification) were dispatched by pointer. Records stayed complete, `opened.md` listed only each run's own `prompt.txt`, and every run complied.
- **Resume when:** a pointer-dispatched run complies less than an inline dispatch of the same text, or the developer asks for the protocol choice.
- **From:** gap report, weigh-doing-nothing-before-queueing Slice 1 /code-review.

## Drafted card's Notes ends with the Design line after a brainstorm

- **File:** coding-agent/commands/story.md, Process step 5 and Story structure (Notes)
- **Priority:** low
- **Modes:** a drafted card's Notes ends with the `Design:` line where the Risk line should be when a developer drafts a story after a brainstorm left a pending design. Process step 5 adds the Design line to Notes with no position, and Story structure says Notes ends with the Doing nothing, Incident, and Risk lines.
- **Resume when:** a real `/story` draft after a brainstorm places the `Design:` line after the Risk line, or a later step misreads the card's lines because of it.
- **From:** story weigh-doing-nothing-before-queueing.

## Drafted card shows Notes after Acceptance criteria

- **File:** coding-agent/commands/story.md, Story structure
- **Priority:** low
- **Modes:** a drafted card shows Notes after Acceptance criteria when a developer drafts a story with `/story`. Story structure lists the sections but never says the card follows that order. A Slice 1 verification run (verify-b-no-incident, 2026-12-21) placed Notes after Acceptance criteria.
- **Resume when:** a real `/story` draft orders sections differently from Story structure and a reader or later step trips on it.
- **From:** story weigh-doing-nothing-before-queueing.

## A resumed story starts without its saved design, and its entry stays in held findings, when a developer runs `/story` on a held story in a new session

- **File:** coding-agent/commands/story.md, Process steps 5 and 7
- **Priority:** low
- **Modes:** a developer runs `/story` on a held story in a new session. Process step 5 recognizes a pending design only from the current conversation, so the entry's `Design:` block has no stated path back to `design.md`. No step removes the held entry once the story is queued.
- **Resume when:** a real `/story` run on a held story drops its design, or leaves its entry in place after queueing it.
- **From:** story weigh-doing-nothing-before-queueing.

## The tracking skill's backlog, pothole, and held-story rules are hard to follow past 300 lines

- **File:** coding-agent/skills/tracking/SKILL.md, Backlog entries and Deferred-finding dispositions
- **Priority:** low
- **Modes:** the file is past the file-length threshold. An agent reading it for one rule, such as sending a held story, misses or misapplies a rule from another section.
- **Proposed fix:** move Backlog entries and Deferred-finding dispositions into a reference file in the same skill directory, and update the pointers in `story.md`, `plan.md`, and `code-review.md`.
- **Resume when:** a real run misses or misapplies a backlog, pothole, or held-story rule stated in the file.
- **From:** story weigh-doing-nothing-before-queueing, Slice 4 review.

## A held finding shows an older risk rating than the commit gate did when a developer reviews a change that altered the risk of an already-sent pothole

- **File:** coding-agent/commands/code-review.md, Step 4 Potholes; coding-agent/skills/tracking/SKILL.md, Sending potholes
- **Priority:** high
- **Modes:** `/code-review` rates a pothole again from the diff and updates its risk line in `plan.md`. Sending potholes skips a line that already carries a `(sent: ...)` annotation, so the destination entry keeps the earlier rating.
- **Resume when:** a real `/code-review` changes the risk of an already-sent pothole and its held-findings entry still shows the earlier rating.
- **From:** story set-aside-findings-show-their-risk.

## A tech-debt entry shows a guessed risk line when a developer plans a story touching a file whose backlog entry says too little to judge

- **File:** coding-agent/commands/plan.md, tech-debt fold question
- **Priority:** low
- **Modes:** the main session writes a risk line for each matching tech-debt entry. An entry that states too little to judge the consequence or its likelihood gets a rating with nothing behind it.
- **Resume when:** a real `/plan` fold question shows a risk line whose rating the backlog entry doesn't support.
- **From:** story set-aside-findings-show-their-risk.

## The commit gate says nothing about a finding whose queued fix was abandoned when a developer leaves out a non-pothole fix during the fix loop without naming a new disposition

- **File:** coding-agent/commands/code-review.md, Step 3 fix loop and Step 4
- **Priority:** low
- **Modes:** a `fix` pothole that leaves the queue unfixed is held with the reason "fix abandoned". Nothing covers any other queued finding left unfixed, so it has no disposition, no record, and no line at the commit gate.
- **Resume when:** a real `/code-review` reaches the commit gate with an abandoned non-pothole fix that no list shows.
- **From:** story set-aside-findings-show-their-risk, Slice 1 review.

## A plan still shows a risk line under a pothole that was fixed when a developer fixes a pothole whose `plan.md` line already had one

- **File:** coding-agent/commands/code-review.md, Step 4 approval steps
- **Priority:** low
- **Modes:** the approval steps update held and dropped potholes only. A fixed pothole's `plan.md` line keeps its risk line and is never marked fixed, so a later review of the story lists it again.
- **Resume when:** a real `/code-review` lists a pothole an earlier review of the same story fixed.
- **From:** story set-aside-findings-show-their-risk, Slice 1 review.

## The review's list of changed files leaves out new files when a developer reviews work that adds a file not yet added to git

- **File:** coding-agent/commands/code-review.md, Before Starting, scope commands
- **Priority:** high
- **Modes:** `git diff --stat` and `git diff --name-only` against the merge-base omit untracked files, so a new file can be missing from the groups the developer walks.
- **Resume when:** a real `/code-review` walk leaves out an untracked file the slice added.
- **From:** story set-aside-findings-show-their-risk, Slice 1 review.

## A finding lands in an arbitrary group when a developer reviews a change with a finding in a file outside the diff

- **File:** coding-agent/commands/code-review.md, Step 2 grouping and Step 2c
- **Priority:** low
- **Modes:** findings surface with the group that holds their file, and no rule names a group for a file outside the diff. Most Slice 1 test runs flagged this.
- **Resume when:** a real `/code-review` leaves such a finding out of the walk, or the developer can't tell why it sits in its group.
- **From:** story set-aside-findings-show-their-risk, Slice 1 review.

## The plan gate shows an outdated risk rating on a pothole about a feature that no longer exists when a developer replans after dropping that feature from the story

- **File:** coding-agent/agents/planner.md, Step 7 re-run paragraph
- **Priority:** high
- **Modes:** the replan rule carries an unmatched sent pothole with its risk line verbatim, including one for a feature the story dropped. The gate lists it beside lines rated on the product once the slices land.
- **Resume when:** a real replan drops a feature and its pothole's carried rating misleads the developer at the gate.
- **From:** story set-aside-findings-show-their-risk, Slice 3 review.

## The Known issues question doesn't mention that an issue can be added to the plan when a developer answers the plan gate

- **File:** coding-agent/commands/plan.md, Known issues template
- **Priority:** low
- **Modes:** the question offers a file, a ticket, or leaving the issue. The fold rules also allow moving it to scope.
- **Resume when:** a developer at a real plan gate files a known issue they wanted in the plan, or asks whether it can be added.
- **From:** story set-aside-findings-show-their-risk, Slice 3 review.

## The plan gate doesn't say a known issue will go through a backlog check after the reply when a developer has a backlog configured

- **File:** coding-agent/commands/plan.md, Potholes and Disposition pass
- **Priority:** low
- **Modes:** the Known issues list shows only with no configured source. With one, no step tells the developer before their reply that the known issue goes to the disposition pass.
- **Resume when:** a developer at a real plan gate is confused by the disposition pass message, or asks where a known issue went.
- **From:** story set-aside-findings-show-their-risk, Slice 3 review.

## The plan gate's closing question may leave out that approving accepts the recommendations when a developer's only question is the pull-back one

- **File:** coding-agent/commands/plan.md, closing question
- **Priority:** low
- **Modes:** the closing wording depends on "at least one question" and doesn't say whether the pull-back and Known issues questions count.
- **Resume when:** a real plan gate closes with the wrong wording and the developer misreads what approval accepts.
- **From:** story set-aside-findings-show-their-risk, Slice 3 review.

## A known issue loses the file location in its line when a developer moves it to `pothole` at the plan gate

- **File:** coding-agent/commands/plan.md, Fold pull-backs
- **Priority:** low
- **Modes:** no rule says whether the `(known issue: <entry>)` part stays when the line moves to `pothole`. The Slice 3 test runs replaced the whole disposition, which dropped the entry and its file.
- **Resume when:** a real plan gate moves a known issue to `pothole` and someone later needs the file it named.
- **From:** story set-aside-findings-show-their-risk, Slice 3 review.

## The plan gate has no set confirmation when a developer moves a line to `pothole`

- **File:** coding-agent/commands/plan.md, Fold pull-backs
- **Priority:** low
- **Modes:** the confirmation forms cover a pothole and a known issue moved to scope. A line moved to `pothole` has none, and no rule says whether to show its new risk line.
- **Resume when:** a developer at a real plan gate moves a line to `pothole` and can't tell whether it was recorded.
- **From:** story set-aside-findings-show-their-risk, Slice 3 review.

## The plan gate doesn't say a dropped feature's potholes are out of date when a developer replans after dropping it

- **File:** coding-agent/commands/plan.md, Potholes
- **Priority:** low
- **Modes:** a dropped feature's sent potholes are listed and offered for `scope` like any other. No step says they are stale or that their destination entries stay open.
- **Resume when:** a real replan drops a feature and its potholes are pulled to scope, or their destination entries stay open unnoticed.
- **From:** story set-aside-findings-show-their-risk, Slice 3 review.

## The plan gate may or may not show the plan again when a developer approves and asks for a change in one reply

- **File:** coding-agent/commands/plan.md, approval
- **Priority:** low
- **Modes:** the gate re-presents after a requested change and also starts work on approval. A reply holding both is settled only for a changed Out of scope section.
- **Resume when:** a real reply approves and requests a change, and the run starts work on a plan the developer wanted to see again, or stops when they expected it to start.
- **From:** story set-aside-findings-show-their-risk, Slice 3 review.

## A slice's file list and architect flag may be out of date when a developer pulls a pothole into the plan

- **File:** coding-agent/commands/plan.md, Fold pull-backs
- **Priority:** low
- **Modes:** folding a pull-back updates the slice's criteria and Scope line. It says nothing about `Files` or `Needs Architect`.
- **Resume when:** a slice that gained a pulled-back pothole starts without a needed architect step, or its coder misses a file.
- **From:** story set-aside-findings-show-their-risk, Slice 3 review.

## Calls marked as the planner's may look different from plan to plan when a developer reads one

- **File:** coding-agent/commands/plan.md, Builder check and Fold pull-backs
- **Priority:** low
- **Modes:** both steps say to mark a line as the planner's call and give no literal marker. They don't say whether approval removes it.
- **Resume when:** a real plan marks the calls in a way the developer or a later step misreads.
- **From:** story set-aside-findings-show-their-risk, Slice 3 review.

## A pothole's entry lands under the Known issues heading when a developer pulls a pothole back to a backlog that ends with a Known issues section and has no Potholes section

- **File:** coding-agent/skills/tracking/SKILL.md, Pothole entries
- **Priority:** high
- **Risk:** Medium. The entry is filed under the wrong heading and has to be moved, which is certain for a backlog laid out that way, though how common that layout is is unknown.
- **Modes:** a file with no `## Potholes` section takes pothole entries at its end. When the file's last section is `## Known issues`, the entry lands inside that section.
- **Resume when:** a real pull-back files a pothole under a backlog's `## Known issues` heading.
- **From:** story set-aside-findings-show-their-risk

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

## A ticket's risk line may be missing or in an arbitrary place when a developer sends potholes to a board with no risk field

- **File:** coding-agent/skills/tracking/SKILL.md, Pothole entries
- **Priority:** low
- **Risk:** Low. The agent would have to improvise the placement, and how likely it is to leave the line out is unknown because no run covers a board.
- **Modes:** a board item carries an entry's parts in its own fields. The skill doesn't say where the risk line goes when the board has no field for it.
- **Resume when:** a real send to a board creates a ticket with no risk line, or with one a reader misses.
- **From:** story set-aside-findings-show-their-risk
