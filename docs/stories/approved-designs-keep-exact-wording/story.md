# Approved designs keep their exact wording
Tier: core

## Summary

When this story is done, a developer who approves a design that proposes exact wording gets that wording built, because the saved design carries it.

## Background

For a guidance change, the design often is the text: the architect proposes the exact words to add, and the developer approves those words. The saved design records the decision and its reasons but drops the text itself. The implementer then has to find the approved words in the session history or write its own, and a fresh session has no history to search.

## What needs to happen

- When a design proposes exact text for a file, the saved design includes that text word for word.
- The implementer builds from the saved text.

## Notes

- File: coding-agent/agents/architect.md, Output Format (the ADR body sections) and Persisting ADRs.
- Incident: guidance-edits-take-a-light-lane Slice 1. The architect presented the full proposed CLAUDE.md section at the design gate, but the ADR it appended to plan.md had no copy. The coder recovered the approved text from the session transcript jsonl and matched it byte for byte.
- Possibly coding-agent/agents/coder.md, if the coder needs a rule to build from the saved text.

## Acceptance criteria

- A developer who approves a design with proposed text finds that same text in the saved design.
- What gets built matches the approved text, including when the implementer starts in a new session.
