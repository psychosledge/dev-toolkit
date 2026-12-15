# Skipped findings have their own heading

## Summary

A developer finishing a code review sees every finding they left skipped under its own heading in the summary.

## Background

A code review's closing summary groups findings by what happens to them: fixed now, deferred, or sent as potholes. Skipped findings have no heading, so they land under the list meant for findings with no recommendation. The developer can't see at a glance which findings they chose to drop.

## What needs to happen

- The review's closing summary gets a heading for skipped findings
- The list for findings with no recommendation holds only those

## Notes

- coding-agent/commands/code-review.md, Step 2e Owner Mode consolidation list
- Baseline incident: a skill-testing run of /code-review put a skip item under Optional improvements
- From the Slice 2 review of potholes-a-real-user-can-reach

## Acceptance criteria

- At the end of a review, each finding the developer left skipped appears under a Skipped heading
- The list of optional improvements holds only findings with no recommendation
- A developer can call out a skipped finding by its number to change what happens to it

## Out of scope

- Changing which findings a review recommends skipping
Everything else: out
