# Held findings

Failure modes no real run has shown yet. A held finding becomes a story after a real run exhibits it or a `skill-testing` baseline reproduces it. Entries from a gap report also carry **Proposed fix:** and **Baselines:**, so a resumed finding starts from that record.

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

## Light lane limited to dev-toolkit

- **File:** repo `CLAUDE.md`, light lane; coding-agent/commands/plan.md
- **Modes:** a single-slice story in another repo runs the full planner and builder check, whose questions the repo's own tests and conventions already answer.
- **Resume when:** a client-repo single-slice story shows the same planner and builder-check overhead, with no migration, dependency, or cross-repo change.
- **From:** story guidance-edits-take-a-light-lane.

## Light lane edit outgrows the lane

- **File:** repo `CLAUDE.md`, light lane
- **Modes:** a lane story's baseline shows a second failure, or its edit needs a second change, and the lane carries it to commit with no move to the full workloop.
- **Resume when:** a real lane run commits more than one behavior change, or a cross-cutting edit, without returning to `/plan`.
- **From:** story guidance-edits-take-a-light-lane, plan at commit fa9e33c.

## Light lane path at /story's closing offer

- **File:** repo `CLAUDE.md`, Light lane, opening paragraph
- **Modes:** `/story` step 8 offers "Run /plan" for a light-lane story, because the check is keyed to "when work starts" and the closing offer comes before it.
- **Resume when:** a real `/story` run in this repo ends with a `/plan` offer for a story that takes the light lane.
- **From:** story guidance-edits-take-a-light-lane, verifier review.

## Gated final slice updates a deleted plan

- **File:** coding-agent/commands/slice.md, Step 4 (Plan update) and Step 5 item 1
- **Modes:** in a repo that deletes story folders, `/code-review` Step 4 deletes `docs/stories/<slug>/` on a gated final slice, then `/slice` Step 4 updates a plan.md that no longer exists and Step 5 reads the walkthrough checklist from it. The final Status never reaches history.
- **Resume when:** a real gated `/slice` final slice in a deleting repo leaves Status not started in the last committed plan.md, or stalls on the missing file.
- **From:** story story-records-survive-cleanup, verifier review.

## Planner pre-planning questions without a recommendation

- **File:** coding-agent/agents/planner.md, Step 1 tier question and Constraints "Ask, don't assume"
- **Modes:** a question the planner asks before planning arrives with no recommended answer.
- **Baselines:** 2026-11-30, 2 planner runs on an export story, one with a legal note conflicting with an acceptance criterion. Neither asked a question before planning.
- **Resume when:** a real /plan run asks a pre-planning question with no recommended answer.
- **From:** story plan-questions-come-with-recommendations.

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
