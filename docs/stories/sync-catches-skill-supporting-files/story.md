# Sync catches changes to a skill's supporting files
Tier: core

## Summary

When this story is done, a developer running the sync in dev-toolkit sees every change to a skill, including changes to the reference files that sit beside its main instructions.

## Background

Some skills keep part of their guidance in reference files next to the main instructions, such as the Contract skill's ledger and verifier references. The sync only compares a skill's main file, so a change made only to a reference file looks identical and never reaches the live setup, or never comes back to the repo.

## What needs to happen

- The sync compares every file in a skill's folder, in both directions.
- A skill counts as changed when any of its files differs, and the report names which files differ.

## Notes

- File: .claude/commands/sync-global.md, Step 1 Discovery (skills paragraph) and Step 2 classification. This is the repo's own tooling, never synced.
- Incident: executable-contract-per-component added contract/ledger.md and contract/executable-verifier.md beside SKILL.md; a later change to only one of them would classify the skill as Identical.

## Acceptance criteria

- A change made only to a skill's reference file shows up in the sync report as a changed skill, naming that file.
- Syncing that skill copies the changed reference file.
