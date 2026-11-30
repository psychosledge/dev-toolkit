---
name: plan
description: Decompose an approved story into sequenced implementation increments with acceptance criteria and a walkthrough checklist. Human approval gate before any work begins. Requires the story.md that /story writes.
argument-hint: "[story slug, title, or ticket ID]"
---

**Story gate.** Before anything else, find the story's `docs/stories/<slug>/story.md` (a different docs location named in the repo's `CLAUDE.md` wins), matching `$ARGUMENTS` against each story directory's slug, its `story.md` title, and the ticket key in a pointer file.

- **Found:** invoke the planner with that `story.md` path as the story.
- **Not found:** stop. Tell the human this input has no approved story yet, and offer to run `/story` with it. Do not invoke the planner. This holds for every input without a `story.md`: a backlog entry, a ticket, or a request that already spells out its criteria, however urgent.

**Background worktree.** This step applies when this session is a background job whose session instructions require edits in a worktree, and it hasn't entered one yet. Check whether the story's directory is tracked: `git ls-files <story directory>` prints at least one file.

- **Tracked:** resolve the diff base now (branch step 1 below) and run `git fetch origin <diff-base>`. Create a worktree from it with `git worktree add -b plan-<slug> .claude/worktrees/plan-<slug> origin/<diff-base>` and call `EnterWorktree` with that path. If `story.md` isn't committed on `origin/<diff-base>`, copy the story directory from the main checkout into the worktree. Hand the planner the worktree's `story.md`. Every later step runs in the worktree.
- **Untracked:** stay in the main checkout. A worktree's copy of an untracked file is deleted with the worktree. When the session instructions block writes to the main checkout, stop before invoking the planner and tell the human this story needs `/plan` from a foreground session.

Invoke the **planner** subagent to decompose the story into sequenced implementation increments.

**Builder check.** After the planner persists `docs/stories/<slug>/plan.md` and before anything is presented, dispatch one **general-purpose** subagent with this charge: "You are the engineer who will implement this plan. Read only `docs/stories/<slug>/plan.md`, with no other context. List every question you would need answered before starting: values or names the plan uses but never defines, interfaces a slice consumes that no earlier slice produces, criteria you couldn't verify from the slice's own scope, and ambiguities where two reasonable implementations differ." Sort its questions into three piles:

- **Answered already** by the plan, the story, or the repo: fold the answer into `plan.md`.
- **Minor**: a reasonable implementer could settle it without changing what gets built. Settle it, write the answer into `plan.md`, and mark it as the planner's call.
- **Theirs**: only the human can answer it, and the answer changes the plan. Write your recommended answer into `plan.md` where the answer belongs, end each line it touches with `(awaiting the developer's answer)`, and hold the question for the presentation below. A question about a line the planner already marked is that line's question: list it once.

Then determine the proposed feature branch before presenting anything to the human:

1. Invoke the `branching-model` skill and resolve this repo's branching model by its rules (the repo's own `CLAUDE.md` `## Branching` section, with the usual fallbacks). Note the diff base, whether feature branches are used, and the naming convention if declared. State the diff base on one line in the plan presentation: `Diff base: <branch> (<source>)`, where the source is the repo's `CLAUDE.md`, the `workloop.integrationBranch` override, or the remote default.
2. If `Feature branches: no`, skip branch setup entirely and note it in the presentation.
3. Otherwise, construct the branch name:
   - Scan `$ARGUMENTS` for a ticket ID (pattern: `[A-Z]+-[0-9]+`, common to Jira, Azure Boards, and Linear) or a URL containing a ticket path segment (e.g. `/browse/` for Jira). If found, extract the ticket ID and derive a short human-readable slug from the story title (lowercase, hyphen-separated, ≤ 30 chars).
   - If no ticket is found, derive a short slug from the story title (lowercase, hyphen-separated, ≤ 40 chars).
   - If `Feature branch naming` is declared, substitute the ticket/slug into that pattern (e.g. `<TICKET>/<slug>` → `ABC-123/short-description`).
   - If nothing is declared, propose a bare `<slug>` — no `feature/` prefix, no ticket embedded, even when a ticket ID is on hand. Only add structure once it's actually known to be this repo's convention (`/catchup` is what detects and records it — this command only consumes the declaration).
4. Note whether the proposed branch already exists locally (`git branch --list <branch-name>`).

**Scan for relevant tech debt.** Check the places this project records known issues, resolved per the `tracking` skill's `## Deferred-finding dispositions` Sources paragraph: the `Backlog` from `tracking-config` when set (a local file or directory, read whole), and the board named by a `debt-tracking-config` memory (a scoped search built from each slice's `Files` paths, the story's keywords, and the `Query hint` when set). A configured source that can't be read or queried (no connector for the board, a missing file) is reported to the human in one line as an incomplete scan; silence is reserved for sources that were checked and matched nothing. Cross-reference what comes back against each slice's `Files` field. For any overlap, present the matching entries to the human as an explicit, optional addition — do not fold them into the plan automatically:

> **Related tech debt found:**
> - `<file>` — <one-line issue description> (from `<source>`)
>
> Fold any of these into this plan's scope, or leave them deferred?

For anything the human chooses to include, add it as its own slice (or fold into an existing slice touching the same file, human's call) before presenting the final package. If neither source exists, or every checked source matched nothing, skip this silently — don't mention it.

Present the Slice Plan, Review Focus, Walkthrough Checklist, and proposed branch as a single package:

> **Proposed branch:** `<branch-name>` _(will be created / already exists)_

Then list the questions only the human can answer, most important first: each call the planner marked `(awaiting the developer's answer)`, and each Theirs question. Every question takes this shape:

> 1. **<question>** <the context the human needs to answer it>
>    **Recommended:** <answer>
>    **Why:** <one sentence>

With at least one question, ask: "Does this plan and branch look right? Approving accepts every recommendation you don't override. Approve to begin." With none, ask: "Does this plan and branch look right? Approve to begin."

Fold the human's answers into `plan.md`. For each answered question, rewrite the plan to follow the answer when it overrides the recommendation, and remove the marker from that question's lines. On approval, remove every marker still in `plan.md`: approval accepts each recommendation the human didn't override.

**Do not proceed until the human explicitly approves.** If they request changes to the plan or branch name, revise and re-present before asking again, listing only the questions still open.

After approval:
- If the branch doesn't exist: switch to the resolved diff base first (`git switch <diff-base>`, pulling latest if behind), then create the new branch from there with `git switch -c <branch-name>`.
- If it already exists: `git switch <branch-name>`.
- In a worktree from the Background worktree step, skip the switch to the diff base, since the worktree already starts from it. A new branch is a rename: `git branch -m plan-<slug> <branch-name>`. For an existing branch, `git switch <branch-name>` in the worktree, carrying the uncommitted plan files, then delete `plan-<slug>`.
- Confirm the active branch, then proceed with slice work.

**Update the tracker README, if this project is tracked.** If a `tracking-config` project memory exists, update this story's row in the live tracker README per the `tracking` skill's workloop checkpoints.

**Log the plan, if this project keeps an activity log.** If a `tracking-config` project memory exists with `Activity log: enabled`, append one activity-log entry (see the `activity-log` skill for format/location) per repo this story's slices touch (domain inferred from the repo/story content, asking only if genuinely ambiguous), describing the plan in one line, referencing the story's `plan.md`.

Input:
$ARGUMENTS
