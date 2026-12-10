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
- Behavior-shaping edits to files under `coding-agent/` or `.claude/`, or to this `CLAUDE.md`, follow the `skill-testing` skill before commit: one baseline subagent run before the edit, one verification run after. Mechanical and reference-only edits ship without a test.
- `.claude/` holds this repo's own tooling (`/sync-global`, `skill-testing`). It is never synced to `~/.claude/`.
- `reference/` holds vendored third-party material for study, with provenance in `reference/README.md`. It is never synced to `~/.claude/`, and its scripts are never executed.
- `docs/stories/<slug>/` is tracked while the story is in flight. Delete the directory in the commit that lands its last slice. Under `/auto-slice`, the deletion lands in its own commit after the slice's landing commit. Under `/auto-story`, it lands after the whole-branch review.
- `docs/stories/README.md` lists the in-flight stories in order. Remove a story's entry when its directory is deleted, and delete the README with the last one.

## Workloop overrides

### Failure-mode sweep findings

Potholes from the planner's failure-mode sweep go to `docs/held-findings.md`. A pothole's priority follows one question: does the guidance, as this plan leaves it, state a step that produces the failure when an agent follows it literally? Yes is high. Silent is low. This rule replaces the planner's three priority anchors in this repo.

An entry in `docs/held-findings.md` is a `##` title naming what a user would see, then **File:** (file and section), **Priority:** (high or low), **Modes:**, **Resume when:** (the run behavior that would show the mode), and **From:** (the story slug). Its reference on the Review Focus line is `docs/held-findings.md: <title>`.

A held finding becomes a story after a real run exhibits it or a `skill-testing` baseline reproduces it.

### Walkthrough checklist

A plan's `## Walkthrough Checklist` holds two lists, in this order, and no item outside them:

- `### Confirmed by test runs`: behavior a slice's `skill-testing` verification run, or its verifier review of a committed file, shows. Each item is shaped `- [ ] <behavior> (Slice N: <test run>)`, or `- [ ] <behavior> (Slice N: <test run>; Slice M: <test run>)` when more than one slice confirms it.
- `### Worth watching in next real use`: behavior that shows only after sync, in a real session. Each item is shaped `- [ ] <behavior>`, with no test run named.

A `<test run>` is free text naming a run or review the named slice's criteria list, such as `verification run, override fixture` or `verifier review`.

This rule replaces the planner's hands-on walkthrough checklist in this repo.
