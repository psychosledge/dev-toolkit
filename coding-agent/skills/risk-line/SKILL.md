---
name: risk-line
description: The shared risk-line shape, its High, Medium, and Low anchors, and what counts as a real incident. Read by /story and by any step that weighs setting work aside. Not normally invoked directly.
---

# Risk line

A risk line rates what happens if a call turns out wrong, such as a story never shipping or a finding set aside.

## Shape

`Risk: <High|Medium|Low>. <one sentence naming what happens if it goes wrong and how likely>`

The rating is one of the three words exactly.

## Anchors

- Low: it might recur, but it would only mean the agent improvises, and it's highly unlikely to make the wrong decision.
- Medium: a wrong outcome is possible and costs rework, but it stays recoverable.
- High: if this goes bad it goes real bad. Not likely, but anything north of zero makes it scary.

When the outcome costs rework but stays recoverable, what exists today decides between Low and Medium:

- Low: what exists is right as far as it goes and only lacks something, such as a check, a reminder, or information. The rework comes only if a person or agent then slips or decides without it.
- Medium: what exists produces a wrong result by itself, with nobody making a mistake.

Either way, the risk sentence also says how likely that outcome is, separately from what would cause it.

## Real incident

A real incident is a real run, review, or use that exhibited the problem, or a `skill-testing` baseline that reproduced it, which the input names. A problem the writer only foresees, or an incident the input doesn't name, is no incident.

When a code review judges a finding, including one it inherits from `plan.md`:

- The input is the diff, the verifier's report, `story.md`, `plan.md`, a matching held-findings entry, and the developer's messages.
- The review under way is no incident for a finding it raised.
- An earlier verifier or autonomous review that only raised the finding from reading the code is no incident.
