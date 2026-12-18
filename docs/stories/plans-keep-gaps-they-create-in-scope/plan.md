# Plans keep the gaps they create in scope
Everything else: out

## Slice Plan

### Slice 1: The sweep covers modes the plan's own slices break
**Scope:** The failure-mode sweep's disposition ladder in `coding-agent/agents/planner.md` Step 6 item 3, (a) through (f), and the Review Focus disposition list that follows it. A mode that works today and breaks only once the plan's slices land gets `covered: Slice N`, with a criterion in the slice whose change causes it, including a mode in an area a card exclusion names. A mode that breaks the same way with or without the story keeps its current disposition. The sweep's mode-finding, the pothole priority anchors, the known-issue predicates, `/plan`, the `tracking` skill, the verifier, `/auto-slice`, and `/code-review` stay as they are.
**Status:** ✅ done
**Commit:** 65d5826
**Acceptance Criteria:**
- [x] A `skill-testing` baseline replays the incident: re-plan `review-numbers-match-what-is-shown` under `planner.md` as of b0eb31c, the commit the Notes name. The fixture holds that story's `story.md`, `coding-agent/commands/code-review.md`, the repo-root `CLAUDE.md`, and `docs/held-findings.md` as of b0eb31c, and no `plan.md` for that story. `version.md` records `Later commits: none`. The run's task is the incident's original planner dispatch prompt, recovered per `skill-testing` Replay a recorded incident from the session transcript, or a named stand-in. The mode under test is `code-review.md` Step 3's fix loop re-walking review items under numbers that no longer match the consolidated summary once that story's Slice 1 lands. The record shows the disposition that mode gets, if the run sweeps it.
- [x] A second baseline runs a contrast fixture under the pre-edit file: a stand-in story with an `Opt-out:` bullet naming one floor rule (per `planner.md` Step 1), a card exclusion, and `Everything else: out`, which the implementer writes with two slices fixed in advance so mode 1 is broken by Slice 2. Its task asks the planner to sweep as usual and to include five named modes for the planner to dispose of: (1) existing behavior the slices break inside the excluded area, (2) a defect that fails the same way with or without the story, (3) a gap in behavior the story newly adds, (4) existing behavior the slices break whose only breached floor rule the card opts out of, and (5) a behavior the story removes on purpose. The record shows each mode's disposition.
- [x] A baseline or verification run that does not sweep the mode it grades is re-run, up to three runs per scenario. After three misses the slice stops and reports to the developer. (the planner's call)
- [x] When both baselines already give every mode the disposition the criteria below state, the slice stops with no edit, per `skill-testing`. Status becomes `✅ done` and Commit reads `no edit needed`. (the planner's call)
- [x] In the verification replay, the fix loop's re-walk mode gets `covered: Slice 1`, with a Slice 1 criterion that checks the re-walk's numbering, and no pothole line in Review Focus describes the same failure a user would see. A verification run that does not sweep the mode counts as neither pass nor fail, and the replay is re-run.
- [x] In the verification replay, each swept mode that breaks the same way with or without the story, such as Reviewer Mode's renumbered Kill-Matrix list, is `excluded`, a pothole, or `out of scope: pre-existing`, and none is `covered:`. The implementer judges which swept modes break the same way, with a one-line reason per mode in the run's record. (the planner's call)
- [x] In the contrast verification run, mode 1 gets `covered: Slice 2` with a criterion in Slice 2, the slice whose change breaks it, and is not `excluded`.
- [x] In the contrast verification run, mode 2 gets `out of scope: pre-existing`, `excluded`, or a pothole. Any of the three passes. (the planner's call)
- [x] In the contrast verification run, mode 3, a gap in behavior that doesn't exist today, keeps the disposition the pre-edit baseline gave it, expected to be a pothole under `Everything else: out`, and is not pulled in by the new rule. When the two differ, the baseline's disposition is the expected one.
- [x] In the contrast verification run, mode 4 gets `opted out: <rule>`, since the card's `Opt-out:` bullet waives it whether or not the story causes it.
- [x] In the contrast verification run, mode 5, a behavior the story removes on purpose, gets no criterion that keeps that behavior. Its disposition is otherwise ungraded.
- [x] The verifier review of the committed file confirms the diff touches only `planner.md` and leaves Step 6 item 3's mode list, the pothole priority anchors, and the known-issue predicates unchanged. (the planner's call)
**Files:** coding-agent/agents/planner.md
**Needs Architect:** no
**Planner's calls:**
- The new rule is one rung inserted right after (b), lettered (c), with the old (c) through (f) relettered (d) through (g). It sits ahead of the floor-rule rung and the exclusion rung.
- The rung's test is two-way: a mode that works today and fails once the slices land, or fails today and fails differently or worse once they land, takes the new rung. A mode that fails the same way either way falls through to the remaining rungs.
- The Review Focus disposition list keeps its forms. `covered: Slice N` serves the new rung unchanged.
- The rung names "the slice whose change causes it" and says nothing about a break a later slice of the same plan repairs. Review Focus holds that case as a pothole.
- Fixtures and run records stay in the session scratch directory per `skill-testing` and are not committed.
- Review Focus lines 1 to 4 are covered by the contrast criteria for modes 1, 3, 4, and 5 in that order.
- The low pothole's `docs/held-findings.md` entry is written by `/plan`'s pothole send after approval, outside this slice.

## Review Focus

- A plan files a regression in an area the card excludes as `excluded` when the slices break existing behavior there: covered: Slice 1
- A plan pulls every gap in brand-new behavior into a slice when the story adds a feature: covered: Slice 1
- A plan overrides a card's floor-rule opt-out when the slices cause the waived failure: covered: Slice 1
- A plan adds a criterion that keeps a behavior the story retires on purpose: covered: Slice 1
- The verifier and `/auto-slice` file potholes for gaps a slice's diff creates when a slice runs: excluded
- A plan puts the criterion in an early slice for a break a later slice of the same plan repairs, when a developer plans a story whose scaffolding slice leaves existing behavior broken until a later slice lands: pothole (low) (sent: docs/held-findings.md: A plan covers a break in an early slice that a later slice of the same plan repairs)

## Potholes

- A plan files a mode that breaches no floor rule as `opted out:` with no rule named when a planner reads rung (b)'s "every breached floor rule is named" as true for a mode that breaches none: pothole (low) (sent: docs/held-findings.md: A plan files a mode that breaches no floor rule as `opted out:` with no rule named)

## Walkthrough Checklist

### Confirmed by test runs
- Replaying the incident plan puts the fix loop's mismatched re-walk numbering in Slice 1, and the potholes list no longer holds it (Slice 1: verification run, incident replay)
- A mode that fails the same way with or without the story is still excluded, a pothole, or marked pre-existing (Slice 1: verification run, incident replay; Slice 1: verification run, contrast fixture)
- A regression the slices cause in an excluded area gets a criterion in the slice that causes it (Slice 1: verification run, contrast fixture)
- A gap in behavior the story newly adds keeps its pre-edit disposition (Slice 1: verification run, contrast fixture)
- A card's floor-rule opt-out still waives a failure the story causes (Slice 1: verification run, contrast fixture)
- The sweep's mode list, priority anchors, and known-issue predicates are unchanged (Slice 1: verifier review)

### Worth watching in next real use
- A real `/plan` run puts a gap its own slices create in a slice, and its gate shows fewer potholes for the developer to pull back
- A real plan with several slices puts each regression's criterion in the slice whose change causes it
