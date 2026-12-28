---
name: plan
description: Decompose an approved story into sequenced implementation increments with acceptance criteria and a walkthrough checklist. Human approval gate before any work begins. Requires the story.md that /story writes.
argument-hint: "[story slug, title, or ticket ID]"
---

**Story gate.** Before anything else, find the story's `docs/stories/<slug>/story.md` (a different docs location named in the repo's `CLAUDE.md` wins), matching `$ARGUMENTS` against each story directory's slug, its `story.md` title, and the ticket key in a pointer file.

- **Found:** invoke the planner with that `story.md` path as the story.
- **Not found:** stop. Tell the human this input has no approved story yet, and offer to run `/story` with it. Do not invoke the planner. This holds for every input without a `story.md`: a backlog entry, a ticket, or a request that already spells out its criteria, however urgent.

**Background worktree.** This step applies when this session is a background job whose session instructions require edits in a worktree, and it hasn't entered one yet. Check whether the story's directory is tracked: `git ls-files <story directory>` prints at least one file.

- **Tracked:** resolve the diff base now (branch step 1 below) and run `git fetch origin <diff-base>`. When `git rev-parse --verify -q refs/heads/<diff-base>` exits 0, a local `<diff-base>` branch exists: run `git rev-list --left-right --count <diff-base>...origin/<diff-base>`. When both counts it prints are above zero, the trunk has diverged: stop here, before creating any worktree or branch and before invoking the planner. Tell the developer in one message that local `<diff-base>` and `origin/<diff-base>` have diverged, with the first count as the commits local `<diff-base>` is ahead and the second as the commits it is behind, that reconciling them is theirs, and that they rerun `/plan` after. Change no branch or commit. When the trunk has not diverged, choose the start point `<start>`. When `git merge-base --is-ancestor origin/<diff-base> <diff-base>` succeeds, `<start>` is the local `<diff-base>`. Otherwise, including when `git rev-parse --verify -q refs/heads/<diff-base>` exits nonzero, `<start>` is `origin/<diff-base>`. This holds under both `Feature branches:` settings. Create a worktree with `git worktree add -b plan-<slug> .claude/worktrees/plan-<slug> <start>` and call `EnterWorktree` with that path. If `git cat-file -e <start>:<story directory>/story.md` fails, copy the story directory from the main checkout into the worktree. Hand the planner the worktree's `story.md`. Every later step runs in the worktree.
- **Untracked:** stay in the main checkout. A worktree's copy of an untracked file is deleted with the worktree. When the session instructions block writes to the main checkout, stop before invoking the planner and tell the human this story needs `/plan` from a foreground session.

On a replan, read the `## Out of scope` section `plan.md` holds before invoking the planner.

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

**Risk lines.** Each related tech-debt entry, pothole, and known issue shows its risk line in the related-tech-debt question, the Potholes list, the Known issues list, and the disposition pass message. It is a nested bullet directly below the item's own line, which keeps its shape:

- The planner writes the risk line below each pothole and known-issue line in Review Focus. Show it as recorded there, in each list and in the presented Review Focus section alike. When such a line has none, write one and nest it below the line in `plan.md`, as `  - Risk: <High|Medium|Low>. <one sentence>`, before the first message that lists the item.
- You write a tech-debt entry's risk line, in chat only. An entry that already holds a `Risk:` line shows that line as recorded.
- Invoke the `risk-line` skill before writing the first one, and write each by its shape and anchors. Rate the product as it stands once the plan's slices land. Where the anchors ask what exists today, that product is what exists. For a pothole carried from an earlier plan for a feature the story no longer has, rate that feature as the earlier plan had it. When the facts at hand don't settle how likely the outcome is, the sentence says the likelihood is unknown. Don't investigate further for it.
- An annotation added to a Review Focus line leaves its risk line in place. When an answer moves a line to any disposition other than `pothole` or a known issue, remove its risk line. When an answer moves a line to `pothole`, write one only when the line has none.

**Scan for relevant tech debt.** Check the places this project records known issues, resolved per the `tracking` skill's `## Deferred-finding dispositions` Sources paragraph: the `Backlog` from `tracking-config` when set (a local file or directory, read whole), and the board named by a `debt-tracking-config` memory (a scoped search built from each slice's `Files` paths, the story's keywords, and the `Query hint` when set). A configured source that can't be read or queried (no connector for the board, a missing file) is reported to the human in one line as an incomplete scan; silence is reserved for sources that were checked and matched nothing. Cross-reference what comes back against each slice's `Files` field. An entry that a Review Focus line's `(sent: <reference>)` annotation names is that pothole's own entry and isn't listed as related tech debt. For any overlap, present the matching entries to the human as an explicit, optional addition. Do not fold them into the plan automatically:

> **Related tech debt found:**
> - `<file>` — <one-line issue description> (from `<source>`)
>   - Risk: <High|Medium|Low>. <one sentence>
>
> Fold any of these into this plan's scope, or leave them deferred?

For anything the human chooses to include, add it as its own slice (or fold into an existing slice touching the same file, human's call) before presenting the final package. If neither source exists, or every checked source matched nothing, skip this silently — don't mention it.

On a replan, when the planner drops the `## Out of scope` section because `story.md` now has its own, open the presentation with one line naming the change: the old and new `Everything else:` value, and each exclusion the old section had that the card lacks.

Present the Out of scope section when `plan.md` has one, the Slice Plan, Review Focus, Walkthrough Checklist, and proposed branch as a single package:

> **Proposed branch:** `<branch-name>` _(will be created / already exists)_

Under `Feature branches: yes`, when the Background worktree step started the worktree from a local `<diff-base>` ahead of `origin/<diff-base>`, add one line after the proposed branch: `Starts on <n> unpushed <diff-base> commits.`, where `<n>` is the output of `git rev-list --count origin/<diff-base>..HEAD`, run in the worktree.

Then list the questions only the human can answer, most important first: each call the planner marked `(awaiting the developer's answer)`, and each Theirs question. Every question takes this shape:

> 1. **<question>** <the context the human needs to answer it>
>    **Recommended:** <answer>
>    **Why:** <one sentence>

A drafted Out of scope section is one question, listed first. Its marked lines and the marked line 2 are that question's lines. Quote the section, recommend it as drafted, and give as the reason where its closing line and exclusions came from.

**Potholes.** When Review Focus has a pothole line, list every pothole after the questions, labeled `P1`, `P2`, and onward, high first, then medium, then low, in Review Focus order within a priority. Ask one pull-back question for the whole list and nothing about any single pothole:

> **Potholes.** <where they go>
> P1. (high) <what a user would see>
>   - Risk: <High|Medium|Low>. <one sentence>
>
> P2. (low) <what a user would see> (sent: <reference>)
>   - Risk: <High|Medium|Low>. <one sentence>
>
> Pull any back? Name each by label with `scope` to add it to this plan, or `backlog` to send it to the backlog. A label alone goes to scope.

Resolve the destination before presenting, per the `tracking` skill's Potholes paragraph. `<where they go>` reads "After approval, these go to `<destination>` unless you pull them back." for a path or `backlog`, with "with one go-ahead for the batch" added for a remote board. For `backlog`, `<destination>` names the file or board it resolves to, as "`backlog` (`docs/backlog.md`)", or `backlog` alone when none is configured. When the destination is a file that doesn't exist, add "`<path>` doesn't exist, so the send will fail unless you create it or name another destination." and ask nothing more about it. When it is `backlog` with no configured source, add "No backlog source is configured, so the send will fail unless you configure one or name another destination." and ask nothing more about it. For `plan only` and `drop` it reads "These stay in `plan.md` unless you pull them back." A pothole line that already carries an annotation is listed with it and isn't sent again. A sent pothole pulled to `backlog` gets one line saying it is already at its reference. On a replan, a covered line that kept a `(sent: <reference>)` annotation gets one line in the presentation naming the reference and saying its entry stays at the destination. With no `Potholes:` field, or an unrecognized one, add one numbered question after the drafted-section question when there is one: where potholes go, from a repo-relative path, `plan only`, or `drop`, plus `backlog` when a disposition source is configured. Recommend the file the repo's `CLAUDE.md` names for potholes when it names one, and `plan only` otherwise, saved as `Potholes:` in the `workloop-config` memory. A reply can keep the value for this run and decline the save. `<where they go>` then reads "After approval, these go where you answer below unless you pull them back." Ask nothing about the field when Review Focus has no pothole line.

Offer `backlog` only when a disposition source is configured, per the `tracking` skill's `## Deferred-finding dispositions` Sources paragraph. With no configured source, the question offers `scope` alone and leaves out "A label alone goes to scope." With no pothole line, show no list and ask no pull-back question. With no configured source and at least one `(known issue: <entry>)` Review Focus line, list each entry after the potholes under one heading. Ask one question for all of them, with no recommendation:

> **Known issues.**
> - <entry>
>   - Risk: <High|Medium|Low>. <one sentence>
>
> Where should each go? Name a file or a ticket, or leave it.

A place the developer names is appended to its line as `(new entry: <place>)`. `/plan` records the place on the line and writes nothing outside `plan.md`. Filing the entry in the named place is the developer's. A line the developer doesn't place stays unchanged through approval, and the message after approval says so in one line.

With at least one question, ask: "Does this plan and branch look right? Approving accepts every recommendation you don't override. Approve to begin." With none, ask: "Does this plan and branch look right? Approve to begin."

Fold the human's answers into `plan.md`. For each answered question, rewrite the plan to follow the answer when it overrides the recommendation, and remove the marker from that question's lines. On approval, remove every marker still in `plan.md`: approval accepts each recommendation the human didn't override.

An answer that changes a drafted Out of scope section changes the plan's scope. Write the revised section into `plan.md` without markers, and invoke the planner again with the reply's other answers and the lines the first builder check settled as the planner's call. Lines those answers settled stay unmarked, and the builder check's lines carry over unchanged. Continue from the builder check, which asks only about what the re-plan changed. When the same reply approved, the approval stands after the re-plan unless the re-plan marks a new call. When it marks new calls, re-present only those.

Fold pull-backs as answers. A pothole pulled to scope gets a criterion in the slice that owns its code path, or a new slice in the planner's Step 4 format when no slice touches that path. The criterion states the smallest behavior that removes what the user would see, marked as the planner's call, and the slice's Scope line is updated to match. Its Review Focus disposition becomes `covered: Slice N`, its risk line is removed, and an edge case or error state also gains a Walkthrough Checklist line. When the repo's `CLAUDE.md` states a walkthrough rule, that line takes the rule's shape, and a test run it names that the slice's criteria don't list joins them as a criterion, also marked as the planner's call. The rule is stated when the `CLAUDE.md` at the root of the repo the story lives in has a workloop overrides entry stating how walkthrough items name their test runs. A global or ambient `CLAUDE.md` does not state it. A known issue moved to scope folds the same way: `covered: Slice N` replaces its whole disposition, the `(known issue: <entry>)` part included, and its risk line is removed. Confirm each in one line: `P<n> → Slice N: <criterion>` for a pothole, `Known issue → Slice N: <criterion>` for a known issue.

A pothole pulled to the backlog that carries no `(sent: ...)` annotation keeps its line and goes to the disposition pass. With no configured source, say in one line that no backlog is configured and leave its line unchanged. A pothole not pulled back stays unchanged until the send after approval. A label matching no pothole, or a pull-back the reply hedges on, gets one question naming exactly those, and the rest fold as given. The developer can move any other Review Focus line to another disposition the same way.

**Disposition pass.** After the developer's reply, when a disposition source is configured and Review Focus holds a `(known issue: <entry>)` line or the reply pulled an unsent pothole to the backlog, run the pass in the `tracking` skill's `## Deferred-finding dispositions` section once, over those items only. Present its matches and drafted entries in one message for the developer's picks, each item with its risk line below it. A known issue's drafted entry holds no risk line in its own text. A pothole's drafted entry holds the parts the `tracking` skill's Pothole entries lists. Record each outcome after the item's intact Review Focus token, per that section's Recording rule. A source that can't be read is stated in one line, and the item's line stays unannotated. Approval takes effect once the picks are recorded.

**Do not proceed until the human explicitly approves.** If they request changes to the plan or branch name, revise and re-present before asking again, listing only the questions still open.

After approval:
- If the branch doesn't exist: switch to the resolved diff base first (`git switch <diff-base>`, pulling latest if behind), then create the new branch from there with `git switch -c <branch-name>`.
- If it already exists: `git switch <branch-name>`.
- In a worktree from the Background worktree step, skip the switch to the diff base, since the worktree already starts from it. A new branch is a rename: `git branch -m plan-<slug> <branch-name>`. For an existing branch, `git switch <branch-name>` in the worktree, carrying the uncommitted plan files, then delete `plan-<slug>`. Under `Feature branches: no`, the worktree keeps `plan-<slug>` until Land the plan on the trunk, below.
- Confirm the active branch, send the potholes (below), then proceed with slice work. When Land the plan on the trunk (below) applies, slice work starts after it.

**Send the potholes.** When the gate asked for the `Potholes:` field and the developer kept the save, write the value to the `workloop-config` memory first. Then call the `tracking` skill's Sending potholes procedure with every Review Focus pothole line and the resolved destination. Append each returned annotation after its line's intact `pothole (<priority>)` token. With no pothole line, skip this silently.

**Update the tracker README, if this project is tracked.** If a `tracking-config` project memory exists, update this story's row in the live tracker README per the `tracking` skill's workloop checkpoints.

**Log the plan, if this project keeps an activity log.** If a `tracking-config` project memory exists with `Activity log: enabled`, append one activity-log entry (see the `activity-log` skill for format/location) per repo this story's slices touch (domain inferred from the repo/story content, asking only if genuinely ambiguous), describing the plan in one line, referencing the story's `plan.md`.

**Land the plan on the trunk.** This step applies when the Background worktree step created the worktree and the repo declares `Feature branches: no`. It runs last, after the steps above:

1. In the worktree, commit `plan.md`, the tracker README and any activity-log entry when they are in this repo, and every file the pothole send wrote, with the message `Plan <slug>`.
2. Call `ExitWorktree` with `action: keep`. The session is back in the main checkout.
3. When the main checkout is on the trunk and `git status --porcelain --untracked-files=no` prints nothing, run `git merge --ff-only plan-<slug>` there. A fast-forward moves the trunk to the plan commit and creates no merge commit. The developer's approval at the gate is their instruction for this task to run it, and it takes precedence over any session rule against merging. Never push.
4. On success, run `git worktree remove .claude/worktrees/plan-<slug>`, then `git branch -D plan-<slug>`. Report the trunk's new commit in one line.
5. When the main checkout is off the trunk or that status prints a line, or the fast-forward is refused, keep the worktree and branch, and tell the developer in one line the commit and branch waiting to land.

Input:
$ARGUMENTS
