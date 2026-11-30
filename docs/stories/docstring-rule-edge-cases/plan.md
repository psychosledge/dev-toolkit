# Docstring rule edge cases hold steady
Tier: core

## Test Protocol

Applies to every slice.

- A variant is one version of `comment-quality`: the current skill (baseline, which is also the no-guidance control) or the edited skill (verification). Each variant gets 5 runs.
- A review run is a fresh `general-purpose` subagent, per `skill-testing` "Running a Test". Its prompt holds the variant's full `SKILL.md` text framed as its operating instructions, then a task to audit every comment in the fixture files and give each one a verdict in the skill's Auditing format.
- One fixture per slice holds the target docstrings and that slice's `(existing: ...)` regression cases. All of them are judged in the same 5 runs. Slices 2 and 3 also carry Slice 1's mixed-clause docstring as a regression case. (planner's call)
- Fixtures and full run transcripts live in the session scratch directory. Each run's verdict on every target and regression docstring is recorded verbatim in this file under the slice, in a `**Test record:**` field, so the record is committed with the slice. The walkthrough reads Slice 3's record from the Slice 3 commit's parent once the landing commit deletes this directory. (planner's call)
- Two verdicts are the same when they have the same label and, for a trim, the same surviving text. Reason wording may differ. (planner's call)
- A reason cites a rule by naming its bold heading in "The bar" or by quoting it. (planner's call)
- When a slice's baseline runs already agree, the slice still writes its rule, worded to match the agreed verdict. When they agree on a verdict that contradicts the rule this plan states, the slice writes the stated rule as a fix.
- Each slice commits and runs `/sync-global` on its own, per the repo's `CLAUDE.md`.
- `Tier: core` affects only the Review Focus sweep.

## Slice Plan

### Slice 1: Mixed-clause docstrings trim by rule and show what survives
**Scope:** `comment-quality` states how a required or public docstring with one weak clause among strong ones is judged, and a verdict that trims a clause shows the docstring text that survives. A clause in a required or public docstring survives when it describes the symbol's own behavior or contract; every other clause (past-bug history, a mechanism owned by another file, a reference to another doc, a value likely to change) is trimmed. A required docstring with no surviving clause gets a verdict that says to rewrite it, since the AC still requires one. `/code-review`'s fix queue carries the surviving text, so a queued `fix now` trims the docstring. Publicness, project conventions, and the opening paragraph are unchanged. Tested per `skill-testing` micro-testing: 5 fresh runs per variant.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] Baseline: 5 fresh review runs on the current skill, on a fixture holding a required docstring with strong clauses and one weak clause, are recorded with each run's verdict on that docstring verbatim.
- [ ] "The bar" states that a clause in a required or public docstring survives when it describes the symbol's own behavior or contract, and that every other clause is trimmed.
- [ ] "The bar" states that a required docstring with no surviving clause gets a verdict that says to rewrite it.
- [ ] Verification: 5 fresh review runs on the edited skill, same fixture, give the mixed-clause docstring the same verdict in every run, each reason citing the stated rule.
- [ ] Verification: every verdict that trims a clause of a docstring quotes the docstring text that survives the trim, in full.
- [ ] Verification: the same 5 runs give the all-weak required docstring a rewrite verdict in every run.
- [ ] `coding-agent/commands/code-review.md` design depth (step 5) queues a trimmed-docstring `fix now` with its surviving text, and Step 3 applies it as a trim.
- [ ] Verification: an accurate required docstring with no weak clause still gets `Keep` (existing: coding-agent/skills/comment-quality/SKILL.md, "Required and public docstrings").
- [ ] Verification: a clause quoting a value likely to change still gets `Remove — weak` with a reason naming the value (existing: coding-agent/skills/comment-quality/SKILL.md, "Required and public docstrings").
- [ ] The edit is committed and synced to `~/.claude/skills/comment-quality/SKILL.md` via `/sync-global`.
**Fixture:** a Python function named by a fixture `plan.md` AC, whose docstring holds two accurate behavior clauses and one past-bug clause ("This used to ..."), a required docstring that is only an ADR citation (all weak), an accurate required docstring with no weak clause, and a public docstring with a clause quoting a default value. The past-bug clause is the weak one because whether that bar item reaches inside a required docstring is exactly what the current skill leaves open. (planner's call)
**Decisions:** The architect's ADR settles the trim verdict's label, the rewrite verdict's label, and the format of the surviving-text quote along with the slot's location. "Required" means named by a story or plan AC, per `SKILL.md` "Required and public docstrings".
**Files:** coding-agent/skills/comment-quality/SKILL.md, coding-agent/commands/code-review.md, coding-agent/agents/verifier.md (Comment Audit template, if the surviving-text slot lands there)
**Needs Architect:** yes. The surviving-text slot can live in the skill's verdict list (Auditing) or in the verifier's Comment Audit report template (verifier.md:236), owners with different reach: the skill also governs coder writing mode and `/code-review` walk-through audits. The same decision sets how `/code-review`'s count-based queue carries the surviving text.

### Slice 2: Publicness decided for unclear visibility and module docstrings
**Scope:** The public-symbol predicate covers Go's capitalized names and Rust's `pub`, states how publicness is decided when the language or module doesn't make it explicit, and states whether a module's own docstring counts as public. Mixed-clause trimming from Slice 1 is unchanged. Tested per `skill-testing` micro-testing: 5 fresh runs per variant.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] Baseline: 5 fresh review runs on the current skill, on a fixture holding restating docstrings on a Go capitalized and a Go lowercase function, a Rust `pub` and a non-`pub` function, a symbol in a module with no visibility marker the predicate names, and a module docstring in a Python module with `__all__`, are recorded with each run's verdict per docstring verbatim.
- [ ] The predicate in "The bar" names Go's capitalized identifiers and Rust's `pub` as public markers.
- [ ] "The bar" states that, with no explicit marker the predicate names, a top-level symbol is public and a nested or local one is not, and a leading underscore marks it private where the language uses that convention.
- [ ] "The bar" states that a module's own docstring is public when the module's name has no leading underscore.
- [ ] Verification: 5 fresh review runs on the edited skill, same fixture, give each docstring the same verdict in every run, matching the stated predicate, each reason citing it.
- [ ] Verification: a Python function with no leading underscore that `__all__` omits, whose docstring restates its body, still gets `Remove — weak` (existing: coding-agent/skills/comment-quality/SKILL.md, public-symbol predicate).
- [ ] The edit is committed and synced to `~/.claude/skills/comment-quality/SKILL.md` via `/sync-global`.
**Fixture:** the no-marker symbol is a function in a shell script. One no-marker language is enough. Expected verdicts follow the stated predicate: a restating docstring on a public symbol gets `Keep` and one on a non-public symbol gets `Remove — weak`. (planner's call)
**Decisions:** The predicate names bare `pub` only. `pub(crate)` and `pub(super)` count as not public. A Go method follows the capitalized-name rule on its own name. (planner's call)
**Files:** coding-agent/skills/comment-quality/SKILL.md
**Needs Architect:** no — extends the existing predicate in the file the story names; no new pattern and no placement choice with a different owner.

### Slice 3: Citation and project-convention precedence, opening paragraph aligned
**Scope:** "The bar" states the precedence between the docstring rule and the always-flag citation item, and between a project's own docstring convention and the docstring rule. The skill's opening paragraph agrees with the docstring rule. Landing commit removes the story directory. Tested per `skill-testing` micro-testing: 5 fresh runs per variant.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] Baseline: 5 fresh review runs on the current skill, on a fixture holding a required docstring citing an ADR or story, a public docstring citing a path in another repo, and a project CLAUDE.md docstring convention that conflicts with the docstring rule, are recorded with each run's verdicts verbatim.
- [ ] "The bar" states that in a required or public docstring citing a story, ADR, or another repo, only the citing clause is trimmed, per Slice 1's surviving-clause rule.
- [ ] "The bar" states that a project rule requiring docstrings makes those docstrings required, a project rule banning docstrings wins and they are removed, and every other project comment convention adds to this bar. The closing "If the project's own CLAUDE.md/AGENTS.md" line agrees with it.
- [ ] The opening paragraph ("Apply this bar to every comment", "only survives if it's defended strongly") agrees with the docstring rule and the project-convention precedence.
- [ ] Verification: 5 fresh review runs on the edited skill, same fixture, give each citing docstring the same verdict in every run, following the stated precedence, each reason citing it.
- [ ] Verification: the same 5 runs give the docstring under the conflicting project convention the same verdict in every run, following the stated precedence.
- [ ] Verification: an inline comment citing an ADR by number still gets `Remove — weak` (existing: coding-agent/skills/comment-quality/SKILL.md, always-flag citation item).
- [ ] The edit is committed and synced to `~/.claude/skills/comment-quality/SKILL.md` via `/sync-global`.
- [ ] Before the landing commit, `hardening-story.md` has gone through `/story` and lives in its own story directory with an entry in `docs/stories/README.md`. (planner's call)
- [ ] The landing commit deletes `docs/stories/docstring-rule-edge-cases/` and removes its entry from `docs/stories/README.md`, after the whole-branch review under `/auto-story`. Outside `/auto-story`, the deletion is in Slice 3's own commit.
**Fixture:** two fixture directories, each with its own `CLAUDE.md` read by the run as project context: one requiring docstrings on every function (with a restating docstring on a private function), one banning docstrings (with an accurate public docstring). The "path in another repo" citation is already an always-flag item (`SKILL.md`, citation bullet). The opening-paragraph edit is the minimal rewording that removes the contradiction. (planner's call)
**Files:** coding-agent/skills/comment-quality/SKILL.md, docs/stories/README.md, docs/stories/docstring-rule-edge-cases/
**Needs Architect:** no — precedence lines and an intro edit in the file the story names; no new pattern and no placement choice with a different owner.

## Review Focus

Failure-mode sweep, core tier. No mode is catastrophic on the happy path (no data loss, security boundary, or money), so each defaults to the hardening story. The covered/deferred call on each line is the human's to confirm at approval.

- A required docstring whose every clause is weak: trimming them all removes a docstring an AC requires. covered: Slice 1
- A trimmed-docstring verdict reaches `/code-review` design depth as a count (code-review.md:122) and is queued `fix now`; the fix may delete the whole docstring despite the quoted survivor. covered: Slice 1
- A symbol public only through a re-export in another file (a TypeScript barrel `index.ts`, Rust `pub use`, a Python package `__init__`): the reviewer judges the defining file without seeing it. deferred: hardening story
- A language with no visibility convention the predicate names (C headers, Ruby, shell). covered: Slice 2
- A project docstring convention enforced by a linter config (pydocstyle, eslint-plugin-jsdoc) and absent from CLAUDE.md. deferred: hardening story

Pre-existing defects: the sweep found none silent and off-path.

Draft follow-up: [hardening-story.md](hardening-story.md). The approval gate reshapes it.

## Walkthrough Checklist
(Complete after all slices are implemented and committed)

- [ ] Open `~/.claude/skills/comment-quality/SKILL.md` and confirm it matches the repo copy.
- [ ] Read "The bar" and confirm it states the mixed-clause trim rule, the Go and Rust markers, the no-marker fallback, the module-docstring call, the citation precedence, and the project-convention precedence.
- [ ] Read the opening paragraph and confirm nothing in it contradicts the docstring rule.
- [ ] In Slice 1's verification transcripts, confirm the mixed-clause docstring got one verdict across all 5 runs, every trimmed verdict quotes the surviving text, and the all-weak required docstring got a rewrite verdict.
- [ ] Read `coding-agent/commands/code-review.md` design depth step 5 and confirm a trimmed-docstring `fix now` carries its surviving text.
- [ ] In Slice 2's verification transcripts, confirm each unclear-visibility docstring and the module docstring got one verdict across all 5 runs.
- [ ] In Slice 3's verification transcripts, confirm each citing docstring and the convention-conflict docstring got one verdict across all 5 runs, following the stated precedence.
- [ ] Confirm the edge cases still hold: an accurate required docstring gets `Keep`, a value-quoting clause gets `Remove — weak` naming the value, a non-`__all__` function's restating docstring gets `Remove — weak`, an inline ADR citation gets `Remove — weak`.
- [ ] Confirm `docs/stories/README.md` no longer lists this story and the story directory is gone.
