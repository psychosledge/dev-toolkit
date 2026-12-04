# Recorded incidents set the baseline
Tier: core

## Summary

When this story is done, a developer testing a fix for a recorded incident sees the first baseline replay that incident, so the first test run shows the failure the fix is for.

## Background

A gap report records the incident that exposed the gap, and testing the fix starts with a baseline run that should show that failure. The test protocol asks for a realistic scenario and says nothing about the recorded incident. A session can build its own scenario, run it several times without the failure appearing, and only then fall back to the incident. The rule that the incident is the baseline sits in the global instructions, outside the protocol the session follows while testing.

## What needs to happen

- When a story records an incident, the first baseline replays it, rebuilt from what the incident left behind.
- A made-up scenario runs only after the replay, or when the incident can't be rebuilt.

## Notes

- Incident: blind-drafts-stay-blind baselines, 2026-12-03 and 2026-12-04. The story's Notes recorded run F of brainstorm-designs-persist-to-story, and its fixture and prompt could be recovered from scratch files and the session transcript. The session built a synthetic fixture and ran four baselines that all passed. The fifth run replayed run F and reproduced the failure on the first try.
- File: `.claude/skills/skill-testing/SKILL.md`, The Cycle ("Baseline first") and Running a Test.
- The existing rule is in `coding-agent/CLAUDE.md`, Improve the Agents: "The incident becomes the baseline scenario when `dev-toolkit` tests the fix."
- Proposed fix from the report: "When the story records an incident, the first baseline replays it: the same fixture and prompt, rebuilt from what the incident left behind. A synthetic scenario comes only after the replay, or when the incident can't be rebuilt."

## Acceptance criteria

- A developer testing a fix for a story with a recorded incident sees the first baseline replay that incident.
- When the incident can't be rebuilt, the developer is told so before a made-up scenario runs.
- A story with no recorded incident is tested as today.
