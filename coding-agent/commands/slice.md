---
name: slice
description: Execute a planned slice through architect → coder → verifier with human approval gates. Use after /plan has produced an approved plan.
argument-hint: "[slice name and acceptance criteria]"
---

Execute the following slice through the full design → code → verify loop with human approval gates at each checkpoint.

Slice to implement:
$ARGUMENTS

---

Follow this sequence exactly. Do not skip steps or approval gates.

**Step 0 — Slice recap**
Before any work begins, orient the human to exactly what this slice covers.

1. Locate the plan file: list the directories under `docs/stories/` that hold a `plan.md` and identify the active story directory. If exactly one exists, use it. If multiple exist, match against the slice name or story context. If none exist or none match, tell the human and ask which story this slice belongs to before continuing.
2. Read `docs/stories/<slug>/plan.md` and find the section for this slice (match by name or number from `$ARGUMENTS`).
3. Present the recap to the human:

> **Slice [N]: [name]**
> **Scope:** [scope from plan]
> **Acceptance Criteria:**
> - [ ] [criterion]
> - [ ] [criterion]

If a `workloop-config` project memory sets `Autonomy: auto-slice` or `auto-story`, add one line to the recap noting this slice can run via that command instead. No memory, or any other value, means skip this silently.

4. Resolve the checkout. When this session is a background job whose session instructions require edits in a worktree, and it hasn't entered one yet (its working directory is not under `.claude/worktrees/`), the checkout is a worktree. In that case the `Checkout` field is not read, the missing-field question is not asked, and the recap states that the run uses a separate working copy because this background job can't edit the developer's checkout. Otherwise, read the `workloop-config` project memory's `Checkout` field: the checkout is a worktree when it says `worktree` or the human asks for one. With no `Checkout` field, ask once: "Run in this checkout, or in a worktree so this checkout stays untouched?", then offer to save the answer as `Checkout` in `workloop-config` so future runs skip the question. When the checkout is a worktree, check whether the story is tracked before creating it: run `git -C <main checkout> ls-files <story directory>` in the main checkout. The story is tracked when it prints a file, and outside the repo when it prints nothing or fails. That result holds for the rest of the run. Create a worktree checkout with `git -C <repo> worktree add -b <temp-branch> <repo>/.claude/worktrees/<name> <working-branch>`. The working branch is the plan's feature branch, never the base branch. When the repo declares `Feature branches: no` (`branching-model` skill), it is the trunk, and the recap states that Step 4 fast-forwards the trunk in the main checkout, which updates that checkout's files. Call `EnterWorktree` with that path only when the repo is the session's launch directory or nested under it. Otherwise stay in place and give every subagent the worktree's absolute path.

5. **Wait for explicit human approval before continuing.** Ask: "Does the scope look right, or do you want to adjust anything before we start?"

Do not proceed to Step 1 until the human confirms. If they flag a scope concern, surface it, revise the plan if needed, and re-present the updated recap before asking again.

**Step 1 — Architect check**
Two independent tests — a slice can pass one and fail the other, so check both:
- **Pattern test:** does this introduce something genuinely new (new domain concepts,
  new external integrations, cross-cutting concerns) rather than reusing an
  already-decided shape or precedent?
- **Ownership test:** does this decide *where* a piece of logic lives — which layer,
  service, or repo owns it — and does that placement have a genuine alternative with a
  different owner, lifecycle, or blast radius (e.g. API vs. UI ownership of a derived
  value, sync vs. async, which service owns a cross-cutting concern)? Reusing an
  existing code pattern to implement the decision does not answer this question.

- If **either** test says yes: invoke the **architect** subagent. Present the design
  output to the human and wait for explicit approval before continuing. If changes are
  requested, revise and re-present. An approval passes the gate, including one that says
  nothing about the architect's unwritten requirements. Send the reply to the architect,
  which revises the ADR's Required tests section per its Unwritten Requirements section.
  When the architect comes back with a clarifying question, relay it to the human and
  wait, then send the answer to the architect per its Unwritten Requirements section.
- If **no** to both: proceed directly to Step 2.

**Step 2 — Implementation**
If the slice's **Files** line expects production or test code, invoke the **coder**
subagent to implement it using TDD (Red-Green-Refactor), within this slice's scope only.

If the slice is verification or measurement only (**Files** expects no code beyond scripts
or notes), invoke a **general-purpose** subagent instead. Give it the plan path, the ACs,
and a rule to add a failing test first and fix only if verification surfaces a real gap.

If the working directory is a freshly created git worktree, tell the subagent to bootstrap
it before the first test run: install dependencies, then run any build step the test command
depends on, such as workspace packages that resolve each other from build output.

When the coder returns a report with a `### Kill Check` subsection, show the human that subsection as written,
then move to Step 3.

When the coder's final message opens with `## Stopped: contract test`, present it as written
and wait for the human. On agreement, record it per the `contract` skill's Protected contract
tests, then re-invoke the coder with the agreement. On refusal, re-invoke the coder with the
refusal. Step 3 follows only a coder report with a `### Kill Check` subsection.

**Step 3 — Verify and review**

Invoke the `/code-review` skill and follow all of its steps. It will run the verifier, walk through changes, handle fixes, and commit.

When the checkout is a worktree, the story is tracked (Step 0 item 4), and this slice's AC or the repo's `CLAUDE.md` deletes the story directory, hold the deletion: tell `/code-review` the deletion is held, so its approved commit leaves the story directory and any index entry in place. Step 4 makes the deletion.

If the working tree has no diff, skip `/code-review`. Present the subagent's results to
the human and wait for approval before Step 4.

**Step 4 — Plan update**

Where the update is made follows the checkout and the story's location from Step 0 item 4:

- **Worktree, tracked story:** update `plan.md` in the worktree and commit it on the temp branch as `Mark Slice N done in the <slug> plan`. When `/slice` Step 3 held the story directory's deletion, close the story next: make a separate commit in the worktree, `Land <slug>`, that deletes the story directory and makes the index change the AC or the repo's `CLAUDE.md` names, such as removing the story's entry from an in-flight list. With no index change named, that commit only deletes the directory. Then run the worktree return below. It lands every commit of the slice in one fast-forward. No step after it edits a file in the main checkout for this story.
- **Worktree, story outside the repo:** run the worktree return below, then update `plan.md` where the story lives. No close is made. The `tracking` skill archives the story.
- **This checkout:** update `plan.md` in place.

After the commit, update `docs/stories/<slug>/plan.md` for this slice:

1. Run `git log -1 --format="%h"` to get the slice commit's hash. In a worktree run, run it in the worktree right after the slice commit. With no commit (verification-only
   slice), write `**Commit:** — (no code change)`.
2. In this slice's section:
   - Change `**Status:** not started` → `**Status:** ✅ done`
   - Change `**Commit:** —` → `**Commit:** <hash>`
   - Check off each AC that was verified: `- [ ]` → `- [x]`
3. Write the updated file.

Do not modify other slices' sections or the walkthrough checklist.

The worktree return, in this order:

1. When the session entered the worktree at Step 0 (its working directory is the worktree path), call `ExitWorktree` with `action: keep`.
2. Run `git -C <main checkout> branch --show-current`. When it prints anything other than the working branch, or nothing (a detached HEAD), stop. Tell the developer the working branch, the branch the main checkout is on, the worktree path, and the temp branch. Nothing lands, nothing in the main checkout changes, and the worktree and temp branch stay with every commit made on them.
3. Fast-forward the working branch from the temp branch with `git -C <main checkout> merge --ff-only <temp-branch>`. The developer approved this fast-forward when they approved the Step 0 recap that states it. When git refuses, stop. Tell the developer the worktree path, the temp branch, and git's message. Nothing in the main checkout changes, and the worktree and temp branch stay with every commit made on them.
4. After the fast-forward succeeds, remove the worktree with `git -C <main checkout> worktree remove <path>` and delete the temp branch with `git -C <main checkout> branch -d <temp-branch>`.

When the worktree return stops, a story outside the repo gets no plan update.

If a `tracking-config` project memory exists, update this story's row in the live tracker README per the `tracking` skill's workloop checkpoints.

**Step 5 — Walkthrough checklist and PR prep (final slice only)**
If this is the last slice in the plan, after the commit is approved and Step 4 is done:

1. Present the full walkthrough checklist from `docs/stories/<slug>/plan.md` and ask the human to confirm all items. After a worktree run on a tracked story, read `plan.md` as the plan-update commit holds it, with `git -C <main checkout> show <plan-update commit>:<story directory>/plan.md`. When the repo's `CLAUDE.md` states a walkthrough rule, present the sign-off that rule states in place of this checklist and ask the human to sign off on it. That sign-off is the confirmation item 2 waits for. The rule is stated when the `CLAUDE.md` at the root of the repo the story lives in has a workloop overrides entry stating how walkthrough items name their test runs. A global or ambient `CLAUDE.md` does not state it.
2. Once the walkthrough is confirmed, invoke the `branching-model` skill and resolve this repo's `Release` field. State it on one line: `Release: <pull request | skill <name> | direct push> (<declared | detected | default>)`.
3. **`Release: skill <name>`:** ask "Run `/<name>` now?" On a yes, invoke that skill and let it handle the release. The yes is the human's explicit approval for whatever that skill does, including any push. Skip the PR steps. Take the released ref (version or tag) from the skill's output, then from `git tag --points-at HEAD`, and otherwise ask the human.
4. **`Release: pull request`:** before proposing the PR, run the repo's CI checks locally. Read whatever CI config the repo actually uses (e.g. `.github/workflows/`, `.gitlab-ci.yml`, a Jenkinsfile) for its lint, format, and test steps, or ask the human if none is detected. Resolve where they run from the `branching-model` skill's `Pre-PR CI` field. `in place` runs them in the current checkout, after `git status --porcelain` confirms nothing untracked or uncommitted that the tests could depend on; anything listed goes to the human before the checks run. `clean checkout` runs them in a throwaway worktree of the branch at `.claude/worktrees/ci-<branch>`, with dependencies installed from the lockfile, and removes it with `git worktree remove` once the checks finish, pass or fail. If a check fails, treat it like any other slice defect: send it back through coder (TDD) → verifier → human approval → a new commit, rather than patching it inline here. Once CI passes, invoke the `pr-description` skill to propose a PR title and description from the story's artifacts. Invoke the `pr-platform` skill and resolve this repo's PR platform by its rules. State the result on one line: `PR platform: <platform> (<declared | detected>), gh <available | unavailable>`. If it resolves to GitHub with `gh` available, offer to create the PR directly with `gh pr create`; otherwise, present the title and description for the human to paste into their platform.
5. **`Release: direct push`:** run the repo's CI checks locally exactly as item 4 does, with the same `Pre-PR CI` location and the same handling of a failed check. Once they pass, list the unpushed commits (`git log --oneline origin/<trunk>..HEAD`) and tell the human they are ready for them to push. Never push them yourself. When the human says they pushed, the push is the release: run item 6 with the pushed HEAD's short hash as its ref.
6. If a release actually happened or a PR was actually opened, and a `tracking-config` project memory exists:
   - Update this story's row in the live tracker README per the `tracking` skill's workloop checkpoints.
   - If `Activity log: enabled`, append one activity-log entry (see the `activity-log` skill), domain-tagged, noting the release with its ref or the PR opened with its link, and referencing the story.
