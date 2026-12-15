# Pothole lists name the user action

## Summary

A developer approving a plan's potholes sees the ordinary user action that runs into each one.

## Background

Review-time pothole lines and the plan's own pothole notes already name the everyday action that hits each pothole. The pothole list shown at the plan approval gate, and the example the toolkit gives for a pothole already sent elsewhere, still show only what a user would see. A developer approving that list can't tell whether ordinary use reaches each pothole.

## What needs to happen

- The plan approval gate's pothole list shows each pothole with the user action that runs into it
- The toolkit's example of a sent pothole shows the same shape, so the sent note keeps the user action

## Notes

- coding-agent/commands/plan.md, the Potholes template at the approval gate (P1/P2 lines)
- coding-agent/skills/tracking/SKILL.md, Sending potholes step 4 example
- Matches the shape /code-review's Step 4 list now uses
- From the Slice 2 review of potholes-a-real-user-can-reach

## Acceptance criteria

- A developer at the plan approval gate sees each listed pothole name the ordinary user action that runs into it
- A pothole that has been sent to its destination keeps its user action in front of the sent note

## Out of scope

- Changing which gaps count as potholes or how they are prioritized
- Dropping potholes no ordinary user action reaches
Everything else: out
