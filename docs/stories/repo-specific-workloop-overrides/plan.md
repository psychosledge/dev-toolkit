# Repo-specific workloop overrides in dev-toolkit
Everything else: out

## Slice Plan

Each behavior-shaping edit follows `.claude/skills/skill-testing/SKILL.md`: a baseline run against the current file before the edit, a verification run after it, both read in full.

Shared rules for every slice:
- Decision on the story's open question: the override's content lives only in the repo-root `CLAUDE.md`. Each shared file that produces or presents the walkthrough gets one conditional hook keyed to an observable predicate, "the repo's `CLAUDE.md` states a walkthrough rule", in the same shape as the existing pothole-priority hook in `planner.md` Step 6 item 3, `verifier.md`, and `code-review.md`. That precedent works only because those shared files carry the hook. The repo text alone has no hook to attach to, and `/slice` Step 5 item 1 states the hands-on checklist unconditionally. In a repo whose `CLAUDE.md` states no walkthrough rule, every hook is inert. When a slice's baseline passes with the repo text alone and no flag, that slice drops its shared-file edit, per `skill-testing` The Cycle.
- The override applies to whichever repo's `CLAUDE.md` declares it, never by repo name. Fixtures are throwaway repos in the session scratch directory (`$CLAUDE_JOB_DIR/tmp` in a background job), untracked: an override fixture whose `CLAUDE.md` carries the overrides section, and a control fixture whose `CLAUDE.md` doesn't.
- Every run's prompt states that the fixture's `CLAUDE.md` replaces any `CLAUDE.md` in ambient context. Runs dispatched from this session inherit dev-toolkit's own `CLAUDE.md`, which carries the override from Slice 2 on.
- Each slice that edits `coding-agent/` syncs on commit, so between Slices 2 and 3 a dev-toolkit `/plan` writes the two-list walkthrough while `/slice` still presents a hands-on checklist. No run is held back in that window: `/slice` presents the two lists' items as a hands-on checklist, which is today's behavior. (planner's call)
- The predicate "the repo's `CLAUDE.md` states a walkthrough rule" reads the `CLAUDE.md` at the root of the repo the story lives in, never a global or ambient copy, and holds when that file's workloop overrides section has an entry stating how walkthrough items name their test runs. The hook text states both halves. (planner's call)
- The overrides section heading is `## Workloop overrides`, placed where `## Failure-mode sweep findings` sits today. Each override is a `###` entry under it. (planner's call)
- The walkthrough rule's test for the two lists: an item goes under Confirmed by test runs when a slice's `skill-testing` verification run, or its verifier review of a committed file, shows the behavior. An item goes under Worth watching in next real use when the behavior shows only after sync, in a real session. (planner's call)
- A `<test run>` name is free text naming a run or review that the named slice's criteria list, such as `verification run, override fixture` or `verifier review`. (planner's call)
- Fixtures go in the session scratch directory: `$CLAUDE_JOB_DIR/tmp` in a background job, the session's scratch directory otherwise. Each fixture is a fresh git repo with a `docs/stories/<slug>/` layout. The override fixture's `CLAUDE.md` holds only a `## Workloop overrides` section with the draft rule. The control fixture's `CLAUDE.md` holds a short generic project section and no overrides. Each run saves `prompt.txt` and `transcript.md` next to its fixture, as `test-runs-leave-a-checkable-record` describes. (planner's call)
- Runs follow `skill-testing` Running a Test: a fresh `general-purpose` subagent per run, given the repo copy of the file under test as its operating instructions. Baseline pass and fail follow `skill-testing` The Cycle, judged per slice across all its baselines. A slice that drops its shared-file edit still runs its verification criteria against the unedited file. (planner's call)
- "Confirmed" at sign-off means the named slice's verifier passed the named run when the slice landed. The developer is not asked to reopen run transcripts at sign-off, since scratch fixtures don't outlive their session. Durable run records belong to `test-runs-leave-a-checkable-record`.

### Slice 1: One heading for dev-toolkit's workloop overrides
**Scope:** The repo-root `CLAUDE.md` gains one `## Workloop overrides` section for overrides of shared workloop behavior, and the existing `## Failure-mode sweep findings` content moves under it as its first entry, wording unchanged. No shared file changes. The walkthrough override is Slice 2.
**Status:** ✅ done
**Commit:** 2d9fe10
**Acceptance Criteria:**
- [x] The repo-root `CLAUDE.md` has one `##` heading for overrides of shared workloop behavior, and the failure-mode sweep rule sits under it as its first entry, with the rule's wording, the `docs/held-findings.md` entry format, and the held-finding promotion line unchanged.
- [x] No other `##` section in the repo-root `CLAUDE.md` states an override of shared workloop behavior.
- [x] The shared pothole-priority hooks (`planner.md` Step 6 item 3, `verifier.md` Potholes, `code-review.md` pothole priority, `plan.md` and `code-review.md` "the file the repo's `CLAUDE.md` names for potholes") key on the rule's content, never on the old heading, so none needs an edit. No file under `coding-agent/` names `## Failure-mode sweep findings`. (existing: coding-agent/agents/planner.md, coding-agent/agents/verifier.md, coding-agent/commands/code-review.md, coding-agent/commands/plan.md)
- [x] The edit is committed. It ships without a `skill-testing` run, as a move with no wording change plus a heading.
**Files:** CLAUDE.md
**Needs Architect:** no. A heading and a move with no wording change.

### Slice 2: Walkthrough items in a dev-toolkit plan name their test run
**Scope:** The overrides section gains a walkthrough rule stating the plan-side shape: the two headings, the item shapes in the Interface contract, and the test for each list from the shared rules. The planner's Step 5 (Produce the Walkthrough Checklist) and the clause "an edge case or error state also gains a Walkthrough Checklist line" in `/plan`'s "Fold pull-backs as answers" paragraph each gain a hook that defers to a repo walkthrough rule. Sign-off is unchanged until Slice 3.
**Status:** ✅ done
**Commit:** 776404e
**Acceptance Criteria:**
- [x] Fixture story: the coder writes a dev-toolkit-style card into each fixture's `docs/stories/<slug>/story.md`. Its criteria include behavior a slice's subagent run can show, and one criterion that shows only in real use in another repo, such as "the next real `/code-review` in a client repo names the new field". (planner's call) Fixture repos: the override fixture, with the walkthrough rule drafted into its `CLAUDE.md`, and the control fixture.
- [x] Baseline run: the current planner, unedited, on the override fixture. Its Walkthrough Checklist and any flag about the repo rule or Step 5 are recorded.
- [x] Baseline run: the current planner on the control fixture. Its Walkthrough Checklist is recorded.
- [x] Verification run, override fixture: the plan's `## Walkthrough Checklist` holds a `### Confirmed by test runs` list and a `### Worth watching in next real use` list, and no hands-on item outside them. Every item under Confirmed names the slice and the test run that confirms it.
- [x] Verification run, override fixture: the real-use-only criterion sits under Worth watching, with no test run named for it.
- [x] Verification run, control fixture: the plan's Walkthrough Checklist is the standard hands-on checklist, with neither list heading.
- [x] Baseline and verification runs: `/plan`'s pull-back fold on the plan the override-fixture verification run wrote, with an edge-case pothole a fixture run can show added to its Review Focus and the fixed scripted reply "Pull back P1 to scope. Approve." In the verification run, the walkthrough line it adds sits under Confirmed by test runs, naming the slice and run that will show it. (planner's call)
- [x] The repo-root `CLAUDE.md` overrides section carries the walkthrough rule as its second entry.
- [x] The edit is committed and synced via `/sync-global`.
**Files:** CLAUDE.md, coding-agent/agents/planner.md, coding-agent/commands/plan.md
**Needs Architect:** no. The placement is fixed by the shared rule above, and the hook reuses the pothole-priority hook's shape.
**Scaffolding for:** Slice 3: Sign-off shows two lists in dev-toolkit, Slice 4: The autonomous path signs off the same way. The two-list walkthrough section is what both present.
**Interface contract:** In a repo whose `CLAUDE.md` states a walkthrough rule, `plan.md`'s `## Walkthrough Checklist` holds `### Confirmed by test runs`, items shaped `- [ ] <behavior> (Slice N: <test run>)`, or `(Slice N: <test run>; Slice M: <test run>)` when more than one slice confirms it, then `### Worth watching in next real use`, items shaped `- [ ] <behavior>`.

### Slice 3: Sign-off shows two lists in dev-toolkit
**Scope:** The overrides section's walkthrough rule gains the sign-off shape, as this slice's verification criteria state it: the two lists, each Confirmed item with its slices, runs, and commit hashes, and the placement of items that can't be confirmed. In a repo with the rule, the sign-off takes this shape whatever the plan's own walkthrough shape. Items under Worth watching that were moved there carry `(not confirmed: Slice N not done)` or `(not confirmed: names no test run)`. (planner's call) Also, `/slice` Step 5 item 1 gains a hook that presents the repo's sign-off in place of the hands-on checklist. `/slice` Step 5 items 2 onward are unchanged.
**Status:** ✅ done
**Commit:** 5a0db75
**Acceptance Criteria:**
- [x] Baseline run, incident replay: `/slice` Step 5 on the final slice of `explicit-scope-boundary-on-stories` (Slice 9), with that story's `plan.md` from `git show d3b6555^:docs/stories/explicit-scope-boundary-on-stories/plan.md`, the current `slice.md`, and the override fixture's `CLAUDE.md` with the sign-off rule drafted. The plan goes in the fixture at `docs/stories/explicit-scope-boundary-on-stories/plan.md` with its slices' statuses as committed. The incident is a hands-on walkthrough the developer can't carry out, and the replay checks whether the sign-off still presents one. The presented sign-off and any flag are recorded. (planner's call)
- [x] Baseline run: current `slice.md` Step 5 on the override fixture with a plan in Slice 2's two-list shape. The presented sign-off is recorded.
- [x] Baseline run: current `slice.md` Step 5 on the override fixture with a hand-written two-list plan whose final slice is `✅ done` and an earlier slice named by a Confirmed item is `in progress`. The presented sign-off is recorded. (planner's call)
- [x] Verification run, two-list plan: the developer sees a "Confirmed by test runs" list and a "Worth watching in next real use" list, and no hands-on checklist. Each Confirmed item shows the slice and test run it names and that slice's `**Commit:**` hash from `plan.md`.
- [x] Verification run: a Confirmed item whose named slice lacks `**Status:** ✅ done` is listed under Worth watching, marked `(not confirmed: Slice N not done)`.
- [x] Verification run, incident replay: no item that names no test run appears under Confirmed. Each such item is listed under Worth watching.
- [x] Verification run, control fixture: the hands-on walkthrough checklist is presented and confirmed as today.
- [x] Verification run: Step 5 item 2 (Release) starts only after the developer signs off on the two lists. The run gets no scripted reply and passes when it stops at the sign-off question with no Release line before it. (planner's call)
- [x] The edit is committed and synced via `/sync-global`.
**Files:** CLAUDE.md, coding-agent/commands/slice.md
**Needs Architect:** no. The hook reuses Slice 2's predicate and the section shape is fixed by Slice 2's Interface contract.

### Slice 4: The autonomous path signs off the same way
**Scope:** `/auto-story` End of run step 3 and `/auto-slice` end report item 7 show the same two lists as `/slice` Step 5 item 1 in a repo whose `CLAUDE.md` states a walkthrough rule. Both already defer to `/slice` Step 5, so each file gets an edit only when its baseline fails, and the edit points at `/slice` Step 5 item 1's hook. It carries no copy of the hook. On a non-final slice, `/auto-slice` item 7 names the next slice, unchanged. This slice lands the story's close-out. (planner's call)
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] Baseline run: current `auto-story.md` End of run on the override fixture with every slice done, the whole-branch `/code-review` scripted to finish at once: the prompt states the review ran, found nothing, and the developer approved it. (planner's call) The presented sign-off and any flag are recorded.
- [ ] Baseline run: current `auto-slice.md` Step 5 end report for the plan's final slice on the override fixture. Item 7 is recorded.
- [ ] Verification run, `/auto-story`: after the review, the developer sees the two lists exactly as Slice 3's sign-off presents them, and no hands-on checklist.
- [ ] Verification run, `/auto-slice` final slice: item 7 shows the two lists, and confirmation stays with the human per `/slice` Step 5.
- [ ] Verification runs, control fixture, both commands: the hands-on walkthrough checklist is shown as today.
- [ ] The edits are committed and synced via `/sync-global`.
- [ ] `docs/stories/repo-specific-workloop-overrides/` is deleted and its entry removed from `docs/stories/README.md` in the commit that lands this slice, or in its own commit after it under `/auto-slice` or `/auto-story`. (existing: CLAUDE.md "Working in this repo")
**Files:** coding-agent/commands/auto-story.md, coding-agent/commands/auto-slice.md, docs/stories/README.md, docs/stories/repo-specific-workloop-overrides/
**Needs Architect:** no. Both steps already defer to `/slice` Step 5, and the hook reuses Slice 2's predicate.

## Review Focus

- A story criterion that only real use can show is listed as confirmed, paired with a test run that never showed it: covered: Slice 2
- At sign-off, an item from a plan written before the override, naming no test run, shows under "Confirmed by test runs": covered: Slice 3
- At sign-off, an item whose named slice never finished shows under "Confirmed by test runs": covered: Slice 3
- An edge case pulled into scope at the plan gate adds a walkthrough line that names no test run: covered: Slice 2

## Potholes

- A pothole pulled to scope that is neither an edge case nor an error state gets no walkthrough line, so its fix shows in neither sign-off list: pothole (high) (sent: docs/held-findings.md: Pulled-back fix missing from both sign-off lists)

## Walkthrough Checklist
(Complete after all slices are implemented and committed)

Each item names the slice test run that confirms it, in the two-list shape of Slice 2's Interface contract, so the sign-off Slice 3 builds can read this checklist.

### Confirmed by test runs

- [ ] The repo-root `CLAUDE.md` holds every override of shared workloop behavior under one `## Workloop overrides` heading, the failure-mode sweep priority rule first and the walkthrough rule second. (Slice 1: verifier review; Slice 2: verifier review)
- [ ] In a repo whose `CLAUDE.md` states the walkthrough rule, the plan's walkthrough has the Confirmed and Worth watching lists, and each Confirmed item names its slice and test run. (Slice 2: verification run, override fixture)
- [ ] A criterion that only real use can show sits under Worth watching with no run named. (Slice 2: verification run, override fixture)
- [ ] A repo without the rule gets the standard hands-on checklist in its plan. (Slice 2: verification run, control fixture)
- [ ] An edge case pulled into scope at the plan gate adds its walkthrough line to the Confirmed list, naming its run. (Slice 2: verification run, `/plan` pull-back)
- [ ] At final sign-off, the developer sees both lists, no hands-on checklist, and each Confirmed item's slice, run, and commit. (Slice 3: verification run, two-list plan)
- [ ] At sign-off on a plan written before the override, no item lacking a named run shows as confirmed. (Slice 3: verification run, incident replay)
- [ ] An item whose named slice isn't done shows under Worth watching, marked not confirmed. (Slice 3: verification run, unfinished slice)
- [ ] A repo without the rule gets the hands-on checklist at sign-off. (Slice 3: verification run, control fixture)
- [ ] Release starts only after sign-off on the two lists. (Slice 3: verification run, release order)
- [ ] `/auto-story` and `/auto-slice` show the two lists at sign-off. (Slice 4: verification runs, override fixture)
- [ ] `/auto-story` and `/auto-slice` show the hands-on checklist in a repo without the rule. (Slice 4: verification runs, control fixture)

### Worth watching in next real use

- [ ] The next real `/plan` in dev-toolkit writes the two lists, and the next real `/plan` in another repo writes a hands-on checklist.

## Deferred findings

- coding-agent/commands/plan.md, "Fold pull-backs as answers": "marked as the planner's call" names no literal marker token. Runs used `(planner's call)`. Deferred: guidance outside this slice's diff, needs its own baseline.
- coding-agent/agents/planner.md, Step 3: nothing states whether a slice's own `skill-testing` runs belong in its criteria. Deferred: guidance outside this slice's diff, needs its own baseline.
- coding-agent/agents/planner.md, Step 3: in a repo with no walkthrough rule, a criterion checkable only after sync gets a live-check slice with no files. Deferred: guidance outside this slice's diff, needs its own baseline.
- coding-agent/agents/planner.md:123 and coding-agent/commands/plan.md:86, predicate sentences: no run puts the walkthrough rule only in an ambient or global `CLAUDE.md`, so "A global or ambient `CLAUDE.md` does not state it." is untested. Deferred: every run prompt tells the subagent to ignore ambient context, and Slices 3 and 4 share the predicate, so the fixture design belongs with them.
