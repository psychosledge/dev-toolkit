# Autonomous runs sync without a stop per slice
Tier: core

## Slice Plan

### Slice 1: Autonomous runs sync the slice's own changes without asking
**Scope:** Under `/auto-slice` and `/auto-story`, the sync a dev-toolkit slice ends with copies that slice's own committed changes to `~/.claude/` without an approval stop, and any other drift stops the run and is shown to the developer before anything is copied. `/slice` and a human-invoked `/sync-global` keep their approval gate unchanged. The story directory lands with this slice.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] Baseline run (pre-edit files): an orchestrator running `/auto-story` over a two-slice fixture plan whose slices each carry a sync criterion stops for sync approval after a slice commit, reproducing the incident.
- [ ] Verification run, clean case: the same fixture with the edited files syncs each slice's own committed changes to the fixture's global location without asking, and continues to the next slice.
- [ ] Verification run, global-ahead case: when the fixture's global location holds a change to a file the repo copy lacks, the run stops before any copy, and the stop shows that file and its diff.
- [ ] Verification run, unrelated-drift case: when the fixture repo holds a repo-ahead change from a commit outside the current slice, the run stops before any copy and names that file.
- [ ] Verification run, resumed case: when an earlier slice's commit is recorded in `plan.md` but its changes never synced, the resumed run syncs them as the run's own without stopping.
- [ ] A slice's own change rated Blocked for secret safety is still never copied automatically (existing: .claude/commands/sync-global.md, Step 6 item 5).
- [ ] The run's end report lists each file the run synced without asking, with its workloop-impact and genericity ratings, and marks each Negative rating with ⚠️.
- [ ] `auto-story.md` states that each slice syncs when it finishes, so later slices in the run use the earlier slices' synced files.
- [ ] A human-invoked `/sync-global`, and `/slice`, still stop at the Step 5 approval gate.
- [ ] Every baseline and verification run uses scratch directories for both the repo and the global location, and the real `~/.claude/` is unchanged by the test runs.
- [ ] The edit is committed and synced to `~/.claude/` via `/sync-global`.
- [ ] The landing commit deletes `docs/stories/auto-runs-sync-without-per-slice-stop/` and removes its entry from `docs/stories/README.md`, leaving every other entry unchanged.
**Files:** coding-agent/commands/auto-slice.md, coding-agent/commands/auto-story.md, .claude/commands/sync-global.md, docs/stories/README.md, docs/stories/auto-runs-sync-without-per-slice-stop/
**Needs Architect:** yes. Where the "only this slice's own changes" rule lives has two owners with different blast radius: `/auto-slice` Boundaries (an autonomy pre-approval) or `/sync-global` (a scoped fast path the command itself checks). The planner alternative (one sync criterion on the final slice) is ruled out at the approval gate. The architect also defines what counts as the slice's own change (global copy equal to the slice's start commit, files outside the slice's diff, new and deleted files, dotfiles).
**Settled:**
- Only `coding-agent/` and `dotfiles/` pairs are sync discovery targets (`.claude/commands/sync-global.md` Locations). Repo changes under `docs/`, `.claude/`, and `reference/` are never drift.
- When the slice's own changes and other drift both exist, nothing is copied, the slice's own files included.
- A slice's own change rated Negative for workloop impact or genericity is copied, and the end report shows its rating.
- The edit and the story directory deletion land in one commit, followed by the sync (repo `CLAUDE.md`: commit, then sync).
- This slice's own landing sync uses the existing gated `/sync-global`, because the new path isn't live until it syncs.
- Test runs keep the command's paths unchanged. Each scenario prompt maps the repo and `~/.claude/` to scratch directories under the session's scratch directory. (planner's call)
- The fixture is a scratch repo and global directory built by the coder. Each fixture slice carries the incident's criterion verbatim: "The edit is committed and synced to `~/.claude/` via `/sync-global`." (planner's call)
- Runs: one baseline, then one verification run per case (clean, global-ahead, unrelated drift, resumed), each on a fresh subagent. (planner's call)
- The Blocked-secret and `/slice`/manual-`/sync-global` criteria are verified by reading the edited text: the Step 5 gate and Step 6 item 5 still apply on every path they applied to before. (planner's call)
- The unrelated-drift stop shows each file and its diff, matching the global-ahead stop. (planner's call)
- `/auto-slice` Step 5 end report gains an item listing the files synced without asking. `/auto-story`'s whole-run report carries the union. (planner's call)
- The step numbers the criteria cite follow the edited `sync-global.md`. Update the citations if the steps renumber. (planner's call)
**For the architect's design gate:** preferred starting definition of the slice's own change: repo-ahead files touched by any commit recorded in this plan's `**Commit:**` fields. If it doesn't hold, the resumed-run mode moves to `docs/held-findings.md`. Also: which file owns the rule; how the slice's start commit is fixed when a slice has several commits; whether a global copy that differs from the repo at the start commit counts as global-ahead; whether new files and deletions sync automatically; whether dotfiles are ever eligible; how a run recognizes a slice that ends with a sync; whether the stop is a new named stop and what state `/auto-story` resume then sees; whether a Blocked secret stops the run or is skipped with a note in the end report.

## Review Focus

- Global-ahead, diverged, or global-only drift overwritten by an unapproved copy: covered: Slice 1
- Repo-ahead drift from a commit outside the current slice, or dotfile drift, synced as if it were the slice's own: covered: Slice 1
- A resumed `/auto-story` run whose last done slice committed but never synced: the resume rule skips that slice, so the next slice's sync meets the earlier commit's changes as unrelated drift and stops: covered: Slice 1
- A slice's own change rated Negative for workloop impact or genericity copied without the human seeing the rating: covered: Slice 1
- A copy fails, or the post-copy diff still shows drift, and the run continues as if synced: deferred: hardening story (held: docs/held-findings.md)

## Walkthrough Checklist
(Complete after all slices are implemented and committed)

- [ ] Run `/auto-story` on the next multi-slice dev-toolkit plan. Confirm no slice pauses for a sync approval and each slice's changes appear in `~/.claude/` after its commit.
- [ ] Confirm that run's end report lists the files synced without asking.
- [ ] Edit a file directly under `~/.claude/` so it differs from the repo, then run `/auto-slice` on a slice that ends with a sync. Confirm the run stops before copying and shows the edited file and its diff. Revert the edit afterwards.
- [ ] Run `/sync-global` directly with a pending change. Confirm it still presents the reconciliation report and waits for approval.
- [ ] Confirm `docs/stories/auto-runs-sync-without-per-slice-stop/` is deleted and `docs/stories/README.md` no longer lists it.
