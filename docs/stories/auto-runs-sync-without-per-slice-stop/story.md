# Autonomous runs sync without a stop per slice
Tier: core

## Summary

When this story is done, a developer running a whole planned story autonomously in dev-toolkit is interrupted only for design approvals and real problems, not once per slice to approve syncing the slice's own changes.

## Background

Plans in dev-toolkit end each slice by syncing its changes to the live global setup. The sync command always stops for approval, so an autonomous run that promised to interrupt only for design approvals and named stops pauses after every slice for a decision the developer already made when approving the run.

## What needs to happen

- An autonomous run syncs a slice's own committed changes without a separate approval when nothing else has drifted.
- Any other drift (changes made directly to the global setup, diverged files, unrelated files) still stops the run for the developer.

## Notes

- Files: coding-agent/commands/auto-slice.md (Boundaries), coding-agent/commands/auto-story.md, possibly coding-agent/agents/planner.md (per-slice sync criterion in dev-toolkit plans).
- Alternative: the planner puts one sync criterion on the final slice in dev-toolkit plans.
- Incident: executable-contract-per-component paused for a sync approval after each of its five slices.

## Acceptance criteria

- An autonomous run over a multi-slice dev-toolkit plan completes every slice's sync without asking, when the only drift is that slice's own committed changes.
- When the global setup holds a change the repo doesn't, the run stops and shows it before syncing.
