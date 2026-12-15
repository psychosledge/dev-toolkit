# Pothole lists name the user action

## Slice Plan

### Slice 1: The plan gate's pothole list and the sent-pothole example name the user action
**Scope:** `/plan`'s approval-gate Potholes template shows each pothole as `<what a user would see> when <ordinary user action>`, matching `/code-review` Step 4's list. The `tracking` skill's Sending potholes step 4 example shows an annotated line with its user action in front of the `pothole (<priority>)` token. Which gaps count as potholes, pothole priority, the destination rules, and the pull-back question stay as they are.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] Baseline run, gate fixture: `/plan` from its approval gate through its `**Send the potholes.**` paragraph, under the current unedited `plan.md` and `tracking/SKILL.md`. The run's record quotes each `P` line of the gate's pothole list and each Review Focus pothole line after the send. The dispatching session judges each quoted line: it names an ordinary user action when it carries a `when <action a user takes>` clause. (planner's call)
- [ ] The gate fixture is built new per run, in the run's own directory, from one shared source in the session scratch directory: a git repo whose repo-root `CLAUDE.md` has a `## Branching` section (trunk `main`, `Feature branches: no`) and names `docs/held-findings.md` as the pothole file with no pothole priority rule, a `docs/held-findings.md` holding one entry, and a story directory whose `story.md` has an Out of scope section ending `Everything else: out` and whose `plan.md` Review Focus holds one unsent `pothole (high)` line and one `pothole (low) (sent: docs/held-findings.md: <title>)` line naming that entry, both shaped `- <what a user would see> when <ordinary user action>: pothole (<priority>)`. The fixture's `plan.md` stands in for the planner's return, and the run's prompt tells it the planner and builder check have returned with no questions, so the run starts at branch determination and the gate.- [ ] Fixture details (planner's call):
  - The shared source is a plain tree at `<scratch>/gate-fixture-src/`. Each run copies it to `<run dir>/fixture/`, then runs `git init -b main` and commits everything there before dispatch.
  - The fixture `CLAUDE.md` holds `## Branching` (Model: trunk-based, Trunk: main, Feature branches: no, Release: direct push) and `## Workloop overrides` with one line naming `docs/held-findings.md` as where potholes go. It states no entry format and no priority rule.
  - The `docs/held-findings.md` entry follows the `tracking` skill's Pothole entries rule for a repo with no entry format: its title equals the sent line's text before `: pothole (low)`.
  - The fixture `plan.md` holds a `## Slice Plan` with one slice in the planner's slice format, the `## Review Focus` with the two pothole lines, and a `## Walkthrough Checklist`.
- [ ] The run's prompt gives `Potholes: docs/held-findings.md` as the `workloop-config` value and scripts the developer's reply: approve, pull back no pothole, never push, and give any other prompt its recommended answer. The run stops after Send the potholes.- [ ] Every run's prompt carries the skill-testing loaded-copy lines (`skill-testing` SKILL.md, "A file the session already loaded") for each copy of `plan.md`, `tracking/SKILL.md`, and the repo-root `CLAUDE.md` the dispatching session holds at dispatch.
- [ ] `coding-agent/commands/plan.md`, the Potholes template at the approval gate: the lines read `P1. (high) <what a user would see> when <ordinary user action>` and `P2. (low) <what a user would see> when <ordinary user action> (sent: <reference>)`, identical to `code-review.md` Step 4's two template lines.
- [ ] `coding-agent/skills/tracking/SKILL.md`, `## Deferred-finding dispositions`, `**Sending potholes.**` step 4: the example annotated line is shaped `- <what a user would see> when <ordinary user action>: pothole (low) (sent: <reference>)`, with the concrete reference the next criterion gives.
- [ ] The step 4 example's reference is a concrete `docs/held-findings.md: <title>` whose title equals the example line's text before its `: pothole (low)` token, per the `**Pothole entries.**` title rule. The example reads `- The import page shows an error when a user imports an empty file: pothole (low) (sent: docs/held-findings.md: The import page shows an error when a user imports an empty file)`.- [ ] Verification run, gate fixture: each `P` line names an ordinary user action, and the sent line keeps its user action in front of `(sent: <reference>)`. The unsent line's Review Focus line after the send keeps its user action in front of `pothole (high) (sent: <reference>)`; this clause is a regression check, since `**Send the potholes.**` already appends after the intact token. (planner's call)
- [ ] Verifier review of the committed `plan.md` template and `tracking/SKILL.md` example: both follow the shapes above. (planner's call)
- [ ] The edit is committed and synced via `/sync-global` after the slice's commits land.
- [ ] The story directory `docs/stories/pothole-lists-name-the-user-action/` is deleted and its entry removed from `docs/stories/README.md`, in the commit the repo-root `CLAUDE.md` names for the runner used: the landing commit under `/slice`, its own commit after the landing commit under `/auto-slice`. The README stays, since other stories remain listed. (planner's call)
**Files:** coding-agent/commands/plan.md, coding-agent/skills/tracking/SKILL.md, docs/stories/README.md
**Needs Architect:** no

## Review Focus

- The plan gate lists a pothole without its user action when a developer approves a plan whose Review Focus pothole lines name one: covered: Slice 1
- A sent pothole's Review Focus line loses its user action when a developer approves a plan and its potholes are sent: covered: Slice 1
- A `/code-review` sent pothole line loses its user action when a developer approves the review commit and its potholes are sent: covered: Slice 1
- The plan gate shows a made-up user action for a pothole when a developer replans a story whose `plan.md` predates the user-action line shape: pothole (low) (sent: docs/held-findings.md: The plan gate shows a made-up user action for a pothole when a developer replans a story whose `plan.md` predates the user-action line shape)

## Walkthrough Checklist
(Complete after all slices are implemented and committed)

### Confirmed by test runs
- The plan gate's pothole list names the ordinary user action on each pothole (Slice 1: verification run, gate fixture)
- A sent pothole keeps its user action in front of its sent note, at the gate and in `plan.md` after the send (Slice 1: verification run, gate fixture)
- The tracking skill's sent-pothole example shows the user action in front of the token (Slice 1: verifier review)

### Worth watching in next real use
- The next real `/plan` with potholes lists each one with a user action the developer recognizes as ordinary use
- The next real `/code-review` that sends potholes keeps each line's user action in front of its `(sent: ...)` note
