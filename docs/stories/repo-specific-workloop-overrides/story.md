# Repo-specific workloop overrides in dev-toolkit

## Summary

When this story is done, a developer finishing a dev-toolkit story signs off against what the test runs already confirmed and a short list to watch in real use, not a hands-on checklist they can't carry out in this repo.

## Background

The workloop ends every story with a hands-on walkthrough of the finished feature. In dev-toolkit the feature is a change to how the agents behave, and that change only shows up after it is synced and used in another repo. So the developer gets a checklist they can't complete at sign-off, while the real evidence (the test runs each slice already made) goes unnamed. This repo already overrides one piece of shared workloop behavior, and that rule sits on its own. The new override would add a second one. Putting both under one heading shows a reader every place where dev-toolkit departs from the shared workloop.

## What needs to happen

- Give dev-toolkit's project instructions one section for its overrides of shared workloop behavior, and move the existing failure-mode sweep priority rule into it
- Add a walkthrough override to that section: each walkthrough item names the slice test run that confirms it
- At final sign-off, show two lists in place of the hands-on checklist: "confirmed by test runs" and "worth watching in next real use"

## Notes

- Incident (baseline scenario): explicit-scope-boundary-on-stories Slice 9, `/slice` Step 5 presented a 15-item hands-on walkthrough that can't be completed in dev-toolkit.
- Touch points: the repo-root `CLAUDE.md` (the current `## Failure-mode sweep findings` section moves under the new section), the planner's Step 5 (Produce the Walkthrough Checklist), `/slice` Step 5 item 1, `/auto-story` End of run step 3, `/auto-slice` end report item 7.
- Open question for /plan: can the override live only in the repo-root `CLAUDE.md`, the same way the sweep priority rule already replaces the planner's anchors? Or do the shared planner and `/slice` need a general hook that defers to a repo's walkthrough override?
- The walkthrough override applies to whichever repo declares it in its own `CLAUDE.md`, never by matching the repo name. A `skill-testing` fixture repo gets the two-list sign-off when its `CLAUDE.md` carries the override section, and the standard hands-on checklist when it doesn't.
- Editing the repo-root `CLAUDE.md` changes agent behavior, so the `skill-testing` protocol applies.

## Acceptance criteria

- A reader of dev-toolkit's project instructions finds every override of shared workloop behavior under one heading, starting with the failure-mode sweep priority rule.
- In a dev-toolkit plan, each walkthrough item names the slice test run that confirms it.
- At final sign-off in dev-toolkit, the developer sees a "confirmed by test runs" list and a "worth watching in next real use" list, and no hands-on checklist.
- When a dev-toolkit story runs end to end on the autonomous path, its sign-off shows the same two lists.

## Out of scope

- Changing the walkthrough in any repo other than dev-toolkit
- Rewriting the walkthroughs in plans for stories already in flight
- Recording or following up on "worth watching" items after sign-off
Everything else: out
