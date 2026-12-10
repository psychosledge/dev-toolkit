# Review item numbers match what the reviewer sees

## Summary

When this story is done, a developer reviewing a change can trust that every number shown next to a review finding is the number that finding answers to, so approving a numbered fix list fixes exactly the items they saw.

## Background

At the end of a code review, the reviewer gets a list of fixes to approve and other lists of suggestions. Each item has a number the developer uses to change or approve it. In a recent review, the fix list held items 1, 2 and 6, but the screen showed 1, 2 and 3. Item 6 disappeared from view, and calling out "3" would have hit an item the developer never saw under that number. The developer can approve a batch of fixes believing it is one set of changes and get a different set.

## What needs to happen

- Change how `/code-review` writes numbered findings so the number on screen is always the item's own number, in the end-of-review summary and in the per-group walk.
- Cover every list in the end-of-review summary: fixes to make now, optional improvements, test-removal candidates, deferred items and potholes.
- Test the change against the incident review, replayed with a fix list of items 1, 2 and 6.

## Notes

- File: `coding-agent/commands/code-review.md`, Step 2c item 5 and item 10 (per-group findings), Step 2e (consolidation bullets at lines 185 to 188, plus the Deferred and Potholes headings).
- Root cause: items written as a Markdown ordered list (`6. ...`) render renumbered from 1. Proposed mechanism: each item is a bullet that opens with its number as a bold label, such as `- **#6** ...`.
- Consolidation keeps the walk's numbers; it assigns no new ones.
- Baseline scenario for `skill-testing`: the Slice 2 consolidation from repo-specific-workloop-overrides, with a fix-now queue of #1, #2 and #6, Optional improvements #3 and #5, and Kill-Matrix #7 and #8.

## Acceptance criteria

- A developer viewing the end-of-review summary sees each item with its real number. A fix list of items 1, 2 and 6 shows as 1, 2 and 6.
- Every list in the summary shows its items' real numbers, including the optional improvements and the test-removal candidates.
- A developer viewing a single group's findings during the walk sees each finding with its real number.
- A developer who approves the fix list gets exactly the items shown in it, and calling out a number changes exactly the item shown with that number.
- The closing question's list of numbers to fix matches the numbers shown in the fix list above it.
- A number a developer saw during the walk refers to the same item in the end-of-review summary.

## Out of scope

- Reviewer Mode's numbered list of proposed PR comments
- Numbered lists in other workloop commands, such as `/story` proposed criteria and `/plan` slices
Everything else: out
