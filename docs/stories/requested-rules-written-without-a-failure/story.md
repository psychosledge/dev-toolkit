# Requested rules get written even when testing finds nothing broken
Tier: core

## Summary

When this story is done, a story that asks for a rule to be written into the toolkit's guidance gets that rule, even when testing before the edit shows the agents already behave consistently.

## Background

The test routine for guidance edits starts with a check of how agents behave before the edit. Today, if that check finds no problem, the routine says to stop and write nothing. That's right when the edit only exists to fix a problem. It's wrong when the story's goal is to write the rule down, because agents that agree today are still relying on judgment nobody stated, and the next edit can unsettle that. One story already dropped a requested item this way, and a later plan only caught it because the planner raised it.

## What needs to happen

- The test routine tells apart an edit that fixes an observed problem from an edit that a story asks for as a stated rule.
- When a stated rule is requested and the before-edit runs agree, the rule is written to match the verdict they agreed on, and the after-edit runs confirm that verdict holds.
- When a stated rule is requested and the before-edit runs agree on a verdict the rule contradicts, that agreement is treated as the problem and the rule is written as a fix.
- An edit with no requested rule and no observed problem still stops without writing anything.

## Notes

- File: .claude/skills/skill-testing/SKILL.md, "The Cycle" > "Baseline first". Repo-local, never synced to ~/.claude/.
- Incident: /plan for docstring-rule-edge-cases. The planner flagged that a slice whose baseline runs agree would drop a rule the story requires. The human ruled the rule is written anyway, worded to match the agreed verdict. That ruling is recorded in that story's plan.md Test Protocol. The predecessor story, required-and-public-docstrings-survive, dropped its writing-mode item this way.
- Baseline scenario: a comment-quality fixture with a required Python docstring holding two accurate behavior clauses and one "This used to ..." clause. 5 runs on the current skill-testing text, under a task that names the stated-rule requirement. Check whether the agent stops without writing guidance when the runs agree.
- Behavior-shaping, so skill-testing applies to its own edit.

## Acceptance criteria

- A story that asks for a rule, whose before-edit runs already agree, ends with that rule written and matching the agreed verdict.
- A story that asks for a rule, whose before-edit runs agree on a verdict the rule contradicts, ends with the rule written as a fix.
- An edit that no story asks for as a rule, whose before-edit runs show no problem, still ends with nothing written.
