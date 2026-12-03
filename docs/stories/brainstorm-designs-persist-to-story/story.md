# Brainstorm designs are saved with the story that follows
Tier: core

## Summary

When this story is done, a design formalized in a brainstorm before any story exists is saved with the story that follows it, and planning uses it.

## Background

When a brainstorm formalizes into a design before any story exists, the architect has nowhere to save it. The design survives only in the conversation.

## What needs to happen

- With no active story, the architect returns the full design and says it is unsaved.
- The next story drafted saves that design alongside the story.
- Planning reads the saved design and never overwrites it.

## Notes

- Incident: the `/brainstorm levels` session on 2026-12-03 returned its ADR unpersisted.
- Files: `coding-agent/agents/architect.md` "Persisting ADRs", `coding-agent/commands/story.md`, `coding-agent/agents/planner.md`. Target file: `docs/stories/<slug>/design.md`.
- Proposed fix from the architect: "When no active story exists (a formalized brainstorm), return the ADR in full to the caller and say it is unpersisted. /story writes it to docs/stories/<slug>/design.md for the new story, and the planner reads design.md as input and never overwrites it."
- Out of scope: persisting brainstorms that never formalize.

## Acceptance criteria

- After formalizing a brainstorm with no story, the developer is told the design isn't saved yet.
- Drafting the next story saves the design with it.
- Planning that story uses the saved design and leaves it unchanged.
