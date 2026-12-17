# Plans keep the gaps they create in scope

## Summary

When this story is done, a developer approving a plan sees every gap the plan's own changes would create covered by a slice, and only gaps that exist with or without the story are set aside as potholes.

## Background

Planning lists the failure modes a story is silent on and sets aside the ones outside its scope as potholes for later. It treats a gap that already exists the same as one the plan's own change will cause. In a recent plan, a change to show each review item's real number in the end-of-review summary would have left the follow-on fix step still showing the old numbers. The two only disagree once the change lands. The plan filed this as a low-priority pothole, and the developer had to pull it back at approval. A gap the story creates is a defect of the story, and setting it aside ships a regression.

## What needs to happen

- Change how the planner sorts the failure modes it finds, so a mode that works today and breaks only once the plan's slices land gets a criterion in the slice whose change causes it.
- Keep potholes for modes that break the same way with or without the story.
- Test the change against the incident plan.

## Notes

- File: `coding-agent/agents/planner.md`, Step 3 failure-mode sweep, disposition ladder (a) through (f).
- Proposed mechanism: a new rung right after (a). A mode that works today and breaks only once the plan's slices land takes `covered: Slice N`, with a criterion in the slice whose change causes it. It sits ahead of the exclusion rung, since breaking an excluded area changes it. Rung (f) then holds only modes that break the same way with or without the story.
- Baseline scenario for `skill-testing`: re-plan `review-numbers-match-what-is-shown` under the pre-edit planner. The fix loop's re-walk mode lands as `pothole (low)`. Expected after the edit: `covered: Slice 1`. The story and its plan are at commit b0eb31c.
- Related: `each-pothole-comes-with-a-recommendation` handles introduced potholes at code review's commit gate.

## Acceptance criteria

- A developer approving a plan sees each gap the plan's own changes would create covered by a slice, with a criterion in the slice whose change causes it.
- A gap that exists the same way with or without the story is still set aside as a pothole, excluded, or marked pre-existing, as it is today.
- Replaying the incident plan puts the fix step's mismatched numbering in a slice, and the potholes list no longer holds it.

## Out of scope

- How pothole priority is assigned
- Code review's handling of gaps a change introduces
- Changing how the sweep finds failure modes
Everything else: out
