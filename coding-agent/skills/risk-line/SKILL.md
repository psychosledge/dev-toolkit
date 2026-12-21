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

## Real incident

A real incident is a real run, review, or use that exhibited the problem, or a `skill-testing` baseline that reproduced it, which the input names. A problem the writer only foresees, or an incident the input doesn't name, is no incident.
