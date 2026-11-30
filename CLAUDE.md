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

## Light lane

Every story in this repo takes the light lane unless one of these holds. When work starts on an approved story with no `## Slice Plan` in a `plan.md`, check them against its `story.md` before any other step:

1. Its `Tier:` line is `hardened`.
2. Its Notes say the change creates or deletes a file.
3. The developer invoked `/plan` for it.

When none holds, state `Path: light lane` and follow the steps below. When any holds, state `Path: full workloop, condition <numbers>` and continue with `/plan`. `/story`'s closing offer names the stated path.

Light lane steps:

1. **Story:** the approved `story.md`.
2. **Baseline test run** (test slot).
3. **Design**, when `story.md` names two or more ways to make the change or an open question about it, or the session finds two ways to write the edit that make agents behave differently: the session presents the design itself. For each choice, it names the ways, recommends one, and gives a one-sentence reason. It waits for the human's approval before step 4. The approved design lives in the conversation and is written to no file.
4. **Edit.**
5. **Verification test run** (test slot).
6. **Review:** run `/code-review` with the story's directory and the `Acceptance criteria` bullets from `story.md` as its argument.
7. **Commit:** `/code-review` commits on approval. That commit also deletes `docs/stories/<slug>/` and removes the story's line from `docs/stories/README.md`.
8. **Sync:** run `/sync-global` when the commit changed a file under `coding-agent/`.

The test slot is filled in this repo by the `skill-testing` skill. Steps 2 and 5 run as its Cycle describes when its "Does This Edit Need a Test?" section says the edit needs a test, and are skipped when it ships the edit untested.

The lane has no `/plan`, builder check, or walkthrough step, and writes no walkthrough checklist.

## Failure-mode sweep findings

The planner's failure-mode sweep routes each `deferred: hardening story` mode by one question: does the guidance, as this plan leaves it, state a step that produces the failure when an agent follows it literally?

- **Yes:** the mode goes to the hardening story as `planner.md` describes.
- **No, the guidance is silent on it:** the mode is held. Append `(held: docs/held-findings.md)` to its Review Focus line and add it to `docs/held-findings.md`. An entry there is a `##` title, then **File:** (file and section), **Modes:**, **Resume when:** (the run behavior that would show the mode), and **From:** (the story slug). A held mode goes in no hardening story.

When every deferred mode is held, write no `hardening-story.md`. A held finding becomes a story after a real run exhibits it or a `skill-testing` baseline reproduces it.
