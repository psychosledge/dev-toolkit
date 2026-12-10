# Workspace rules every story follows

## Summary

When this story is done, a developer keeps one personal list of rules every story in a workspace follows, and each story applies them unless its card opts out.

## Background

Some expectations hold for every story in a codebase, such as "errors are logged." Restating them per card is noise, and forgetting them means rework.

## What needs to happen

- Each workspace has a required list of implied rules, which may say "none."
- The first story drafted in a workspace without the list asks for it, optionally suggesting candidates from the repo's documented conventions.
- The story gate shows one line naming the rules that apply.
- Planning turns applicable rules into criteria, and review flags a violation.
- A card can opt out of a rule by naming it.

## Notes

- Design: `design.md` in this directory.
- Depends on `explicit-scope-boundary-on-stories` (opt-out lines, the gate).
- New workloop-config field `Implied scope:`, following the global "Project Config Memory" pattern.
- Extends the guardrail mapping in `coding-agent/agents/planner.md` Step 3, "When the story points at another repo's conventions," to the story's own repo.
- Pre-filling candidates from repo conventions is opt-in.
- `coding-agent/agents/planner.md` Step 3 item 2 says "only when the floor (Step 6.3) or `Everything else: in` puts them in scope." and omits card criteria, which disposition (e) includes. When the implied-rule clause in `design.md`, Change spec, planner.md, adds "an implied rule" there, it names card criteria too.

## Acceptance criteria

- The first story drafted in a workspace with no rule list asks for one, and "none" is accepted and not asked again.
- The story gate shows which workspace rules apply.
- A story whose work falls under a rule has that rule as a criterion, and review flags work that breaks it.
- A card that opts out of a rule by name isn't held to it.

## Out of scope

- Syncing rules into a repo's `CLAUDE.md`
Everything else: out
