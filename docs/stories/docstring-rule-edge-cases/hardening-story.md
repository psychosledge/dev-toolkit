# Docstring verdicts hold for re-exports and linter conventions
Tier: core

## Summary

When this story is done, a public docstring gets the same verdict on every review run when the symbol is public only through a re-export, or when a linter sets the project's docstring convention.

## Background

The comment rules state how mixed-clause, unclear-visibility, citing, and convention-conflicting docstrings are judged. Two cases fall outside those rules.

## What needs to happen

- A symbol public only through a re-export in another file is judged public or not by a stated rule.
- A project docstring convention set by a linter config gets the same precedence as one in the project's CLAUDE.md, or a stated different one.

## Notes

- Deferred from the failure-mode sweep of docstring-rule-edge-cases.
- File: coding-agent/skills/comment-quality/SKILL.md.
- Behavior-shaping, so skill-testing applies.

## Acceptance criteria

- A docstring on a re-exported symbol gets the same verdict across repeated review runs.
- A docstring under a linter-set convention gets a verdict that follows the stated precedence.
