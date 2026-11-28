# Docstring rule edge cases hold steady
Tier: core

## Summary

When this story is done, a required or public docstring gets the same verdict on every review run, even when it mixes strong and weak clauses, sits on a symbol of unclear visibility, cites another document, or conflicts with a project's own docstring convention.

## Background

The comment rules now keep a required or public docstring when it is accurate and flag it when it is wrong or likely to drift. Several cases sit between that rule and the older ones, and the reviewer settles them on its own judgment.

## What needs to happen

- A required or public docstring with one weak clause among strong ones is trimmed or kept by a stated rule.
- The rules say how to decide whether a function is public when the language or module doesn't make it explicit.
- A required or public docstring that cites a story, ADR, or another repo is judged by a stated precedence.
- A project's own docstring convention and the docstring rule have a stated precedence.
- Writing code keeps a docstring the work requires, instead of dropping it before review.

## Notes

- Deferred from the failure-mode sweep of required-and-public-docstrings-survive.
- File: coding-agent/skills/comment-quality/SKILL.md, and coding-agent/agents/coder.md for the writing case.
- Behavior-shaping, so skill-testing applies.

## Acceptance criteria

- A required docstring with one weak clause gets the same verdict across repeated review runs.
- A docstring on a symbol of unclear visibility gets the same verdict across repeated review runs.
- A required or public docstring citing a story or ADR gets a verdict that follows the stated precedence.
- A coder implementing an AC that requires a docstring writes it.
