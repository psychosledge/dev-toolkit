# dev-toolkit — Project Context

This repo is a personal dev toolkit, not an application project. There is no build system, test suite, or deployable artifact at the repo root. Work here is primarily authoring and maintaining text files.

## Branching

- Model: trunk-based
- Trunk: main
- Feature branches: no
- Release: direct push

## The two CLAUDE.md files

`coding-agent/CLAUDE.md` is a **sync payload** — its contents are destined for `~/.claude/CLAUDE.md` to become global Claude instructions applied in every session on this machine. It is not project context for this repo.

This file (`CLAUDE.md` at the repo root) is the project context for working in dev-toolkit itself.

Never treat these as the same file or apply one in place of the other.

## Working in this repo

- Edit agent and command files in `coding-agent/` first. Run `/sync-global` after to push changes live to `~/.claude/`.
- Never edit `~/.claude/` files directly when making a lasting change — the repo copy will overwrite them on the next sync.
- After any set of changes to `coding-agent/`, commit to the repo and then sync. The repo is the record; `~/.claude/` is the runtime.
- Behavior-shaping edits to files under `coding-agent/` or `.claude/`, or to this `CLAUDE.md`, follow the `skill-testing` skill before commit: one baseline subagent run before the edit, one verification run after. Edits the skill lists as untested ship without a test.
- `.claude/` holds this repo's own tooling (`/sync-global`, `skill-testing`). It is never synced to `~/.claude/`.
- `reference/` holds vendored third-party material for study, with provenance in `reference/README.md`. It is never synced to `~/.claude/`, and its scripts are never executed.

## How a change lands

The workloop commands and agents (`/story`, `/plan`, `/slice`, `/auto-slice`, `/auto-story`, `/code-review`, and the agents they dispatch) are this repo's product. Changes to this repo don't run through them, whatever their size, and get no story, plan, or verifier review.

1. Start from a gap report that names a real incident, or from the developer's direct request. A failure someone only imagines gets no edit and no written record.
2. For a behavior-shaping edit, reproduce the failure with a `skill-testing` baseline. A gap report's incident is the scenario. When the baseline shows nothing to fix, stop and tell the developer.
3. Edit. Replace or remove existing text where that fixes the failure, before adding any.
4. Re-run the same scenario until it passes.
5. Commit without waiting for approval. Report the commit, a summary of the diff, and each run's result.
6. Run `/sync-global` when the change touches `coding-agent/`. The developer approves each file there, and pushes.

A gap report with a real incident that the baseline doesn't reproduce goes to `docs/held-findings.md`: a `##` title naming what a user would see, then **File:** (file and section), **Modes:**, **Proposed fix:**, **Baselines:**, **Resume when:** (the run behavior that would show it again), and **From:** (the gap report). It gets worked on when that behavior happens in a real run.
