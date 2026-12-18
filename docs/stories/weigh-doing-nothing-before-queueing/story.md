# Weigh doing nothing before a story joins the queue

## Summary

When this story is done, a developer approving a new story sees what happens if it never ships, and a story with little at stake is held instead of queued.

## Background

The story queue grows faster than it shrinks. A story is weighed against doing nothing only late, after it has been planned, and sometimes the answer is that nothing needs to change. On 2026-12-15, weighing each of the ten in-flight stories against doing nothing dropped two, held three, and narrowed one, and one story had already cost a full planning run before it closed with no change. Asking the question when the story is written costs one sentence.

## What needs to happen

- Story drafting states what happens if the story never ships, whether a real incident prompted it, and a one-sentence risk line rating that outcome High, Medium, or Low.
- When no real incident prompted the story and its risk is Low, drafting recommends holding it with the project's held findings, with the incident that would bring it back.
- The developer decides at the approval gate. A held story is recorded where held findings live and adds nothing to the queue.

## Notes

- Files: `coding-agent/commands/story.md` (Story structure, Process steps 4 to 7). Held destination: `docs/held-findings.md` in dev-toolkit. Outside dev-toolkit, the destination is open: the `tracking` skill's Potholes destination is a candidate.
- Risk line shape: `Risk: <High|Medium|Low>. <one sentence naming what happens if it goes wrong and how likely>`. The developer's anchors: "Low: it might recur, but it would only mean the agent improvises, and it's highly unlikely to make the wrong decision." "High: if this goes bad it goes real bad. Not likely, but anything north of zero makes it scary."
- Shares the risk line definition with `set-aside-findings-show-their-risk`. Whichever lands first defines it.
- `skill-testing` baseline: draft a card for one of the three stories held on 2026-12-15 (`review-catches-a-misread-criterion`, `implied-scope-for-every-story`, `demo-notes-show-scope-and-rough-edges`, cards at commit c3f65db). Expected: a hold recommendation.
- Doing nothing: stories keep entering the queue unweighed, and the next triage repeats this one.
- Explore the recommendation rules for every disposition (fix, defer, skip, hold, drop) and set them. `each-pothole-comes-with-a-recommendation`'s pothole drop rule is a starting point.

## Acceptance criteria

- A developer reviewing a drafted story sees what happens if it never ships, whether a real incident prompted it, and a one-sentence risk line.
- A story with no real incident behind it and a Low risk comes with a recommendation to hold it, naming the incident that would bring it back.
- A developer who accepts the hold sees the story recorded with the held findings and absent from the queue.
- Replaying the draft of one of the three stories held on 2026-12-15 produces a hold recommendation.
- A developer who overrules a hold recommendation gets the story queued as usual.

## Out of scope

- Re-triaging stories already in the queue
- Changing how pothole priority is assigned
Everything else: out
