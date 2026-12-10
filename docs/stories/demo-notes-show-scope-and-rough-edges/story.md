# Demo notes show what was left out

## Summary

When this story is done, demo prep shows each item's deliberate exclusions and its top known rough edges.

## Background

Stakeholder feedback decides what gets addressed next. Stakeholders can only react to what they see, including what was left out on purpose.

## What needs to happen

- Each demo item gets at most two extra lines: "Not in this demo" and "Known rough edges" (up to three high-priority potholes).
- An empty line is omitted.
- The lines are still available after the story's working files are deleted at landing.

## Notes

- Design: `design.md` in this directory.
- Depends on `explicit-scope-boundary-on-stories`.
- File: `coding-agent/skills/demo-prep/SKILL.md`.
- Required test: demo-prep on a landed story shows both lines.

## Acceptance criteria

- A demo plan item shows what was excluded on purpose and up to three top rough edges.
- An item with no exclusions or rough edges shows neither line.
- A story that has already landed still shows both lines.

## Out of scope

- Medium and low priority potholes
Everything else: out
