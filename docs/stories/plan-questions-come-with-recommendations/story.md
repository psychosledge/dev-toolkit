# Plan questions come with recommendations
Tier: core

## Summary

When this story is done, a developer reviewing a plan can answer each question that only they can settle by accepting or overriding a recommendation that comes with it.

## Background

Planning ends with a short list of questions only the developer can answer. Today each question arrives bare, and the developer almost always asks for a recommendation before deciding. That's an extra round trip on every plan, and the reasoning behind each recommendation comes only after the developer asks for it.

## What needs to happen

- Every question in the plan's "only you can answer" list carries a recommended answer and a one-line reason.
- The questions stay the developer's to decide. A recommendation doesn't count as an answer until the developer accepts it.
- The developer can accept every recommendation in one reply.

## Notes

- Files: `coding-agent/commands/plan.md` (the Theirs pile and the presentation step), and `coding-agent/agents/planner.md` (the questions the planner hands back).
- Incident: on `mutation-checks-never-borrow-run-files`, `/plan` presented two questions without recommendations. The developer replied "what are your recommendations for the 2 questions?" before approving.
- The architect's clarifying questions and other human gates are outside this story.

## Acceptance criteria

- A developer reviewing a plan sees a recommended answer, and the reason for it, beside every question only they can answer.
- A developer who agrees with every recommendation can approve the plan in one reply without asking for advice first.
- A developer who overrides a recommendation sees the plan follow their answer.
- A recommendation the developer hasn't confirmed never shows up in the plan as a settled decision.
