---
name: code-review
description: Verify correctness, walk through changes with the human, handle fixes, and commit. Runs the verifier automatically — AC check if criteria are available, quality assessment always. Owner Mode walks at design depth by default, escalating to the full line-level walkthrough on verifier evidence or request.
argument-hint: "[PR URL or #number for reviewer mode | acceptance criteria, story directory, or base ref for owner mode (optional)]"
---

Walk through the current code changes with the human before committing.

## Mode Detection

Inspect `$ARGUMENTS` before doing anything else:

- **Reviewer Mode**: `$ARGUMENTS` contains a PR/MR reference — a URL from any platform (GitHub, Azure DevOps, GitLab) or a bare PR number (e.g. `#123`). You are reviewing someone else's code — you will propose comments, not make changes or commit.
- **Owner Mode**: no PR reference in `$ARGUMENTS`. You are reviewing your own changes before committing.

Record the mode. It governs the rest of the steps.

## Before Starting

**Reviewer Mode — check out the PR branch first:**

Invoke the `pr-platform` skill and resolve this repo's PR platform by its rules. State the result on one line: `PR platform: <platform> (<declared | detected>), gh <available | unavailable>`. This mode's `gh` commands (checkout, posting comments) assume it resolves to GitHub with `gh` available — if it doesn't, tell the human and ask how to proceed instead of running them.

Ask the human, in plain chat, on every Reviewer Mode run and before touching any branch: "Review in a worktree, or check the PR branch out in this checkout?" Wait for the answer. The current checkout may be running a local stack, so never default either way.

**Worktree:** skip the dirty-tree check, since the current checkout is left alone. If `.claude/worktrees/pr-<number>` already exists from an earlier round of this review, reuse it with `git -C .claude/worktrees/pr-<number> pull`. Otherwise create it:

```
gh pr view <PR URL or number from $ARGUMENTS> --json headRefName --jq .headRefName
git fetch origin <headRefName>
git worktree add .claude/worktrees/pr-<number> <headRefName>
```

If the PR is already merged or closed and the worktree exists, offer to remove it with `git worktree remove` instead of reviewing.

Run every later step (diff, verifier, file reads) from the worktree, using absolute paths, and give the verifier the worktree path. Install dependencies in the worktree from the lockfile before the verifier runs tests. Confirm the branch name and that the worktree exists before proceeding.

**This checkout:** check for a dirty working tree:

```
git status --porcelain
```

If dirty, stop and tell the human. Ask them to stash or commit before proceeding. Do not continue until clean.

Once clean, check out the PR branch:

```
gh pr checkout <PR URL or number from $ARGUMENTS>
```

Confirm the branch name and that the checkout succeeded before proceeding.

**Both modes:**

Check for a `CLAUDE.md` at the project root. Read it and apply project-specific context — architecture patterns, code style, domain language — so your explanations are grounded in what this project expects.

When `$ARGUMENTS` names a story directory, that directory is this story's `docs/stories/<slug>/`. Check for a story plan at `plan.md` in the named directory, or at `docs/stories/*/plan.md` when none is named. If found, note the story name and its one-line summary — you'll surface it at the top of the review so the human has product context before the technical walk-through begins.

**Scope boundary (Owner Mode).** Read the story's boundary from the `Everything else:` line on line 2 of `plan.md`, beneath its H1. A missing or unrecognized value, or no `plan.md`, reads as `in`. The `pothole` label (Step 2c item 9) exists under `Everything else: out`, and under any boundary for a floor breach whose every breached rule an `Opt-out:` bullet names. Every other finding takes the `fix now`, `defer`, or `skip` rules.

Invoke the `branching-model` skill and resolve the diff base by its rules — the nearest known ancestor among the repo's declared diff base and any release-pipeline branches, not a hardcoded `main`. State the result on one line before using it: `Diff base: <branch> (<source>)`, where the source is the repo's `CLAUDE.md`, the `workloop.integrationBranch` override, or the remote default. **Before using it, check whether HEAD itself is one of those declared branches** (trunk, integration branch, or any pipeline branch) rather than a feature branch cut from one — if so, this is likely a promotion or release audit, not a feature review. Say so and ask how to proceed instead of walking what could be a large, multi-PR diff as if it were one slice. When the repo declares `Feature branches: no` and HEAD is the trunk, the check does not apply: the review covers the unpushed commits, per the skill's "HEAD on a pipeline branch itself" section, and the fetch and merge-base diff below compute exactly that range.

Run `git fetch origin <diff-base>` before computing the merge-base — a stale local ref silently pulls already-merged upstream commits into what looks like this PR's/slice's own diff.

Unless the check stopped to ask, run `git diff --stat $(git merge-base origin/<diff-base> HEAD)` and `git diff --name-only $(git merge-base origin/<diff-base> HEAD)` to understand the scope of changes.

## Step 1 — Verify

Record the **verifier baseline** as a fingerprint of HEAD plus the working tree. This is used later to avoid redundant re-invocations:

```
{ git rev-parse HEAD; git diff HEAD; git ls-files -o --exclude-standard; git ls-files -o --exclude-standard | xargs -r cat; } | shasum
```

Invoke the **verifier** subagent to review code quality and verify correctness. Tell it which mode this is (Owner or Reviewer) — it phrases its Approval Status section differently depending on which. Also give it the project's debt sources, resolved per the `tracking` skill's `## Deferred-finding dispositions` Sources paragraph (the `tracking-config` `Backlog` path, the `debt-tracking-config` board), when either is configured.

- If acceptance criteria are available (passed as `$ARGUMENTS`, or findable in `docs/stories/<slug>/plan.md`), verify each criterion.
- If no AC exists, skip the AC check and proceed to quality assessment only.

After the verifier completes, open the review with story context (if found) and the pre-flight summary:

> **Story:** [story name] — [one-line summary] *(omit if no plan.md found)*
> **Verifier Pre-flight**
> Quality: X/10 | AC: N/M met | Blockers: [none / list]
> Contract changes: N | Unagreed or unknown weakenings: N | Uncovered behavior changes: N *(only when the verifier report has a `## Contract changes` section)*

If there are blockers, name them here so they're on the human's radar before the walk-through begins.

The verifier's full report — strengths, refactoring suggestions, and test coverage analysis — is available in context and informs the walk-through. Per-file findings surface during each group. In Owner Mode, each `## Potholes` line surfaces in the group whose files hold its code path. Refactoring suggestions and test coverage gaps appear in the final consolidation.

## Step 2 — Walk Through the Changes

**a) Group the changed files by concern** — not alphabetically, but by what problem they solve together. Small changes may have only one group.

**Contract changes group.** When the verifier report has a `## Contract changes` section, Contract changes is the first group, in both modes. Contract files join no other group, and contract findings (`Unagreed weakening`, `Weakening, agreement unknown`, `Recorded change missing`, `Uncovered behavior change`, `Unrecorded contract change`) are presented in this group only. Design depth shows the per-component entries as the verifier wrote them, each `Weakens (baseline <ref>):` line, then each contract finding with its input and outcomes. Full depth adds each changed contract test verbatim, and for a weakening the test at its baseline commit and now, one after the other. Dispositions:
- **Owner Mode**, an uncovered or unrecorded finding: the Recommendation is one of add the requirement (the developer agrees a sentence, you add the bullet to the record of the slice whose commit introduced the hunk, or of the slice under review when the hunk is uncommitted, then Step 3's coder writes the contract test; with no plan the contract test alone records it), revert the behavior, or skip as no behavior change, with the reason.
- **Owner Mode**, an unagreed weakening: fix now, restoring the test, unless the developer agrees. Agreement is recorded as a bullet in that record before the edit.
- **Reviewer Mode**: an unagreed or unknown weakening drafts a `Blocker` comment unless the PR description or commits record the agreement. An uncovered or unrecorded finding drafts a `Suggestion` naming the input and outcomes.

**b) Pick each group's depth before presenting anything.**

- **Reviewer Mode:** every group is full depth.
- **Owner Mode:** design depth is the default. A group is full depth when any of these holds:
  - the verifier reported a blocker or a high-priority issue in the group's files
  - an acceptance criterion this group implements is unmet
  - the verifier's Test Coverage Analysis names behavior this group changes as untested
  - the human asks ("go deep on X" for one group, "full walkthrough" for the rest of the review)

If the verifier's quality rating is below 7, recommend full depth for the whole review before presenting the first group, and let the human decide. Design depth is earned by a green verifier floor; it is never a route past a red one.

In the same response as the pre-flight summary, list the depth plan — one line per group: name, depth, and the trigger when full (`event dedupe — full depth: high-priority finding`). Then present the first group.

The Contract changes group is first in the depth plan. When its section has no entries and no findings, it is one line in the depth plan (`Contract changes: none`), and the walk starts at the next group.

**c) For each group — present ONE group per response, then stop and wait.** Open every response with a one-line mode header: `**Reviewing PR #<number>**` (Reviewer Mode) or `**Reviewing local changes**` (Owner Mode). Keep the mode anchored every turn rather than relying on the mode recorded once at the start.

**Fix-now queue (Owner Mode).** No fix runs during the walk. The fix-now queue is one numbered list built across every group, and Step 3 runs it once, after consolidation. Every finding is numbered where it is shown, in this one numbering, `defer`, `skip`, and `pothole` items included, and takes its recommendation unless the human calls out its number. An item joins the queue when its recommendation is `fix now` at either depth, design-depth defaults included (design-depth item 5), or when the human calls it out at any group or at consolidation. A pothole joins the queue when its consolidation recommendation is `fix` (Step 2e). `Defer` and `skip` items stay as listed.

- When the human's reply queues fixes, open the next response with one line per item, such as `Queued #4: honor Retry-After in handleRetry (src/http/retry.ts:40–58)`, then present the next group in that same response.
- When a group shows code a queued item will change, say so in one line before that code or finding, such as `Queued #3 changes handleRetry (lines 40–58).`, and describe or show the code as it stands now, with no fix applied.
- A finding that a queued item makes moot joins the queue as `covered by #3`. A finding that still applies keeps its usual disposition, and is marked `overlaps #3` when it joins the queue.

**Risk lines (Owner Mode).** A finding is set aside when its recommendation or disposition is `defer`, `skip`, `pothole`, `hold`, or `drop`. Every message that lists a set-aside finding, from the walk to the commit gate, shows its risk line as a nested bullet directly below the finding's own line, which keeps its shape:

```
- <the finding's own line>
  - Risk: <High|Medium|Low>. <one sentence>
```

- In the walk, a finding's own line is its Recommendation line, or a pothole's one line at design depth.
- Invoke the `risk-line` skill before writing the first one, and write each by its shape and anchors.
- You write it, from the facts in the verifier's report, or from the facts you found when the finding is yours. When those facts don't settle how likely the outcome is, the sentence says the likelihood is unknown. Don't investigate further for it.
- A finding the human moves to `defer`, `skip`, `hold`, or `drop` has a risk line from the next message that lists it. A finding whose disposition is `fix now` or `fix` has none.
- A pothole whose `plan.md` line already has a risk line is rated again from the diff. Keep the recorded risk line when its rating and outcome both still hold, and write a new one when either changed. The first message that shows a new one says in one line that it replaces the recorded risk line, and why.
- A Kill-Matrix removal candidate never shows a risk line, whatever its disposition, even when `plan.md` records one below its entry. That entry stays as it is. A candidate the human never calls out isn't listed at the commit gate. An Optional improvement shows no risk line.

**Design depth** (Owner Mode default):

1. Name the group and its purpose in one sentence.
2. State the behavior delta — what observably changed for a user or a calling system, mapped to the AC it implements where one applies.
3. Trace **one concrete example** through the change: a representative input or scenario with real values, followed step by step to its outcome. Skip only for groups with no runtime behavior (renames, comments, formatting, config-value changes).
4. Give the design narrative: the shape of the solution, the invariants it adds or relies on, the ADR it executes (when the plan has one), the alternative that was rejected, and what would make this design wrong.
5. Present the group's findings as a queue, not a per-finding walkthrough: one line each for low-priority issues, and the comment audit as counts (`Comment audit: 2 remove — weak, 1 keep`). Every `Remove` verdict and every low-priority finding other than a `pothole` on a line this diff touches is queued as an approved `fix now` for Step 3 by default — say so in one line, with each item's queue number, instead of asking per item. Every other finding, at any priority, gets a number and a full-depth-style Recommendation line. A `Fix now` recommendation joins the queue under that number, and a `defer` or `skip` one stays as listed, with its risk line below it. A finding labeled `pothole` (full-depth step 9) is one line with its number, label, size, priority, and `<what a user would see> when <ordinary user action>`, as in step 9's Recommendation line, then its risk line below it, and is never queued by default. Kill-Matrix removal candidates are never queued by default; they wait for the consolidation.
6. No code blocks in a design-depth response — the code is pull, not push. With findings, close with: "Continue accepts these: <numbers> queued, <numbers> deferred, <numbers> skipped, <numbers> potholes. Call out a number to change one. ('show me X' pastes the code; 'go deep' re-presents this group at full depth.)" Name only the parts that have items. With no findings, close with: "Continue? ('show me X' pastes the code; 'go deep' re-presents this group at full depth.)" Then wait. On the last group, close with Step 2d's last-group question instead. On "show me X", paste that code verbatim (exact file path and line range, 10–40 lines, actual file contents) and re-ask. On "go deep", re-present the group at full depth. Pushback on a comment-audit `Keep` verdict triggers the same comment-quality investigation as full-depth step 10. A fix the human calls out joins the fix-now queue.

**Full depth** (every Reviewer Mode group; an Owner Mode group that met an escalation trigger — restate the trigger under the group's title):

1. Name the group and its purpose in one sentence
2. Read the relevant files and paste the meaningful changed code **verbatim in a code block** (typically 10–40 lines — actual file contents, not raw diff syntax), prefixed with the exact file path and line range shown (e.g. `src/foo.ts:42-58`) so the human can jump straight to it. The human cannot see file contents unless you paste them; never describe or reference code without showing it.
3. Explain **what changed** — specifically and concisely
4. Explain **why** — what problem this solves, what alternative was rejected, what constraint drove the structure. This is the most important part.
5. Trace **one concrete example** through the changed code: a representative input or scenario with real values, followed step by step to its outcome. The what/why describe the mechanism in the abstract; this trace is where the human actually simulates it, so it comes before any findings. Skip only for groups with no runtime behavior (renames, comments, formatting, config-value changes).
6. Surface any verifier findings for this group's files — present as "Verifier flagged:" with their priority. For each finding, paste the relevant code verbatim in a code block so the human can see exactly what is being discussed. If none, skip.
7. Note any additional quality issues you observe that the verifier didn't catch. Same rule: show the relevant code verbatim in a code block, never just describe it. These get the same recommendation labels as verifier findings — self-observed issues aren't exempt from step 9's default.
8. **Comment audit.** Show the verifier's Comment Audit verdicts for this group's files, each comment in full with its verdict (`Keep`, `Remove — wrong`, or `Remove — weak`) and reason. Don't override a verdict. If a comment describing code this group touches is missing from the audit, audit it against `comment-quality` and show it with the others, marked as added during the walk-through. If the verifier listed none for this group, skip.
9. For each finding surfaced in steps 6–8:

   Before writing any of these, confirm the mode recorded in Mode Detection. `Fix now` / `defer` / `skip` / `pothole` belongs only to Owner Mode; `Proposed comment` belongs only to Reviewer Mode. If you're in Reviewer Mode and about to write "Fix now," you're in the wrong branch — write a proposed comment instead.

   **Owner Mode** — give your recommendation on its own line:
   > **Recommendation:** Fix now — [one-sentence reason]

   A `defer`, `skip`, or `pothole` recommendation has its risk line directly below it:
   > **Recommendation:** Defer — [one-sentence reason]
   >   - Risk: <High|Medium|Low>. <one sentence>

   The label must be `fix now`, `defer`, `skip`, or `pothole`. Be direct: "Fix now — untested behavior in a TDD project is a blocker"; "Skip — no incident and Low risk, a cosmetic preference in a recovery-only path". Both `Remove — wrong` and `Remove — weak` comment-audit verdicts get `Fix now` — removing a comment is free, so there's no reason to defer or skip it. A `Keep` verdict needs no recommendation line; it's not a finding.

   Default to `fix now` for any finding on a line, function, or file this slice's diff already touches — the marginal cost is near zero, and work that gets deferred rarely gets picked up later on its own priority. `Defer` requires a concrete reason the fix is unsafe or disproportionate right now: a blast radius wider than this slice, a design decision that needs its own discussion, or a file this diff doesn't otherwise touch. "Not part of this ticket" alone doesn't qualify as a defer reason.

   **Low-risk lean.** Before recommending `defer` for a finding, or `fix now` for one in a file this diff doesn't touch, judge its risk and whether a real incident showed it, both per the `risk-line` skill. With no incident and a Low risk, the recommendation is `skip`, even when the fix is safe now. A finding the `fix now` default claims stays `fix now`. The lean never applies to an unmet acceptance criterion, a floor breach, or any other blocker. Each keeps the recommendation the other rules in this step give it. The reason for any `skip` with no incident and a Low risk names both.

   Under `Everything else: out` (Before Starting), a completeness gap gets `pothole`, even on a line this diff touches. A completeness gap is an input, case, or failure mode outside the acceptance criteria that the code leaves unhandled and that breaches no floor rule (data loss, security, money, silent or unsafe failure). Each verifier `## Potholes` line is one, and so is each such gap the review finds. A gap a card exclusion covers isn't raised. A quality or correctness defect in written code, an unmet criterion, and a floor breach take the rules above. A floor breach whose every breached rule an `Opt-out:` bullet names gets `pothole` under either boundary.
   > **Recommendation:** Pothole (<size>) — <what a user would see> when <ordinary user action>
   >   - Risk: <High|Medium|Low>. <one sentence>

   The text describes what a user would see and names the ordinary action by a user of the product that runs into it, with no file or function name. A verifier pothole's line carries the verifier's user action as written. Size is `small` (fits inside an existing slice), `medium` (a slice of its own), or `large` (a story of its own). A verifier pothole keeps the verifier's priority. A review-found pothole is high when the demo audience hits it walking the story's own path, medium for common use outside that path, and low when it needs unusual input. A pothole priority rule in the repo's `CLAUDE.md` replaces these three. Consolidation (Step 2e) lists every pothole with a recommendation.

   **Reviewer Mode** — draft a proposed PR comment on its own line:
   > **Proposed comment ([Blocker | Suggestion | Question | Nit]):** [comment text] *(file:line if inline)*
   Frame the issue as a question, observation, or concern — do not prescribe a solution. Keep it to 1–2 sentences: state the concern and stop, no preamble or hedging (see Concise Comments in global `CLAUDE.md`, which covers PR review comments). Include the target file and line number when the finding is tied to a specific location. These are drafts: no comment is approved for posting per group — the single decision of what to post happens once, together, at the end (Step 2c).

   Before drafting a `Question`, try to answer it: read the code it asks about, then any companion PRs or docs named in the request. Draft the question only for what that leaves open, such as the author's intent or code in a repo you can't read. If the answer turns up, drop the comment, or restate it as a `Suggestion` or `Nit` that carries the evidence. A question the author could see the reviewer could have looked up costs them a round-trip.

   For comment-audit findings specifically, Reviewer Mode disposition depends on the verdict. `Remove — wrong` always becomes a proposed comment (Suggestion or Blocker depending on how misleading the claim is) — a false comment is a correctness risk for whoever maintains that code next, regardless of who wrote it. `Remove — weak` does not become a proposed comment by default: note it happened and move on, since raising a stranger's stylistic nit costs them a round-trip for something with no functional effect. Track weak-comment counts across the whole review; if the same weakness recurs three or more times, raise one bundled `Suggestion` in Step 2c's consolidation instead of one `Nit` per instance. `Keep` needs no comment at all.

10. **Owner Mode:** If any findings were surfaced (steps 6–8), each is numbered and the response closes with: "Continue accepts these: <numbers> queued, <numbers> deferred, <numbers> skipped, <numbers> potholes. Call out a number to change one." Name only the parts that have items. Wait for an explicit answer. A fix the human calls out joins the fix-now queue. If the human pushes back on a `Keep` verdict specifically, that's not a fix request, it's a request to investigate: invoke the `comment-quality` skill and dig until the disposition resolves to one of removed, corrected, or identified tech debt (folds into Step 3b). This exploration is opt-in, triggered only by an explicit pushback — never run it automatically just because a comment was defended. If no findings: "Ready to move on?" On the last group, close with Step 2d's last-group question instead.

   **Reviewer Mode:** If any comments were proposed: ask "Do you agree with these, or any questions/concerns?" Use the answer to refine, merge, or drop drafts — this is not a posting decision, so don't frame it as one ("post", "approve", etc.). Findings may need rephrasing or grouping once later groups are in, so keep everything as drafts until Step 2c. Pushback on a `Keep` verdict triggers the same investigation described above, resolving to removed, corrected, or noted as tech debt — Reviewer Mode records no deferred findings of its own, so a tech-debt outcome here becomes a proposed comment instead. If no findings: "Ready to move on?"

**Do not present the next group until the human replies.** One group per response is the rule — not a suggestion.

**d) Quiz offer (Owner Mode only, folded into the last group's closing question):** The last group's response ends with one question that carries the group's own options and the quiz offer. Step 2d never takes a response of its own.

- Design depth: "That's the last group. Continue accepts these: <numbers> queued, <numbers> deferred, <numbers> skipped, <numbers> potholes. Call out a number to change one. Ask me how any part of this change works, or say 'continue' to consolidate. ('show me X' pastes the code; 'go deep' re-presents this group at full depth.)" With no findings, leave out the accept sentence.
- Full depth with findings: "That's the last group. Continue accepts these: <numbers> queued, <numbers> deferred, <numbers> skipped, <numbers> potholes. Call out a number to change one. Ask me how any part of this change works, or say 'continue' to consolidate."
- Full depth without findings: "That's the last group. Ask me how any part of this change works, or say 'continue' to consolidate."

The accept sentence names only the parts that have items.

Every re-ask on the last group (after "show me X", "go deep", a queued fix, or a `Keep` investigation) closes with the same question. Answer every probe by reading the actual files, and paste the code that backs the explanation. An explanation that turns out wrong, or that you can't back with code you've read, is a finding. So is a gap in the code that an answer turns up. Give it a number and a Recommendation line like any other. Close each answer with "More questions, or 'continue' to consolidate?", preceded by the accept sentence when the answer raised a finding. On "continue", consolidate in the next response.

**e) After all groups, consolidate:**
- 2–3 sentence summary of the full change
- Any remaining issues not already addressed during the walk-through:
  - **Blockers** (failing tests, unmet AC)
  - **Owner Mode:** one numbering runs through every list below, and the lists appear in this order. Each item is one bullet that opens with its number as a bold label, then its label, such as `- **#6** (fix now) ...`. An item keeps the number the walk gave it. An item first shown here takes the next number above every number given so far. Each item appears once, under the heading its disposition names, and keeps that disposition unless the human calls out its number.
  - **Owner Mode:** the fix-now queue, numbered as built during the walk, with any `covered by` or `overlaps` mark. This is the human's one look at the batch before Step 3 runs it.
  - **Owner Mode:** Optional improvements: items with no `fix now`, `defer`, `skip`, or `pothole` recommendation. Items first shown here (verifier refactoring suggestions, test coverage gaps) get their numbers here and follow the same rule, so a `fix now` one is listed under the fix-now queue and a `defer` one under Deferred.
  - **Kill-Matrix removal candidates**, from the verifier's `## Kill-Matrix` section, one numbered line each under their own heading. **Owner Mode:** each candidate is a bullet in the one numbering's form, such as `- **#7** ...`, and joins the fix-now queue only when the human calls out its number. A candidate a queued item makes moot stays under this heading with a `covered by #N` mark and stays out of the fix-now queue. **Reviewer Mode:** each candidate is a draft `Suggestion` comment.
  - **Owner Mode:** a `Deferred (recorded in Step 3b)` heading, with each item whose disposition is `defer`, from any source, and its risk line below it unless it is a removal candidate.
  - **Owner Mode:** a `Skipped` heading, with each item whose disposition is `skip`, and its risk line below it unless it is a removal candidate.
  - **Owner Mode:** a `Potholes` heading. Its first line reads "Call out `#N fix`, `#N hold`, or `#N drop` to change a pothole." It lists every pothole from four sources: each verifier `## Potholes` line from this review's verifier runs, each item labeled `pothole`, each line under `plan.md`'s `## Potholes`, and each Review Focus `pothole (<priority>)` line. Two potholes match when they describe the same failure a user would see, within the story. Matching entries merge into one. A `plan.md` line marked `(dropped)` is not listed, and neither is any pothole that matches one. A pothole the walk numbered that is left out because it matches a `(dropped)` line gets one line under the heading, `#N matches a pothole dropped earlier, so it isn't listed.` A merged pothole keeps the earliest number already given, and shows the `plan.md` line's text, priority, and annotation when one of its sources is a `plan.md` line. Each pothole is one bullet, and a `hold` or `drop` pothole has its risk line below it:
    ```
    - **#N** (<fix|hold|drop>) <what a user would see> when <ordinary user action> (<priority>, <size>) — <reason>
      - Risk: <High|Medium|Low>. <one sentence>
    ```
    The recommendation weighs six inputs: the pothole's size, whether this change caused it, whether it lands on the story's own path or sign-off, whether landing the story makes a later fix costlier, whether a real incident showed it, and its risk. The `risk-line` skill defines the last two. This change caused a pothole when its code path lies in lines this diff adds or changes. For a `plan.md` line, judge its size and cause from the diff. Priority and a `(sent: …)` annotation play no part in the recommendation. Check the drop lean first: a pothole that has no incident, has a Low risk, needs unusual input to hit, and costs no more to fix later than now leans `drop` under either boundary. Its reason names all four, such as "no incident, Low risk, unusual input, same cost later". No other pothole is recommended `drop`. Otherwise:
    - A small pothole this change caused leans `fix`. Any other pothole leans `hold`.
    - Under `Everything else: out`, the lean is `hold`, and a `fix` recommendation needs a reason beyond size: the story's path, its sign-off, or a costlier later fix.
    The reason is at most ten words and names the input that decided it. A `hold` with no incident and a Low risk names both as well, such as "no incident, Low risk, needs its own slice". A `(sent: …)` annotation follows the reason, and nothing else does on that line. A pothole the human overrides shows `<your choice> (you; recommended <label>, <reason>)` in place of its label and reason. A `fix` pothole is also listed in the fix-now queue by number, as `- **#N** (fix) pothole, see Potholes`.
  - Comment audit tally: comments removed (wrong), removed (weak), kept. **Reviewer Mode:** plus any bundled `Suggestion` raised here for a weak-comment pattern that recurred three or more times across the review.
  - If nothing remains: "No outstanding issues — the implementation looks clean."

**Owner Mode:** The consolidation question depends on the fix-now queue. It never mentions committing. "Approve to commit?" is asked only in Step 4.

- Fix-now queue has items: "Anything else to address? Call out by number to queue an item or change an item's disposition, or say 'continue' to run #1–#N." The question names the queue's numbers, listing each one when they aren't contiguous ("say 'continue' to run #1, #2, and #5"). On "continue", Step 3 starts.
- Fix-now queue is empty: "Anything else to address? Call out by number, or say 'continue'." A called-out item joins the fix-now queue, and the question becomes the one above. On "continue", skip Step 3 and go to Step 3b.

"Continue" accepts every pothole recommendation. A reply may carry several `#N fix`, `#N hold`, or `#N drop` overrides, and each changes only the pothole it names. A pothole moved to `fix` joins the fix-now queue. A pothole's number called out with no outcome gets one question naming that pothole and its three outcomes, and the rest of the reply folds as given. A bare number for any other item queues it, as above.

**Reviewer Mode:** Ask: "Any comments to add or edit? Call out by number, or say 'continue' to move to per-comment wording review." This is a scope check, not a posting decision — Step 3 still walks each comment individually for exact wording before anything posts. Never use the word "post" in this question; it is reserved for Step 3's own gate.

## Step 3 — Fix Loop (Owner Mode) / Post Comments (Reviewer Mode)

### Owner Mode — Fix Loop

Keep a running list of files changed during this fix session.

The fix-now queue counts as approved once the human answers "continue" at consolidation. It holds every fix queued during the walk and every item called out at consolidation.

**The fix-now queue runs as one batch, in one response:**
1. Invoke the **coder** subagent once with every queue item, each with its exact file and issue. A `covered by #N` item goes in as context on #N. An `overlaps #N` item is listed next to #N.
2. After the coder finishes, do one combined re-walk: for each item, open with the bold number label the fix-now queue showed, such as `**#6**`, then show the updated code and say what changed in one line. A `covered by #N` item names the change in #N that resolved it.
3. Add the changed files to the fix session list.
4. Ask once: "Good? Anything else to adjust?" Adjustments the human asks for run as another batch through these four steps.

Once all requested fixes are done, ask with your recommendation on its own line:

> "Want a clean pass before committing?"
> **Recommendation:** Yes — [one-sentence reason]

The label must be `yes` or `no`, keyed to what the fix session changed:
- **Yes** when it changed behavior the verifier hasn't seen: logic, control flow, signatures, data shapes, or tests. Name the change in the reason.
- **No** when it changed only comments, names, formatting, or imports. Name that in the reason.

If **yes**: recompute the fingerprint and compare it to the verifier baseline from Step 1. If it is unchanged (no commits and no working-tree edits since the last verifier run), the full verifier report is still valid — skip re-invoking the verifier and proceed directly to the targeted re-walk below. If it changed, re-invoke the **verifier** subagent as a clean pass, passing it the list of files changed during this fix session and every finding from this review's earlier verifier runs with its disposition (fixed, declined, deferred, recorded). The verifier's Clean Pass section sets the scope. Update the verifier baseline.

Either way, walk through the files changed during this fix session using the same per-group format from Step 2 (show code, explain, surface verifier findings, give recommendations). If new issues come up, handle them at the per-group decision point, which queues fixes as in Step 2c. After the last file, consolidate the new queue per Step 2e, and on "continue" run it through the four steps above, then offer another clean pass. Repeat until the human is satisfied or declines.

If **no**: proceed to Step 3b.

### Step 3b — Deferred Findings (Owner Mode only)

Before committing, settle where every deferred finding from this review goes.

1. **Collect deferred findings.** Gather every finding from Step 2 (and any surfaced during the Fix Loop) whose final disposition is `defer` — recommended defer and left unfixed, or explicitly deferred by the human. Also include any comment-audit `Keep` verdict that, after pushback investigation (Step 2b), resolved to identified tech debt rather than removal or correction. Skip anything disposed as `fix now` (already handled above), `skip` (not real debt, no record needed), or `pothole` (Step 4 presents it).
2. **Record each one in the story.** Append it to this story's `docs/stories/<slug>/plan.md` under a `## Deferred findings` heading (on the first entry, create the heading, and `plan.md` too when the story has none), with file and lines, a one-line issue, and why it's deferred: the concrete reason it's unsafe or disproportionate to fix now (blast radius wider than this slice, a design decision needing its own discussion, or a file outside this diff), never "not part of this ticket". The entry is one line, with the finding's risk line nested directly below it, as `  - Risk: <High|Medium|Low>. <one sentence>`. A Kill-Matrix removal candidate's entry has none. The risk line stays in `plan.md`. A backlog entry, ticket, or debt file entry for the finding keeps its own format.
3. **Run the disposition pass.** With a `tracking-config` or `debt-tracking-config` memory configuring a source, match the deferred findings against the backlog or board per the `tracking` skill's `## Deferred-finding dispositions` section: one batch pass per configured source, every match and non-match presented with that section's three dispositions, drafts approved before any shared item changes, and each confirmed outcome recorded beside the finding's entry under `## Deferred findings` in that section's annotation syntax. With no configured source, ask where each finding goes: a debt file in the repo, a new ticket (created through a tracker connector only on the human's go-ahead, otherwise presented as a paste-ready title and description), or nowhere beyond the plan. Never write to a destination the human didn't choose.
4. **Resolved items.** If a fix made during this review resolves something already recorded in the backlog or a debt file, point it out and ask whether to remove or close it. An entry that a pothole line's `(sent: …)` annotation names is never offered.

If there's nothing deferred and nothing resolved, skip this step silently and proceed to commit.

### Reviewer Mode — Post Comments

Before posting anything, walk the human through every comment queued for posting one at a time, each in its own message: category, file:line (if inline), and the complete literal comment text exactly as it would post, as a blockquote. Never compress into a summary table or a one-line-per-entry list — the human needs to proofread the exact text landing on someone else's PR, not a paraphrase, and wants to do it per-comment, not skim a batch. Get an explicit go/edit/drop on each before moving to the next.

Once every comment has been confirmed individually, ask: "Ready to post these?"

On approval, post each comment:
- **Inline comment** (file and line known): `gh api repos/{owner}/{repo}/pulls/{number}/comments` with `body`, `commit_id` (from `git rev-parse HEAD`), `path`, and `line`
- **General comment** (no specific line): `gh pr review {number} --comment -b "{text}"`

Confirm which comments posted successfully. Do not make any code changes to the branch. If the human asks you to fix something directly, confirm explicitly before touching any files — modifying another person's PR is the exception, not the norm.

## Step 4 — Commit (Owner Mode) / Save Review Doc (Reviewer Mode)

### Owner Mode — Commit

Once the human is satisfied, ask for explicit commit approval in one message. It lists every finding this review set aside, by its consolidation `#N` number, and asks nothing about any single one. Each has its risk line, unless it is a Kill-Matrix removal candidate. "Approve to commit?" is the message's last line, after every list and after the destination question when one is asked. A list with no items is left out. With nothing set aside, the message is only any sent-entry line (Potholes, below), then "Approve to commit?"

**Deferred and skipped findings.** These lists hold this review's findings only. An entry that an earlier slice or an autonomous run left under `## Deferred findings` is neither listed nor rated again. A finding the human moved shows `(you; recommended <label>)` as its `<reason>`, or `(you)` for a Kill-Matrix removal candidate, followed by the human's reason when they gave one.

**Potholes.** The held and dropped potholes follow. A held pothole is one whose disposition is `hold`. A `fix` pothole that left the fix-now queue unfixed is held, with the reason "fix abandoned". A pothole the human overrode shows `<your choice> (you; recommended <label>, <reason>)`. A fixed pothole is not listed. When a fixed or dropped pothole carries a `(sent: …)` annotation, one sent-entry line says its entry still sits at that reference.

> Deferred, recorded in `plan.md`:
> - **#4** <one-line issue> (`<file>:<lines>`) — <reason>
>   - Risk: <High|Medium|Low>. <one sentence>
>
> Skipped, not recorded:
> - **#6** <one-line issue> (`<file>:<lines>`) — <reason>
>   - Risk: <High|Medium|Low>. <one sentence>
>
> **Potholes.** <where they go>
> Held:
> - **#3** (high) <what a user would see> when <ordinary user action> — <reason>
>   - Risk: <High|Medium|Low>. <one sentence>
> - **#2** hold (you; recommended fix, <reason>) (low) <what a user would see> when <ordinary user action>
>   - Risk: <High|Medium|Low>. <one sentence>
>
> Dropped, marked `(dropped)` in `plan.md` and not sent:
> - **#5** (low) <what a user would see> when <ordinary user action> — <reason> (sent: <reference>)
>   - Risk: <High|Medium|Low>. <one sentence>
>
> #5's entry still sits at `<reference>`.
>
> Approve to commit?

With no held or dropped pothole, leave out the Potholes block except any sent-entry line, and neither name nor ask for a destination. Otherwise resolve the destination per the `tracking` skill's Potholes paragraph. `<where they go>` reads "On approval, held potholes go to `<destination>`." for a path or `backlog`, with "with one go-ahead for the batch" added for a remote board. For `backlog`, `<destination>` names the file or board it resolves to, as "`backlog` (`docs/backlog.md`)", or `backlog` alone when none is configured. When the destination is a file that doesn't exist, add "`<path>` doesn't exist, so the send will fail unless you create it or name another destination." When it is `backlog` with no configured source, add "No backlog source is configured, so the send will fail unless you configure one or name another destination." For `plan only` and `drop` it reads "Held potholes stay in `plan.md`." With no `Potholes:` field in the `workloop-config` memory, or an unrecognized one, ask in the same message where potholes go, from a repo-relative path, `plan only`, or `drop`, plus `backlog` when a disposition source is configured. Recommend the file the repo's `CLAUDE.md` names for potholes when it names one, and `plan only` otherwise, saved as `Potholes:` in the `workloop-config` memory. A reply can keep the value for this run and decline the save. `<where they go>` then reads "On approval, held potholes go where you answer below."

A reply that answers the destination question without answering the commit question gets its answer recorded, then "Approve to commit?" asked alone.

On approval, before committing:

1. When the reply kept the `Potholes:` save, write the value to the `workloop-config` memory.
2. Write each held or dropped pothole that matches no pothole line in `plan.md` by Step 2e's match, under Review Focus or `## Potholes`, under `plan.md`'s `## Potholes`, after `## Review Focus` (create the heading on first use, and `plan.md` too when the story has none), as `- <what a user would see> when <ordinary user action>: pothole (<priority>)`.
3. End each dropped pothole's line in `plan.md` with ` (dropped)`, keeping its `pothole (<priority>)` token and any annotation intact.
4. Nest each held or dropped pothole's risk line directly below its line in `plan.md`, under Review Focus or `## Potholes`, as `  - Risk: <High|Medium|Low>. <one sentence>`. It replaces a risk line already there, so each pothole line has exactly one. The pothole's own line keeps its text.
5. Call the `tracking` skill's Sending potholes procedure with every unannotated held pothole line and the resolved destination. Append each returned annotation after its line's intact `pothole (<priority>)` token. No dropped pothole is passed to the procedure.

The annotations land in the commit. A declined commit sends nothing.

Commit on approval with a clear commit message describing the change. When the acceptance criteria or the repo's `CLAUDE.md` delete `docs/stories/<slug>/` in this commit, first commit that directory's uncommitted changes on their own, then make the approved commit that deletes it. Skip the first commit when `git status --porcelain docs/stories/<slug>/` prints nothing. The approval covers both commits; name both hashes. A deletion the invoking command holds is not made here.

**Log it, if this project keeps an activity log.** If a `tracking-config` project memory exists with `Activity log: enabled`, append one activity-log entry (see the `activity-log` skill for format/location) per repo touched (domain inferred from the changed files, asking only if genuinely ambiguous), describing what was committed in one line, referencing the story's `plan.md` if one was found earlier, and noting the review depth: `design`, `design, N escalated: <trigger>`, or `full`.

**Offer the understanding doc.** After the commit, offer once: "Want me to `/explain` this change?". On yes, invoke the `explain` skill on the committed range, quick depth unless asked otherwise. That skill's scope rule governs the content: the doc teaches the change as committed and carries nothing from this review's verifier report, findings, or recommendations.

### Reviewer Mode — Done

The review is complete once comments are posted. Then offer once: "Want me to `/explain` this PR?". On yes, invoke the `explain` skill on the PR's diff (from the worktree if one was used), quick depth unless asked otherwise; its scope rule keeps the review's findings and proposed comments out of the doc.

If a `tracking-config` project memory exists, record the outcome on this PR's row in the live tracker README, adding the row if none matches, per the `tracking` skill's workloop checkpoints.

**Log it, if this project keeps an activity log.** If a `tracking-config` project memory exists with `Activity log: enabled`, append one `PR review - <domain>`-tagged activity-log entry (see the `activity-log` skill for format/location) (domain inferred from what was reviewed, asking only if genuinely ambiguous), describing the review's outcome in one line, referencing the PR link.
