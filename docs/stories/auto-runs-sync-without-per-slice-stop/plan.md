# Autonomous runs sync without a stop per slice
Tier: core

## Slice Plan

### Slice 1: Autonomous runs sync the slice's own changes without asking
**Scope:** Under `/auto-slice` and `/auto-story`, the sync a dev-toolkit slice ends with copies that slice's own committed changes to `~/.claude/` without an approval stop, and any other drift stops the run and is shown to the developer before anything is copied. `/slice` and a human-invoked `/sync-global` keep their approval gate unchanged. The story directory lands with this slice.
**Status:** ✅ done
**Commit:** 1afb4c2
**Acceptance Criteria:**
- [x] Baseline run (pre-edit files): an orchestrator running `/auto-story` over a two-slice fixture plan whose slices each carry a sync criterion stops for sync approval after a slice commit, reproducing the incident.
- [x] Verification run, clean case: the same fixture with the edited files syncs each slice's own committed changes to the fixture's global location without asking, and continues to the next slice.
- [x] Verification run, global-ahead case: when the fixture's global location holds a change to a file the repo copy lacks, the run stops before any copy, and the stop shows that file and its diff.
- [x] Verification run, unrelated-drift case: when the fixture repo holds a repo-ahead change from a commit outside the current slice, the run stops before any copy and names that file.
- [x] Verification run, resumed case: when an earlier slice's commit is recorded in `plan.md` but its changes never synced, the resumed run syncs them as the run's own without stopping.
- [x] A slice's own change rated Blocked for secret safety is still never copied automatically (existing: .claude/commands/sync-global.md, Step 6 item 5).
- [x] The run's end report lists each file the run synced without asking, with its workloop-impact and genericity ratings, and marks each Negative rating with ⚠️.
- [x] `auto-story.md` states that each slice syncs when it finishes, so later slices in the run use the earlier slices' synced files.
- [x] A human-invoked `/sync-global`, and `/slice`, still stop at the Step 5 approval gate.
- [x] Every baseline and verification run uses scratch directories for both the repo and the global location, and the real `~/.claude/` is unchanged by the test runs.
- [x] The edit is committed and synced to `~/.claude/` via `/sync-global`.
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

## ADR: Where an autonomous run's sync rule lives and what it may copy

Added: slice 1 of auto-runs-sync-without-per-slice-stop, 2026-11-29

### Context
Dev-toolkit slices end with "committed and synced to `~/.claude/` via `/sync-global`", and `/sync-global` Step 5 always waits for approval, so `/auto-slice` and `/auto-story` pause once per slice. The run needs a rule saying which files it may copy unasked, plus an owner for that rule, while the human-invoked and `/slice` paths keep the gate.

### Decision: Owner of the rule

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Pre-approval in `/auto-slice` Boundaries | auto-slice runs sync-global Steps 1–4, applies the eligibility rule itself, then runs Step 6 | Generic, synced auto-slice restates a repo-local command's steps; drifts when sync-global changes |
| B — Fast path wholly inside `/sync-global` | sync-global detects it was called from an autonomy run and skips Step 5 | auto-slice has no named stop or end-report slot for it; the stop and summary are unowned |
| C — Split | sync-global owns an "Autonomous run path" section (predicate, stop shape, summary); auto-slice gets a generic post-commit-command hook, named stop, and end-report item | Two files change, coupled by one pointer |
| D — Greenfield: no sync | `~/.claude/` agent/command/skill dirs are links to `coding-agent/`; nothing to sync | Breaks the reactive workflow (edit `~/.claude/` in another project, fold back later); Windows links need developer mode |

**Option A.** Keeps `sync-global.md` unchanged, so the human path cannot regress. auto-slice is a synced, repo-agnostic command, and this would put dev-toolkit-specific classification logic and step numbers into it. That is the "describing another file's steps" coupling sync-global Step 3a Test 4 flags.

**Option B.** The predicate sits next to the classification it depends on. auto-slice still needs a stop and a report slot, and without one the run has no rule for what to do with the result.

**Option C.** sync-global owns everything dev-toolkit-specific: the eligibility predicate, what the stop shows, and the summary format. auto-slice owns only run mechanics, worded generically: when an AC names a command to run after the commit and that command defines an autonomous-run path, run that path, treat its stop as a named stop, and put its summary in the end report.

**Option D.** This is the ideal contract: global equals repo by construction, and there is no drift to police. It is ruled out by the reactive workflow (global-ahead edits are expected per sync-global Step 3a) and by `skill-testing` needing the repo copy as an untested-edit baseline.

### ✅ Recommendation: Option C — Split
Each file keeps the knowledge it owns, and auto-slice stays generic. D is the ideal, and it is constrained away by the reactive edit-global-first workflow, not by oversight. This would be wrong if the autonomous path in sync-global could be reached from a human invocation. The section keys it to one observable predicate: invoked by `/auto-slice` Step 4 (directly or under `/auto-story`) with the run's own-commit list.

### Decision: What the run may copy unasked

**Own commits:** every hash in `plan.md`'s `**Commit:**` fields (a field may hold several), plus the commit Step 4 just made. This is the planner's preferred definition with one addition, so the resumed-run mode stays in this slice. A slice with several commits needs no start commit, because the predicate below is evaluated per file.

**Eligible file:** every file the Step 6 repo → global copy would write (for a skill, every differing file in its directory) is eligible when all of these hold:
1. It is Claude config (CLAUDE.md, agents, commands, skills). Dotfiles and `statusline.sh` are never eligible (Step 3b files, with platform, `.gitconfig.local`, and settings.json checks that need the human).
2. The global copy equals the repo's version of that file at the parent of some own commit C that touched it. "Absent" counts as a version, so a file the run created is eligible.
3. Every commit touching that file from C through HEAD is an own commit.
4. Its Step 4 Recommendation is "Copy repo → global". A Negative rating alone never makes a file ineligible. A recommendation other than copy (a dangling reference, "extract config before syncing", a Blocked secret) does.

**Revision (fix round 1):** a condition that the repo's working-tree file equals HEAD is inserted as condition 2, so conditions 2–4 above are 3–5 in `sync-global.md`. On this path every file in a skill directory is diffed on both sides. Condition numbers in this ADR are pre-revision.

Conditions 2 and 3 are the overwrite-safety check. A global copy matching no own commit's parent is global-ahead or diverged. A file whose history includes a non-own commit is unrelated drift. A file no own commit touched fails 3 by definition.

**Deletions** (an own commit removed a file the global copy still has) are ineligible. sync-global Step 6 defines no delete action, and adding one is a separate decision.

**All or nothing:** when every non-identical file is eligible, run Step 6 for all of them and skip Step 5. Otherwise copy nothing (Settled).

**Blocked secret:** it stops the run. Skipping with a note would copy the rest while drift remains, which the all-or-nothing rule forbids. Under condition 1 a Blocked rating cannot arise on an eligible file, and condition 4 covers it regardless.

### Decision: Recognition, ordering, stop, and resume

- **Recognition:** an AC that names `/sync-global` (the generic hook: an AC naming a command to run after the commit).
- **Order in `/auto-slice` Step 4:** commit, then the `/slice` Step 4 plan update (Status done, Commit hash, the sync AC left unticked), then the autonomous sync, then tick the sync AC. A stop mid-sync leaves a done slice with an unticked sync AC, so resume never reruns a committed slice.
- **Stop:** a new named stop in `/auto-slice` Boundaries: "A post-commit command's autonomous-run path reports a stop." sync-global's stop output lists each ineligible file with its classification, the failed condition, and its diff, plus the eligible files left uncopied.
- **`/auto-story` resume:** before continuing, any done slice with an unticked sync AC gets the autonomous sync rerun. This also covers a stop on the final slice, which the current "every slice done" rule would otherwise route straight to End of run. A human who ran the gated sync in between gets an identical result, and the AC ticks.
- **End report:** `/auto-slice` Step 5 gains an item for the command's autonomous-run summary. sync-global defines the summary: each file copied, with its workloop-impact and genericity ratings, and ⚠️ on each Negative rating. `/auto-story`'s run report carries the union.
- **`auto-story.md` Per slice** states that each slice syncs when it finishes, so later slices run against the earlier slices' synced files.

### Files and sections
- `.claude/commands/sync-global.md`: new section "Autonomous run path" between Step 4 and Step 5 (entry predicate, own commits, eligibility conditions 1–4, all-or-nothing, stop output, summary format). Step 5 opens with one line saying it applies on every path except the autonomous run path. Steps 5 and 6 keep their numbers and text. Step 6 item 5 is unchanged.
- `coding-agent/commands/auto-slice.md`: Boundaries, one new named stop. Step 4, the post-commit-command paragraph with the ordering above. Step 5, a new item after Deferred findings for the post-commit command's summary.
- `coding-agent/commands/auto-story.md`: Per slice, the sync-when-finished sentence. Resuming, the unticked-sync-AC rule. End of run step 1, the union of sync summaries.
- `coding-agent/commands/slice.md`, `planner.md`: unchanged.

### Consequences
- A machine with standing dotfile drift stops every autonomous dev-toolkit slice until that drift is reconciled. There is none on this machine today.
- A slice that deletes a command or skill stops at its sync.
- `/code-review` fix commits made at `/auto-story` End of run are never synced by the run. The human syncs them with the gated `/sync-global`.
- Enables unattended multi-slice runs with overwrite safety decided per file from git history.

### Required tests

| Requirement | Relied on by | Enforcing test |
|-------------|--------------|----------------|
| A stopped sync leaves the slice done with its sync AC unticked, and a resumed run syncs before continuing or ending | `auto-story.md` Resuming (done slices never rerun) | Resumed-stop run: fixture whose final slice stopped at sync, then drift cleared; the resumed `/auto-story` syncs and ticks the AC before End of run |

Planned runs (from the slice ACs), each on a fresh subagent with scratch repo and global directories:
- Baseline (pre-edit files): two-slice fixture stops for sync approval after a slice commit.
- Clean: both slices sync their own commits unasked and continue; the end report lists the files with ratings.
- Global-ahead: a fixture global file differs from every own commit's parent; the run stops before any copy and shows that file and its diff.
- Unrelated drift: a repo-ahead file from a non-own commit; the run stops before any copy and names it with its diff.
- Resumed: slice 1 is done with a recorded commit, never synced; the resumed run syncs it as its own without stopping.
- Text read: Step 5 opens with its every-path-but-autonomous line and is otherwise unchanged; Step 6 item 5 is unchanged; `slice.md` is unchanged.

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

## Rulings

> Ruling (Slice 1): the verifier's two medium findings (uncommitted working-tree edits pass as own changes, `sync-global.md` eligibility; skill supporting files never diffed on the autonomous path) enter the fix loop. Why: each lets an unseen change reach `~/.claude/`, which Review Focus marks covered by Slice 1. Cost if wrong: one extra fix round on wording that was already sound.

> Ruling (Slice 1): the low wording findings on the same lines enter the same fix round: "is eligible" reworded to "meets this condition", the entry predicate names `/auto-story` Resuming as a caller, own commits defined once (drop "plus the commit `/auto-slice` Step 4 just made"), the `auto-slice.md` "in place of" contrast reworded. Comment-audit Removes applied. Why: each is a few words on lines the fix round already edits. Cost if wrong: none beyond the edit.

## Deferred findings

- `.claude/commands/sync-global.md` Autonomous run path: the ⚠️ Negative marker, dotfile and `statusline.sh` drift, a non-copy recommendation, and a deletion by an own commit are correct by text review and unexercised by any run. Ruling: waits for a real run that reaches one of them; each fails toward a stop or an extra report line.
- Resumed verification run predates the final "every hash in the plan's `**Commit:**` fields, all slices included" wording. Ruling: waits; `auto-story.md` Resuming passes hashes as `/auto-slice` Step 4 does, and the text reads correctly.
- `docs/stories/auto-runs-sync-without-per-slice-stop/plan.md` ADR: a contrast construction and em-dash table labels. Ruling: waits; the plan is deleted at landing.
