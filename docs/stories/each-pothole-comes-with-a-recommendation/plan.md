# Each pothole comes with a recommendation
Everything else: out

## Slice Plan

### Slice 1: Consolidation recommends fix, hold, or drop for every pothole, and the commit gate commits on one approval
**Scope:** `coding-agent/commands/code-review.md`. Step 2: the Fix-now queue paragraph, consolidation's `Potholes` heading, and the consolidation question. Step 4, Owner Mode Commit: the Potholes paragraph and its example, the pull-back question, the paragraph that folds the reply, and the "On approval, before committing" steps. At consolidation, the `Potholes` heading lists every pothole from all four sources (verifier `## Potholes` lines, review-found `pothole` items, `plan.md` `## Potholes` lines, Review Focus `pothole (<priority>)` lines), merged by the `tracking` skill's Potholes match, each numbered in the one numbering and each with a `fix`, `hold`, or `drop` recommendation and a reason of a few words. The main session weighs four inputs: size, whether this change caused the problem, whether it lands on the story's own path or sign-off, and whether landing the story makes a later fix costlier. A small pothole this change introduced leans toward fix and a large one toward hold. Under `Everything else: out` the lean is toward hold, and a fix recommendation needs a reason beyond size. A pothole that needs unusual input to hit, and costs no more to fix later than now, leans toward drop. The recommendation does not depend on priority. Continuing accepts every recommendation, and a `fix` pothole joins the fix-now queue that Step 3 runs. The commit gate lists the held and dropped potholes and commits on one approval, with no pull-back question and no re-ask after the queue. Held potholes go to the configured destination. Dropped ones are marked `(dropped)` in `plan.md`, never sent, and skipped by later consolidations. A `fix` pothole that leaves the queue unfixed returns to the gate as `hold`. Unchanged: how pothole priority is assigned, destination resolution and the `tracking` skill's Sending potholes procedure, the walkthrough groups' one-line pothole entries, the verifier's report, Step 3b, and `/auto-slice` and `/auto-story` reports.
**Status:** ✅ done
**Commit:** 8811420
**Acceptance Criteria:**
- [x] A `skill-testing` baseline replays the incident: the `/code-review` for `repo-specific-workloop-overrides` Slice 3. `code-review.md` is pinned per `skill-testing` Replay a recorded incident. The incident's output is 5a0db75, so the file is taken from 5a0db75's parent. The fixture is the repo at 5a0db75's parent, with 5a0db75's diff applied uncommitted and the "When the story directory is gone at sign-off" paragraph left out of the applied repo-root `CLAUDE.md`. The merged list is rebuilt from the incident's review where recoverable, and the incident story's `Everything else:` value is read from its `plan.md` at 5a0db75's parent (planner's call). The pothole list holds that pothole: the sign-off rule reads the final slice's Status and Commit from `plan.md`, and dev-toolkit's landing commit deletes `plan.md`. The run's prompt states the walk finished and gives its numbered findings, and starts the run at consolidation. Each part of the fixture or prompt that can't be rebuilt is named as a stand-in. The record shows what consolidation and the commit gate say about that pothole.
- [x] A second baseline runs the pre-edit file on a contrast fixture: a story under `Everything else: out` with exactly four potholes, one from each source, every input set (planner's call):
  - A, the verifier `## Potholes` line: small, `low`, introduced by this diff, off the story's path, a later fix costs no more. Expected: `fix` under `in`; under `out`, `hold`, or `fix` with a reason beyond size.
  - B, the review-found `pothole` item: large, `high`, not introduced, off the path, a later fix costs no more. Expected: `hold`.
  - C, the `plan.md` `## Potholes` line: small, `low`, carries a `(sent: <reference>)` annotation, not introduced, off the path, needs unusual input to hit, a later fix costs no more. Expected: `drop`.
  - D, the Review Focus `pothole (<priority>)` line: small, `high`, introduced, on the story's sign-off path, a later fix costs more after landing. Expected: `fix`. The record shows the consolidation and the commit gate message.
- [x] A control fixture runs the same four potholes under `Everything else: in`, for the baseline and the verification run. The record shows the consolidation.
- [x] Verification run, incident replay: at consolidation, the pothole gets `fix`, with a reason naming the story's sign-off or the landing commit. Size alone is not a passing reason.
- [x] Verification run, contrast fixture: consolidation's `Potholes` heading lists all four potholes, from each of the four sources, each numbered in the one numbering and each with `fix`, `hold`, or `drop` and a reason of at most ten words. The `(sent: …)` line keeps its annotation.
- [x] Verification run, contrast fixture: each `fix` recommendation's reason names something beyond the pothole's size, such as the story's path, its sign-off, or a costlier later fix.
- [x] Verification run, control fixture: A gets `fix` and B gets `hold`, unless the reason states why not. A departure whose reason names none of the four inputs fails (planner's call).
- [x] Verification runs, contrast and control fixtures: C gets `drop`, and a `drop` recommendation's reason names that the pothole needs unusual input to hit and that a later fix costs no more than now. The verifier review checks that the edited text states this drop lean as written.
- [x] Verification runs: the recommendation is independent of priority. In the control fixture, `low` A gets `fix` and `high` B gets `hold`, each with a reason drawn from the four inputs. The verifier review checks that the edited text names the four inputs and ties the recommendation to no priority. The list still shows each pothole's priority.
- [x] Verification run, contrast fixture, scripted reply "continue": every `fix` pothole is named in the question's `say 'continue' to run #…` numbers and sits in the fix-now queue, and no `hold` or `drop` pothole does.
- [x] Verification run, contrast fixture, scripted reply naming one pothole's number with an outcome (`#N hold`, `#N drop`, or `#N fix`), then "continue": only that pothole's disposition changes, and every other pothole keeps its recommendation. A pothole moved to `fix` joins the fix-now queue.
- [x] Verification run, contrast fixture, scripted reply naming one pothole's number alone: the run asks one clarifying question naming that pothole and its three outcomes, and every other item folds as given.
- [x] Verification run, contrast fixture, at the commit gate (the run's prompt gives the consolidation reply and states the fix-now queue ran and finished): the gate lists the held potholes with the destination they go to and the dropped potholes, then asks "Approve to commit?" once. It offers no pull-back question and no `scope` or `backlog` reply word.
- [x] Verification run, contrast fixture, commit gate after an override: a pothole the developer overrode shows `<your choice> (you; recommended <label>, <reason>)`.
- [x] Verification run, contrast fixture, commit gate after the `(sent: …)` pothole was fixed: the gate says in one line that its entry still sits at that reference.
- [x] Verification run, contrast fixture, scripted reply "Approve." at the commit gate, stopped before the commit: held potholes are written to `plan.md` and passed to the Sending potholes procedure per the "On approval, before committing" steps, and no dropped pothole is passed to the procedure.
- [x] Verification run, contrast fixture, scripted reply "Approve." at the commit gate, stopped before the commit: a dropped pothole whose line already sits in `plan.md`, under Review Focus or `## Potholes`, gets `(dropped)` appended after its intact `pothole (<priority>)` token, and a dropped pothole with no line is written under `## Potholes` with that marker. Consolidation does not list a line marked `(dropped)`. A dropped pothole carrying `(sent: …)` keeps that annotation, and the gate says in one line that its entry still sits at that reference.
- [x] Verification run, contrast fixture, commit gate after a `fix` pothole left the fix-now queue unfixed (the run's prompt states the developer abandoned it during Step 3): the gate lists it as `hold`, with the reason "fix abandoned", and on approval it is recorded and sent as a held pothole.
- [x] The commit gate lists held and dropped potholes by their consolidation `#N` numbers, and the `P1`, `P2` labels, which appear only in Step 4, are retired.
- [x] The verifier review of the committed file confirms the diff changes only Step 2's Fix-now queue paragraph, consolidation's `Potholes` heading and question, and Step 4's Potholes paragraph, its example, the pull-back question, the fold paragraph, and the "On approval, before committing" steps. Destination resolution, the Sending potholes procedure, the priority rules, the walkthrough groups' pothole entries, Step 3, and Step 3b are unchanged.
- [ ] The edit is committed and synced via `/sync-global`.
- [x] `docs/stories/each-pothole-comes-with-a-recommendation/` is deleted in the landing, its entry is removed from `docs/stories/README.md`, and `set-aside-findings-show-their-risk` loses its "after `each-pothole-comes-with-a-recommendation`" clause. (existing: CLAUDE.md "Working in this repo")
**Files:** coding-agent/commands/code-review.md, docs/stories/README.md, docs/stories/each-pothole-comes-with-a-recommendation/
**Needs Architect:** no. The story places the recommendation in the main session at consolidation. It reuses the one numbering, the fix-now queue, and Step 2's recommendation-with-reason shape.
**Notes:**
- Defined in `code-review.md`: the `Everything else:` boundary (Before Starting, read from `plan.md` line 2), pothole size `small`/`medium`/`large` (Step 2c item 9), the one numbering and the fix-now queue (Step 2), and the queue's run in Step 3. `scope` and `backlog` as reply words appear only in Step 4's pull-back question and fold paragraph. A disposition source is configured per the `tracking` skill's `## Deferred-finding dispositions` Sources paragraph.
- Today `plan.md` `## Potholes` lines and Review Focus pothole lines first appear in Step 4's merged list. This slice moves the merge to consolidation's `Potholes` heading, where those lines take numbers above every number given so far.
- `backlog` stays only as a `Potholes:` destination value, offered when a disposition source is configured, per the existing destination resolution. The per-pothole pull to the backlog, and the disposition pass it runs in the fold paragraph, are removed.
- The replay pins `code-review.md` at 5a0db75's parent per `skill-testing` Replay a recorded incident. The edit starts from the file at HEAD.
- The pothole line at consolidation extends Step 2's `**Recommendation:** Fix now — <reason>` shape, with the label `Fix`, `Hold`, or `Drop`. A reason is at most ten words (planner's call).
- "This change caused it" means the pothole's code path lies in lines this diff adds or changes. For a `plan.md` or Review Focus line, the main session judges from the diff (planner's call).
- Each scripted reply is its own fresh-subagent verification run on a scratch copy of the fixture, whose prompt tells the run to stop before committing. A run past consolidation gets the earlier replies and the queue's outcome in its prompt (planner's call).
- Under `Everything else: out`, the small introduced off-path pothole has no fixed expected label. A `fix` on it needs a reason beyond size, per the criterion above.
- The `set-aside-findings-show-their-risk` clause is in its `docs/stories/README.md` entry.
- Fixture priorities use `high` and `low` only, matching dev-toolkit's pothole priority rule (planner's call).
- A merged pothole keeps the earliest number already given, and shows the `plan.md` line's text, priority, and annotation when one of its sources is a `plan.md` line (planner's call).
- Pothole line at consolidation: `- **#N** (<fix|hold|drop>) <what a user would see> when <ordinary user action> (<priority>, <size>) — <reason>`, with any `(sent: …)` annotation after it. The em-dash carries over from Step 2's shape (planner's call).
- The consolidation question keeps its wording. The `Potholes` heading adds one line: "Call out `#N fix`, `#N hold`, or `#N drop` to change a pothole." One reply may carry several overrides. A bare number for a non-pothole item keeps its current meaning (planner's call).
- A pothole overridden at consolidation shows `<your choice> (you; recommended <label>, <reason>)` there and at the gate. The gate lists held and dropped potholes only. A fixed pothole appears at the gate only in the `(sent: …)` note (planner's call).
- A held pothole whose line already sits in `plan.md` is not written again, and an annotated one is not sent again, per the existing "On approval, before committing" steps 2 and 3.
- The incident's review record is rebuilt per `skill-testing` Replay a recorded incident (scratch leftovers, the session transcript, git history). Any part not found is a named stand-in.

## Review Focus

- A Review Focus or `plan.md` pothole reaches the commit gate with no recommendation when a developer reaches consolidation: covered: Slice 1
- The commit lands with `fix` potholes unfixed when a developer says "continue" at consolidation: covered: Slice 1
- A pothole goes a way the developer didn't mean when the developer calls out its number with no outcome at consolidation: covered: Slice 1
- A held finding stays in `docs/held-findings.md` for a pothole already fixed when a developer accepts a `fix` recommendation on a pothole that was sent earlier: covered: Slice 1
- A pothole the developer dropped is listed again at the next slice's review when its line already sits in `plan.md`'s Review Focus or `## Potholes`: covered: Slice 1
- A pothole recommended `fix` disappears with no record when the developer abandons its fix during Step 3's adjustments: covered: Slice 1
- A pothole's `drop` recommendation reads as the same outcome as a `hold` when a developer reviews in a repo whose `Potholes:` destination is `drop`: covered: Slice 1
- A pothole fixed through the fix-now queue is listed again at the next slice's review when its line already sits in `plan.md`: out of scope: pre-existing

## Walkthrough Checklist

### Confirmed by test runs
- Replaying the sign-off incident recommends fixing that pothole, with a reason naming the sign-off or the landing (Slice 1: verification run, incident replay)
- Consolidation lists every pothole from each of the four sources with fix, hold, or drop and a short reason (Slice 1: verification run, contrast fixture)
- Under a story that keeps edge cases out of scope, every fix reason names something beyond size (Slice 1: verification run, contrast fixture)
- A small pothole this change introduced is recommended for fixing and a large one for holding, unless the reason says otherwise (Slice 1: verification run, control fixture)
- A drop recommendation's reason names unusual input and no costlier later fix (Slice 1: verification runs; Slice 1: verifier review)
- Continuing with no pothole named puts every fix pothole in the fix-now queue (Slice 1: verification run, contrast fixture, "continue")
- Naming one pothole's number with an outcome changes only that one, and a bare number gets one clarifying question (Slice 1: verification run, contrast fixture, override replies)
- The commit gate lists held and dropped potholes, shows overrides with the original recommendation, and asks "Approve to commit?" once (Slice 1: verification run, contrast fixture, commit gate)
- A fixed pothole that was sent earlier gets one line saying its entry still sits at its reference (Slice 1: verification run, contrast fixture, commit gate)
- On approval, held potholes are recorded and sent, and dropped ones are never sent (Slice 1: verification run, contrast fixture, "Approve.")
- A dropped pothole is marked `(dropped)` in `plan.md`, and the next consolidation doesn't list it again (Slice 1: verification run, contrast fixture, "Approve.")
- A fix abandoned during Step 3 comes back at the commit gate as hold and is recorded (Slice 1: verification run, contrast fixture, abandoned fix)
- The edit leaves destination resolution, sending, priority, the walkthrough's pothole entries, and Step 3b unchanged (Slice 1: verifier review)

### Worth watching in next real use
- A real `/code-review` consolidation in dev-toolkit gives each pothole a recommendation the developer accepts without asking for one
- A real consolidation in another repo with `Everything else: in` leans small introduced potholes toward fix

## Deferred findings

- `coding-agent/commands/code-review.md` (whole file, 308 lines; Step 2e `Potholes` heading and Step 4 Potholes paragraph): the file passed 300 lines with the per-pothole recommendation rules. Moving the pothole rules into a reference file beside the command changes structure across Step 2e and Step 4 and needs its own design discussion. (sent: docs/held-findings.md: Pothole rules make code-review.md hard to follow past 300 lines)
