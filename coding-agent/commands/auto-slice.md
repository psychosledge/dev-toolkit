---
name: auto-slice
description: Execute one planned slice autonomously through architect → coder → verifier with a capped fix loop and an automatic commit. Mid-slice human gates are replaced by a rulings ledger, named stops, and an end report. Opt-in alternative to /slice; use after /plan has produced an approved plan.
argument-hint: "[slice name or number]"
---

Execute the following slice through the same design → code → verify loop as `/slice`, with the mid-slice human gates replaced by rulings, named stops, and an end report. Invoking this command is the session's opt-in to autonomy. A `workloop-config` project memory with an `Autonomy` field records a project's default mode (see Project Config Memory in the global CLAUDE.md); this command never requires one.

Slice to implement:
$ARGUMENTS

---

## Boundaries

**Named stops.** These end the autonomous run immediately. Present the current state, including any deletion Step 3 held, and every ruling so far, then wait for the human:

- Any destructive or irreversible operation (deleting user data, rewriting git history, dropping a table)
- Any effect that leaves the repo: `git push` (forbidden in every mode, per the global CLAUDE.md), publishing a package, creating tickets, posting comments, calling an external service with side effects
- A schema or data migration
- A new external dependency or integration
- A plan defect where every path forward is a guess
- The fix-loop cap reached with blockers still open
- A post-commit command's autonomous-run path reports a stop. Present its stop output as written.
- A stop in `/slice` Step 4's worktree return. Present what that step tells the developer.

**Rulings.** Every decision that `/slice` would have asked the human gets recorded, at the moment it's made, under a `## Rulings` heading in `docs/stories/<slug>/plan.md` (create the heading on first use):

> Ruling (Slice N): [decision]. Why: [reason]. Cost if wrong: [impact].

This covers interpreted ambiguities in AC or scope, workarounds for plan defects, parked findings, and judgment calls between reasonable implementations. A deviation with no ruling is a decision made in secret. The end report lists every ruling; none may appear only in the file.

## Steps

**Step 0 — Recap and the one approval**

Run `/slice` Step 0 exactly: locate the plan, present the slice recap, and wait for explicit approval. Add two things:

1. State plainly: "This slice runs autonomously after your approval. The next thing you see is the end report, a design approval request if the architect is needed, or a stop."
2. Confirm the working branch, resolved with the `branching-model` skill. When the repo declares `Feature branches: no`, the working branch is the trunk, and the recap states that the commit lands locally on the trunk. Otherwise it is the plan's feature branch, and the run never starts on the repo's base branch. Resolve the checkout the way `/slice` Step 0 does.

**Step 1 — Architect check**

Apply `/slice` Step 1's two tests (pattern, ownership). If either says yes, invoke the **architect**, present the design, and wait for explicit human approval. Design approval is a human gate in every mode. The architect's unwritten-requirements question is part of the design: only the human answers it, at this gate, and no ruling stands in for that answer. An approval that says nothing about the requirements still passes the gate. Send the reply to the architect, which revises the ADR's Required tests section per its Unwritten Requirements section. When the architect comes back with a clarifying question, only the human answers it too: relay it and wait, with no ruling and no named stop, then send the answer to the architect per its Unwritten Requirements section.

**Step 2 — Implementation**

Same as `/slice` Step 2: invoke the **coder** (or a **general-purpose** subagent for verification-only slices), scoped to this slice, with the worktree bootstrap note when applicable.

**Step 3 — Verify with a capped fix loop**

When this slice's AC or the repo's `CLAUDE.md` deletes the story directory in the slice's landing commit, hold the deletion. Leave the directory in that commit, leave that AC unticked, and tell the verifier that the AC is held, so it counts as pending and raises no blocker. Step 5 says where the deletion lands, or End of run step 4 under `/auto-story`.

Invoke the **verifier** (Owner Mode). Act on its report without pausing. Its `## Potholes` lines take the Potholes bullet at every priority.

- **Blockers** (unmet AC, failing suite): send each back through the coder with scoped instructions, then re-invoke the verifier focused on the changed files. This loop runs at most 3 rounds. Blockers still open at the cap are a named stop.
- **High-priority Issues** on files this slice's diff touches: fix in the same loop, within the same cap.
- **Medium and low Issues, and refactoring suggestions**: record each under `## Deferred findings` in `plan.md` (the section `/code-review` Step 3b uses), with file, one-line issue, and a ruling for why it waits.
- **Potholes**: append each of the verifier's `## Potholes` lines under a `## Potholes` heading in `plan.md`, placed after `## Review Focus` (create the heading on first use). Each line is `- `, then the verifier line's text before its `(priority: ...)` copied verbatim with any trailing period and whitespace removed, then `: pothole (<priority>)` with the verifier's priority. A line describing the same failure a user would see as a line already under that heading is not added again. Potholes never enter the fix loop, get no ruling, and go nowhere else in `plan.md`. The run sends none of them and writes nothing to the `workloop-config` `Potholes:` destination. The whole-branch `/code-review` sends them.
- **Redundant tests**: the verifier's count goes in the end report. The tests stay in the code, and nothing is recorded in `plan.md`.
- **Design violations**: merge the verifier's `## Design Violations` with the coder's `### Design Violations`, one entry per problem, and record each under `## Deferred findings` as `- Design violation: <the line as reported>`, with no ruling. Fix none of them, whatever their size. The human decides on each one.
- **Uncaught mutants**: record each `uncaught:` line from the verifier's `## Kill-Matrix` under `## Deferred findings` with the mutation it names. They never enter the fix loop.
- **Wrong comments**: correct or remove each comment an Issue calls wrong, whatever its priority. Weak comments wait for the Comment Pass in `/code-review`.

**Step 4 — Commit and plan update**

When the verifier reports no blockers, commit with a clear message. A commit is local and reversible; it needs no mid-run approval. Then run `/slice` Step 4: update the slice's Status, Commit, and AC checkboxes in `plan.md`, plus the tracker row when a `tracking-config` memory exists.

**Post-commit command.** When an AC names a command to run after the commit, such as a sync, and that command defines an autonomous-run path, run that path. Pass it every hash in the plan's `**Commit:**` fields, all slices included. The order is: commit, then the `/slice` Step 4 plan update with that AC left unticked, then the command's autonomous-run path, then tick that AC. A stop leaves that AC unticked.

**Worktree run on a tracked story.** When the checkout is a worktree and the story is tracked (`/slice` Step 0 item 4), make every commit of this slice in the worktree on the temp branch, in this order, then run `/slice` Step 4's worktree return once:

1. The slice commit.
2. The `/slice` Step 4 plan-update commit, `Mark Slice N done in the <slug> plan`, with any post-commit command AC left unticked.
3. Each post-commit command's autonomous-run path, run in the worktree, then a commit on the temp branch that ticks its AC in `plan.md`. A stop here ends the run before the worktree return, and the worktree and temp branch stay with every commit made on them.
4. When Step 3 held the story directory's deletion and the run is a standalone `/auto-slice`, the close commit `/slice` Step 4 describes: `Land <slug>`, which deletes the story directory and makes the index change the AC or the repo's `CLAUDE.md` names. Under `/auto-story`, the deletion stays held for End of run step 4.

No step after the worktree return edits a file in the main checkout for this story.

**Step 5 — End report**

When Step 3 held the story directory's deletion, the story is closed by the time the report is presented. Where the close is made follows the checkout and the story's location from `/slice` Step 0 item 4:

- **Worktree, tracked story:** the close is Step 4's `Land <slug>` commit, made in the worktree before `/slice` Step 4's worktree return. This step makes no commit.
- **Worktree, story outside the repo:** no close is made. Step 4 updated `plan.md` where the story lives.
- **This checkout:** close the story first: commit `plan.md` if it has uncommitted changes, then make a separate commit that deletes the directory and makes any index change the AC or the repo's `CLAUDE.md` names.

When a close commit is made, item 1 adds its hash. Item 9 reads the walkthrough checklist from `plan.md` as last committed, with `git show` when the story directory is gone.

Present, in order:

1. Slice name, commit hash, branch.
2. Verification evidence: verifier quality score, AC met N/M, the test command with its final output line, and the verifier's redundant-test count when it gave one.
3. **Rulings**, exhaustive, in the order made.
4. **Deferred findings** recorded this run, design violations left out.
5. **Cleanup** the coder made, from its report's `### Cleanup`, one line each.
6. **Design violations for you to decide**, numbered, each with the problem, the files a fix touches, its size, and a recommendation: fix now, its own slice, or leave it. `/code-review` lists them again and carries out your choice.
7. **Potholes** recorded this run, under their own heading, as written to `plan.md`.
8. The post-commit command's autonomous-run summary, when Step 4 ran one.
9. What's next: the next slice by name, or, when this was the plan's final slice, the walkthrough checklist. Walkthrough confirmation and release/PR prep stay with the human, following `/slice` Step 5.

The per-group walk-through `/code-review` provides in gated mode is deferred here. Offer it: "Want the full walk-through? Run `/code-review` against this branch."
