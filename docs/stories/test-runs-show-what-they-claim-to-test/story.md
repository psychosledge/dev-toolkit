# Test runs show what they claim to test

## Summary

When this story is done, a developer reading a skill-testing run's result can trust that the run saw only the guidance version and context it claims to have tested.

## Background

A skill-testing run is the evidence that decides whether a guidance change ships. Three things can quietly undermine that evidence. A run can read the edited guidance while it is still supposed to be testing the old version. A replay of a past incident can run under newer guidance than the incident did, so a clean result tells you nothing about whether the failure still happens. And the toolkit's own instructions can reach a run that is meant to work under a test project's instructions, so the run's choices may not come from what it was given. Each of these happened in one slice, and one of them led a review to treat two clean replays as evidence until the cause was found.

## What needs to happen

- A run is never exposed to an edit of the guidance it is testing, and is not invited to open copies of it
- A replay of a past incident runs under the guidance as it stood when the incident happened, and the record says when later changes touched the incident's subject
- A run that reports outside instructions may have shaped its result is not counted as clean evidence either way

## Notes

- Incidents: potholes-a-real-user-can-reach Slice 1. baseline-incident-2 diffed the worktree planner.md its loaded-copy line named and read the edited text mid-run. The incident replays ran under current planner.md, and commit 776404e had added text settling the incident pothole's subject after the incident at 172639c, so neither replay could reproduce it. Two baselines under the 172639c planner.md said the session-injected dev-toolkit CLAUDE.md may have shaped their calls.
- Touch point: .claude/skills/skill-testing/SKILL.md, "Replay a recorded incident" (currently prescribes the current file under test) and "A file the session already loaded" (currently declares a run under the loaded-copy lines valid).
- Editing skill-testing changes agent behavior, so the skill-testing protocol applies to its own edit.
- Sequenced ahead of review-numbers-match-what-is-shown and each-pothole-comes-with-a-recommendation, which both replay past incidents.

## Acceptance criteria

- A baseline run never sees the edited version of the guidance it tests, even when the edit is made while the run is in flight.
- Replaying a past incident runs it under the guidance from the incident's time, and a developer can see whether any later change touched what the incident was about.
- A run that reports outside instructions may have shaped its result is not counted as clean evidence that a failure happens or doesn't.
- A developer reading a run's record can see which version of the guidance the run tested.

## Out of scope

- Re-running or re-judging test runs from stories already landed
- Changing what counts as a baseline failure
Everything else: out
