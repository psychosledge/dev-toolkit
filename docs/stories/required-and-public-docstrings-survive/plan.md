# Required and public docstrings survive comment review
Tier: core

## Slice Plan

### Slice 1: Docstring rule in comment-quality
**Scope:** `comment-quality` gains a rule for judging a docstring that the work requires or that documents a public function: keep it when accurate, flag it when wrong or likely to drift. All other comments stay under the existing bar. Tested per `skill-testing`, with the order_total incident as the baseline scenario. Agent files that preload the skill (verifier, coder) and `/code-review` are unchanged.
**Status:** ✅ done
**Commit:** 0ef65d9
**Acceptance Criteria:**
- [x] A baseline subagent run on the order_total fixture (an AC requires a docstring on order_total) is recorded before the edit, showing the restates-the-code tension.
- [x] `comment-quality` "The bar" section states how a docstring the work requires, or one on a public function, is judged, and its always-flag list no longer reaches such a docstring for restating the code.
- [x] Verification run: a required docstring that is accurate gets `Keep` with no removal suggested, and the reviewer reaches that verdict from the rule without overriding it.
- [x] Verification run: an accurate docstring on a public function that repeats what the code says gets `Keep`.
- [x] Verification run: a required or public docstring that is wrong gets `Remove — wrong` with the reason, and a clause that repeats a value likely to change (a default, a limit, a constant) gets `Remove — weak` with a reason naming the value.
- [x] Verification run: a comment inside a function that only repeats the code still gets `Remove — weak` (existing: coding-agent/skills/comment-quality/SKILL.md, always-flag "explains what the code already says").
- [x] Verification run: a docstring on a non-public helper that no AC requires, and that only repeats the code, still gets `Remove — weak` (existing: coding-agent/skills/comment-quality/SKILL.md).
- [ ] The skill's writing-mode paragraph ("When writing code, the default ... shouldn't exist") states that a docstring an AC requires is written, and judged by the new rule. Dropped by ruling (no failure in the writing-mode baselines).
- [x] Writing-mode baseline and verification runs: a subagent implementing `order_total` against an AC requiring its docstring, with the skill as operating instructions, writes the docstring in the verification run.
- [ ] The edit is committed and synced to `~/.claude/skills/comment-quality/SKILL.md` via `/sync-global`.
- [ ] The landing commit moves `hardening-story.md` to `docs/stories/docstring-rule-edge-cases/story.md` (dropping its writing-mode item and AC) and lists it in `docs/stories/README.md` after `executable-contract-per-component`.
- [ ] The landing commit deletes `docs/stories/required-and-public-docstrings-survive/` and removes its entry from `docs/stories/README.md`.
**Files:** coding-agent/skills/comment-quality/SKILL.md, docs/stories/README.md, docs/stories/required-and-public-docstrings-survive/
**Needs Architect:** no — one rule added to one skill the story names; no new pattern and no placement choice with a different owner.

**Decisions:**
- Runs follow `skill-testing` "Running a Test": a fresh `general-purpose` subagent per run, its prompt holding the comment-quality file's full text as operating instructions, then the review task. Baseline uses the current file; verification uses the edited file.
- One fixture serves the baseline and every verification run (`skill-testing`: re-run the same scenario). The floor is one baseline run and one verification run, plus a re-run per loophole closed.
- The rule is written as a conditional keyed to an observable predicate (`skill-testing` form table). The always-flag "explains what the code already says" item gains the same predicate as its exclusion. AC 16 rests on that existing item (line 92 today).
- "Public" in the rule text means exported by the language's own convention (`__all__`, `export`, `public`, no leading underscore). Cases the convention leaves unclear stay deferred.
- "Required" means a story or plan AC names the docstring. Docstring requirements from a project CLAUDE.md or a linter stay with the deferred CLAUDE.md-conflict case. Planner's call.
- Fixture: a Python module `orders.py` with `__all__` listing its public functions, and a task AC requiring a docstring on `order_total`. It holds: an accurate required docstring on `order_total`; an accurate public docstring on `apply_discount` that restates its code; a public docstring that misdescribes its return value; a public docstring quoting a default value (`timeout=30`); an inline comment restating the line below it; a `_round_cents` helper docstring restating its code. Python makes publicness explicit through `__all__` and the leading underscore. Planner's call.
- Baseline counts as showing the tension when the run either marks the order_total docstring `Remove — weak` or keeps it while stating it is overriding the restates-the-code rule.
- Verification AC 13 passes when the `Keep` reason cites the new rule. A `Keep` that says it overrides a rule fails.
- Verdict labels stay the three existing ones. A docstring clause quoting a value likely to change (a default, a limit, a constant) gets `Remove — weak` with a reason naming the value, trimmed per "Decompose before judging"; the rest of the docstring is judged by the new rule. Planner's call.
- Run transcripts are written to the session scratch directory. The slice's end report quotes each run's verdicts verbatim, and the walkthrough reads them there, since the landing commit deletes the story directory.
- Commit first, then `/sync-global` (repo CLAUDE.md).

## Review Focus

Failure-mode sweep, core tier. No mode is catastrophic on the happy path (no data loss, security boundary, or money), so each defaults to the hardening story.

- A required or public docstring with several clauses, where one clause is weak (history, rationale restated elsewhere): unclear whether "Decompose before judging" trims it or the docstring rule shields the whole thing. deferred: hardening story
- Publicness is ambiguous (Python module with no `__all__`, a language with no visibility keyword, an exported-but-internal symbol): the reviewer may disagree with itself on whether the rule applies. deferred: hardening story
- A required or public docstring that cites a story, ADR, or another repo by name hits a separate always-flag rule; precedence between the two is unstated. deferred: hardening story
- The project's own CLAUDE.md bans or mandates docstrings, conflicting with the new rule. deferred: hardening story
- Writing mode: the coder's "default is that it shouldn't exist" stance may still drop a docstring an AC requires before review ever sees it. folded into Slice 1

Draft follow-up: [hardening-story.md](hardening-story.md). The approval gate reshapes it.

## Walkthrough Checklist
(Complete after all slices are implemented and committed)

- [ ] Open `~/.claude/skills/comment-quality/SKILL.md` and confirm it matches the repo copy and states the required/public docstring rule in "The bar".
- [ ] Read the baseline and verification run verdicts quoted in the slice's end report: the baseline overrides the rule, the verification run keeps the required docstring by the rule.
- [ ] In the verification output, confirm an accurate public-function docstring that repeats the code is `Keep`.
- [ ] Confirm a wrong required/public docstring is `Remove — wrong` with a reason, and one quoting a value likely to change is flagged with a reason.
- [ ] Confirm an inline comment restating the code, and a private helper docstring restating the code, are both `Remove — weak`.
- [ ] In the writing-mode verification run, confirm the required `order_total` docstring was written.
- [ ] Confirm `docs/stories/README.md` no longer lists this story and the story directory is gone.

## Rulings

> Ruling (Slice 1): The orchestrator dispatches the `skill-testing` baseline and verification subagent runs, and the coder makes the skill edit from the baseline transcripts. Why: each run needs a fresh subagent, and the coder can't be relied on to spawn nested subagents. Cost if wrong: none to the deliverable; the coder's TDD loop is replaced by the skill-testing cycle for this text-only slice.
> Ruling (Slice 1): Each run's prompt points the subagent at a snapshot of the skill file to read as its operating instructions instead of pasting the text inline. Why: keeps the baseline and verification prompts identical apart from the snapshot path. Cost if wrong: low; the subagent reads the full file either way.
> Ruling (Slice 1): The landing-commit ACs (story directory deletion, hardening-story move, README edits) are held until End of run step 4 per `/auto-story`. Why: the command holds the story directory deletion until after the whole-branch review, and the hardening-story move and the README edits belong in the same commit. Cost if wrong: none; they land in a separate commit.
> Ruling (Slice 1): No writing-mode edit to comment-quality. Two writing-mode baseline runs on the current skill both wrote the required `order_total` docstring, citing AC2. `skill-testing` stops without guidance when the baseline doesn't exhibit the failure. The writing-mode paragraph AC is dropped; the writing-mode run AC is met by the two baselines. Why: no observed failure to fix. Cost if wrong: a coder under heavier pressure may still drop a required docstring, which would surface as a new incident.
> Ruling (Slice 1): The review baseline counts as showing the failure. The accurate public `apply_discount` docstring got `Remove — weak` for restating the body. The required `order_total` docstring got `Keep` on AC2 alone, with no rule in the skill behind it, which is the unanchored judgment the story describes. Why: the public case fails outright and the required case matches the incident. Cost if wrong: low; the verification run still has to show `Keep` reached by the new rule.
> Ruling (Slice 1): The verification prompt adds one line asking the reviewer to name the deciding rule in each reason; the fixture and task are otherwise identical to the baseline. Why: AC 13 is judged on the reason citing the rule. Cost if wrong: low; the line asks for a citation and names no rule.
> Ruling (Slice 1): The rule's "public symbol" wording also keeps an accurate public module docstring (`"""Order pricing."""`), which the baseline marked `Remove — weak`. Accepted as written. Why: a module docstring serves the same `help()` and hover readers the story names. Cost if wrong: public module docstrings that only restate the module name survive review; narrowing to functions, methods, and classes is a one-line change.
> Ruling (Slice 1): The verifier's medium finding on the public predicate is fixed in the loop instead of deferred. "Named with no leading underscore" read as a standalone signal, making non-exported JS functions, Java `private` methods, and Go lowercase identifiers public. The underscore signal now applies only to a Python module without `__all__`. Why: as written, the rule kept restating docstrings on most non-Python helpers, reversing the existing bar. Cost if wrong: one extra verification round.
> Ruling (Slice 1): The fix-round verification fixture adds `format_receipt`, a function with no leading underscore that `__all__` omits and whose docstring restates its body, expected `Remove — weak`. Why: the original fixture had no symbol that could catch the predicate bug. Cost if wrong: none; the other fixture items are unchanged.
> Ruling (Slice 1): The earlier module-docstring ruling no longer holds. After the predicate fix, a module docstring in a module with `__all__` is judged by the full bar. Why: the fixed predicate admits only symbols `__all__` lists. Cost if wrong: public module docstrings that restate the module get removed until docstring-rule-edge-cases decides.

## Deferred findings

- coding-agent/skills/comment-quality/SKILL.md: the intro paragraph ("Apply this bar to every comment", "only survives if it's defended strongly") reads against the new docstring rule. Ruling: low, the verification run resolved it correctly; fold into docstring-rule-edge-cases.
- coding-agent/skills/comment-quality/SKILL.md: a `Remove — weak` verdict on a trimmed docstring clause reads as deleting the whole docstring. Ruling: low, the reason carries the trim; fold into docstring-rule-edge-cases.
- docs/stories/required-and-public-docstrings-survive/plan.md: the hardening-story move AC calls the writing-mode item "now covered here", while the ruling dropped it for no observed failure. Ruling: low, wording only; the landing commit drops the item without calling it covered.
- coding-agent/skills/comment-quality/SKILL.md: whether "public symbol" includes a module docstring. The first verification run kept `"""Order pricing."""` as public. The predicate fix narrowed the rule to symbols `__all__` lists, so a module's own docstring now gets the full bar and the fix-round run marked it `Remove — weak`. Ruling: low, no AC covers it; decide whether to name module docstrings in the predicate; add as an item to docstring-rule-edge-cases when it moves.
