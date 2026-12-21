# Set-aside findings show their risk

## Summary

When this story is done, a developer deciding whether to set aside a gap or finding sees a one-sentence risk line on each one.

## Background

Reviews and plans rate potholes by how likely a user is to hit them, and they give a short reason for deferring or skipping a finding. Neither tells the developer what happens if setting it aside turns out wrong, or how hard that would be to recover from. The reviewer weighs this privately, and it rarely reaches the developer, who has to triage without it.

## What needs to happen

- One shared definition of the risk line: High, Medium, or Low, then one sentence naming what happens if it goes wrong and how likely that is.
- The risk line appears on gap reports, on code review findings that are deferred, skipped, or sent as potholes, on planning potholes and the known-issues question, on held findings, and on gaps a skill test accepts without fixing.
- Priority stays where it is today, alongside the risk line.
- Where a recommendation sets a finding aside, it weighs the same two questions the story gate does: whether a real incident showed the problem, and its risk. A finding with no incident and a Low risk leans toward holding or dropping it, and the reason names both.

## Notes

- Files: `coding-agent/CLAUDE.md` (Improve the Agents, gap report), `coding-agent/commands/code-review.md` (Step 2c disposition labels, Step 3b, Step 4 Potholes), `coding-agent/commands/plan.md` (tech-debt fold question, Potholes block), `coding-agent/agents/planner.md` (Review Focus pothole lines), the repo `CLAUDE.md` held-findings entry format, `.claude/skills/skill-testing/SKILL.md`, `coding-agent/commands/auto-slice.md` and `auto-story.md` end reports.
- The main session writes the risk line. The verifier supplies facts.
- Priority measures likelihood and reach. Risk adds consequence and recoverability.
- Sits next to the recommendation reason from `each-pothole-comes-with-a-recommendation`. Plan after that story lands.
- Shares the risk line definition with `weigh-doing-nothing-before-queueing`.
- Extends `weigh-doing-nothing-before-queueing`'s hold rule from the story gate to every set-aside recommendation. Plan after that story lands.
- Explore which dispositions the lean applies to (fix, defer, skip, hold, drop). The pothole drop lean from `each-pothole-comes-with-a-recommendation` is a starting point.
- Doing nothing: the developer keeps triaging set-aside findings without seeing their consequence. Risk: Medium. A rare finding whose failure is costly gets dropped alongside harmless ones, and nothing on screen tells them apart.

## Acceptance criteria

- A developer reading a gap report sees a one-sentence risk line rating it High, Medium, or Low.
- A developer at a code review's commit gate sees a risk line on every finding being deferred, skipped, or sent as a pothole.
- A developer approving a plan sees a risk line on each pothole and each known issue offered for folding in.
- Each held finding carries a risk line.
- A developer reading a skill test's result sees a risk line on each gap the test accepted without fixing.
- Every risk line follows the same shape and names both the consequence and its likelihood.
- A developer reading an auto-slice or auto-story end report sees the same risk line on each finding it set aside.
- A finding with no real incident behind it and a Low risk is recommended for holding or dropping, with a reason naming both.

## Out of scope

- Adding risk lines to existing held findings
- Changing how pothole priority is assigned
- Findings that are fixed now
Everything else: out
