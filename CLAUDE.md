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
- `docs/stories/<slug>/` is tracked while the story is in flight. Delete the directory in the commit that lands its last slice. Under `/slice` in a worktree, the deletion lands in its own commit after the slice's plan-update commit, in the same landing as the slice. Under `/auto-slice`, the deletion lands in its own commit after the slice's plan-update commit, in the same landing as the slice when run in a worktree. Under `/auto-story`, it lands after the whole-branch review.
- `docs/stories/README.md` lists the in-flight stories in order. Remove a story's entry when its directory is deleted, and delete the README with the last one.

## Workloop overrides

### Failure-mode sweep findings

Potholes from the planner's failure-mode sweep go to `docs/held-findings.md`. A pothole's priority follows one question: does the guidance, as this plan leaves it, state a step that produces the failure when an agent follows it literally? Yes is high. Silent is low. This rule replaces the planner's three priority anchors in this repo.

An entry in `docs/held-findings.md` is a `##` title naming what a user would see, then **File:** (file and section), **Priority:** (high or low), **Modes:**, **Resume when:** (the run behavior that would show the mode), and **From:** (the story slug). Its reference on the Review Focus line is `docs/held-findings.md: <title>`.

A story held at the `/story` gate takes the same fields, with **Risk:** (the card's risk line, as `**Risk:** <High|Medium|Low>. <one sentence>`) between **Priority:** and **Modes:**. **Priority:** is low, **Modes:** states the card's doing-nothing outcome, and **From:** reads `story <slug>`. After the fields come a `Card:` line with the card in a fenced block, then a `Design:` line with the design in its own fenced block when the story had one.

A held story whose doing-nothing outcome is a missed improvement differs in three fields. Its title names what the developer would gain, **Modes:** states the improvement that stays undone, and **Resume when:** names the event that makes it worth doing, such as a named story landing or the developer asking for it.

A held finding becomes a story after a real run exhibits it or a `skill-testing` baseline reproduces it. A held story for a missed improvement becomes one when its **Resume when:** event happens.

### Walkthrough checklist

A plan's `## Walkthrough Checklist` holds two lists, in this order, and no item outside them:

- `### Confirmed by test runs`: behavior a slice's `skill-testing` verification run, or its verifier review of a committed file, shows. Each item is shaped `- <behavior> (Slice N: <test run>)`, or `- <behavior> (Slice N: <test run>; Slice M: <test run>)` when more than one slice confirms it.
- `### Worth watching in next real use`: behavior that shows only after sync, in a real session. Each item is shaped `- <behavior>`, with no test run named.

A `<test run>` is free text naming a run or review the named slice's criteria list, such as `verification run, override fixture` or `verifier review`.

This rule replaces the planner's hands-on walkthrough checklist in this repo.

At final sign-off, the developer sees two lists built from the plan's `## Walkthrough Checklist`, whatever shape the plan wrote it in:

- Confirmed by test runs: each item that names a slice and test run, where every slice it names has `**Status:** ✅ done` in `plan.md`. The item shows each named slice with its test run and that slice's `**Commit:**` value from `plan.md`, shaped `- <behavior> (Slice N: <test run>, <commit>)`, or `(Slice N: <test run>, <commit>; Slice M: <test run>, <commit>)`.
- Worth watching in next real use: the items under the plan's `### Worth watching in next real use` heading, then each item that can't be confirmed, shaped `- <behavior> <marker>`, with no slice, test run, or commit shown. An item naming a slice that lacks `**Status:** ✅ done` is marked `(not confirmed: Slice N not done)`, one marker per such slice. An item naming no test run is marked `(not confirmed: names no test run)`.

When the story directory is gone at sign-off, this rule reads `plan.md` as last committed, and the plan's last slice counts as `**Status:** ✅ done`. When the last slice's `**Commit:**` value is not a commit hash, the sign-off shows the short hash of the commit that deleted the story directory, as `git log -1 --format=%h -- docs/stories/<slug>/` prints it.

Each list keeps the plan's item order. A list with no items shows `(none)`. When a slice in `plan.md` lacks `**Status:** ✅ done`, the sign-off names that slice above the two lists, shaped `Slice N: <name> (**Status:** <value>)`, and the developer's sign-off decides whether release goes ahead with it unfinished. The developer signs off on both lists as they stand. This sign-off replaces the hands-on walkthrough confirmation in this repo.
