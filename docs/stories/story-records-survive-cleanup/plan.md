# Story records survive the story's cleanup

## Deferred findings

- coding-agent/commands/slice.md, Step 4 (Plan update) and Step 5 item 1. On a gated final slice in a repo that deletes story folders, `/code-review` Step 4 deletes `docs/stories/<slug>/`, then `/slice` Step 4 updates a plan.md that no longer exists and Step 5 reads the walkthrough checklist from it. The final Status never reaches history. Deferred: file outside this diff, the approved design left it unchanged, and the gap predates this story.
