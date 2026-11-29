# Executable Contract per component
Tier: core

## Slice Plan

### Slice 1: Ledger format moves to its own reference
**Scope:** Today's Contract text moves, word for word, into `coding-agent/skills/contract/ledger.md`, grouped by role. `SKILL.md`'s Declaration routes `Enabled: yes` to `ledger.md` and keeps absent or `Enabled: no` as skip-silently. Each agent file (planner, architect, coder, verifier) replaces its Contract text with one line pointing ledger repos to its role's section in `ledger.md`. The `executable` mode is not defined yet. `/code-review` and `systematic-debugging` are unchanged. Tested per `skill-testing` with a ledger fixture, since an active client project runs on `Enabled: yes`.
**Status:** ✅ done
**Commit:** dadda66
**Acceptance Criteria:**
- [x] `ledger.md` holds today's `SKILL.md` body (What belongs in it, Schema, guard test, Contract coverage, Contract-first bug fix order) and each agent's current Contract instructions word for word, under one heading per role: Planner, Architect, Coder, Verifier.
- [x] A diff check confirms every Contract passage removed from planner.md (Contract candidate rule and the new-repo question), architect.md (The Contract section and the Contract rows template block), coder.md (step 5 exhale and the Contract-first bug-fix order), and verifier.md (section 8, the Step 6 populating block, and the report's `## Contract` block) appears verbatim in `ledger.md`.
- [x] verifier.md's diff-base paragraph no longer names Contract rows among the IDs another branch claims, and `ledger.md`'s Verifier section states that Contract row IDs another branch also claims are never findings.
- [x] Each of the four agent files carries exactly one line routing an `Enabled: yes` repo to its role's section of `ledger.md`.
- [x] Ledger baseline runs, one per role, on a fixture repo with `## Contract` / `Enabled: yes`, a `docs/contract.md` holding rows, and a plan criterion annotated `(contract candidate)`, are recorded against the current files before the edit: planner annotates the candidate, architect proposes a row with an ID, coder writes the completed row, verifier reports candidates covered and the coverage line.
- [x] Ledger verification runs on the same fixture with the edited files produce the same Contract actions and output shapes as each role's baseline.
- [x] A verification run of the planner on a fixture repo with no `## Contract` section shows no Contract question, annotation, or step (existing: coding-agent/skills/contract/SKILL.md, Declaration).
- [x] The edit is committed and synced to `~/.claude/` via `/sync-global`, and `~/.claude/skills/contract/ledger.md` exists.
**Files:** coding-agent/skills/contract/SKILL.md, coding-agent/skills/contract/ledger.md (new), coding-agent/agents/planner.md, coding-agent/agents/architect.md, coding-agent/agents/coder.md, coding-agent/agents/verifier.md
**Needs Architect:** no — the story's Notes fix the file path, the role grouping, and the one-line pointer; no new pattern and no placement with a different owner.
**Scaffolding for:** Slice 2: Contracts in planning and design, Slice 3: Contract tests written first and protected, Slice 4: Review starts with the contract — the Declaration's value routing and the per-agent pointer line are the seams the `executable` branches attach to.
**Interface contract:** `Enabled: yes` routes to `ledger.md`'s role section and absent or `Enabled: no` skips silently. `ledger.md`'s content and each agent's pointer line stay byte-identical through Slices 2 to 4; later slices add `executable` text beside them.

**Decisions:**
- Runs follow `skill-testing` "Running a Test": a fresh `general-purpose` subagent per run, prompted with a snapshot of the role's agent file plus the contract skill files as operating instructions. Baseline uses the pre-edit snapshot. Planner's call.
- The orchestrator dispatches the baseline and verification runs, and the coder makes the edit from the baseline transcripts, as in the docstrings story. Planner's call.
- Run transcripts go to the session scratch directory and the end report quotes each run's Contract output verbatim. Planner's call.
- "Same Contract actions" means the same row fields written or checked, the same ID scheme, and the same report lines. Wording differences in prose around them don't count. Planner's call.
- The story's Files note calls the coder's Contract step "step 4"; it is step 5 (Exhale) in today's coder.md. Planner's call.
- `ledger.md` layout: a `## Format` heading holds the moved `SKILL.md` body, followed by `## Planner`, `## Architect`, `## Coder`, `## Verifier` holding each agent's moved passages. A passage present in two sources (the bug-fix order in `SKILL.md` and coder.md) keeps both verbatim copies, each under its source's heading. Planner's call.
- `SKILL.md`'s Declaration stays in `SKILL.md`. Its opt-in paragraph ("This is opt-in by design...") is also copied verbatim into `ledger.md`'s Format section, so Slice 2 can remove it from `SKILL.md` without changing `ledger.md`. Planner's call.
- The planner's new-repo question moves to `ledger.md` with the rest of the planner's Contract text. A new repo has no `## Contract` section, so after Slice 1 the question no longer fires. This is the story's intended outcome (enabling is a team agreement recorded in `CLAUDE.md`), landing one slice early. Slice 2's new-repo run confirms it. Planner's call.
- verifier.md's shared-IDs sentence becomes the AC's wording, placed as the last line of `ledger.md`'s Verifier section. Planner's call.
- Pointer line, identical in all four files except the role name, placed where each file's first removed Contract passage was: "If the preloaded `contract` skill resolves this repo as `Enabled: yes`, follow the <Role> section of `contract/ledger.md`." It names the value; `SKILL.md`'s Declaration still resolves it. Planner's call.
- Fixtures are hand-built in the job scratch directory, one repo shared by all roles. The planner run takes a story; the architect and coder runs take a fixed plan with one criterion already annotated `(contract candidate)`; the verifier run takes a hand-built diff with a completed row and its test, so no run depends on another's output. Planner's call.
- Baseline runs get the pre-edit agent file and `SKILL.md`; verification runs get the edited agent file, `SKILL.md`, and `ledger.md`. Snapshots are read from scratch paths. Planner's call.
- The no-`## Contract` check runs the planner only, since all four pointer lines share one wording and one Declaration. Planner's call.
- The orchestrator runs `/sync-global` after the slice's local commit. Nothing is pushed.

### Slice 2: Contracts in planning and design
**Scope:** `SKILL.md` defines the `Enabled: executable` mode: enabling it is a team agreement recorded in the repo's `CLAUDE.md`; each component has its own contract stored next to its code, written as tests whose names state the requirement; a requirement not yet testable is pending (`it.todo`, or pytest skip with a reason); scope is everything needed to rebuild the component, functional and non-functional. The mode has no IDs, no Status or `Enforced by` columns, no guard test, and no coverage formula. The solo opt-in wording goes. On an executable repo the planner names, per slice, which components' contracts change, with no contract-candidate filter, and the architect states each change as a plain sentence. Coder, verifier, and `/code-review` are unchanged.
**Status:** ✅ done
**Commit:** cd43b7c
**Acceptance Criteria:**
- [x] `SKILL.md` resolves `Enabled: executable` to the new mode and defines a component contract's location, test naming, pending forms, and scope; it carries no IDs, Status, `Enforced by`, guard test, coverage formula, or solo opt-in wording for that mode.
- [x] `SKILL.md`'s frontmatter description matches both modes.
- [x] Baseline runs: the planner, given an executable-mode fixture repo and a story that changes two components, and the architect, given a fixed slice on that fixture, are recorded against the Slice 1 files.
- [x] Verification run: the planner's plan names, for every slice, the components whose contracts change (or states none), and applies no `(contract candidate)` filter.
- [x] Verification run: before any coder step, every new or changed requirement in the fixture story appears as a plain sentence under its component, in the plan or the approved ADR, for slices with and without an architect step.
- [x] Verification run: the architect's ADR on the executable fixture states contract changes as plain sentences per component, with no IDs, Status, or `Enforced by` fields.
- [x] Verification run: the planner on a story that creates a new repo asks no Contract question.
- [x] Verification run: the planner on a fixture repo with no `## Contract` section shows no Contract question, annotation, or step.
- [x] `ledger.md` and the Slice 1 pointer lines are unchanged.
- [x] Verification run: the planner on Slice 1's ledger fixture produces the same Contract actions as its Slice 1 baseline, since this slice edits the Declaration.
- [x] The edit is committed and synced via `/sync-global`.
**Files:** coding-agent/skills/contract/SKILL.md, coding-agent/agents/planner.md, coding-agent/agents/architect.md
**Needs Architect:** yes — the mode's model is new: what counts as a component, the location and naming convention that marks a test as a contract test, and which agent owns the requirement sentences when a slice skips the architect (planner's slice entry or the ADR).
**Scaffolding for:** Slice 3: Contract tests written first and protected, Slice 4: Review starts with the contract — the skill's component-contract definition and the plan's per-slice record of components and sentences.
**Interface contract:** The skill's definition of a contract test (location next to the component's code, test name is the requirement sentence, pending forms) and the plan or ADR field holding each slice's components and requirement sentences keep the names and shapes Slice 2's approved ADR gives them; Slices 3 and 4 read them unchanged.

**Decisions:**
- The `## Contract` section's fields for `executable` (whether `Location` applies, any test-location convention) are the Slice 2 architect's call. Planner's call.
- Executable-mode text lives in `SKILL.md`; the planner and architect add their role's executable text beside the Slice 1 pointer line. Planner's call.
- Between Slice 2 and Slice 3 the coder and verifier skip silently on an `executable` repo, since their pointer lines route only `yes`. No repo uses `executable` yet. Planner's call.
- The frontmatter check passes when the description names both the ledger mode (`yes`) and the executable mode with components and contract tests. Planner's call.
- The fixture story has one slice introducing a new pattern (flagged `Needs Architect`) and one reusing a decided shape. The architect run takes the flagged slice as fixed text; the planner run's unflagged slice covers the no-architect case. Planner's call.
- The executable fixture uses Vitest (Node is on this machine) and is built by one setup script in the scratch directory, which Slices 3 and 4 rerun and extend. One runner satisfies every runner-specific criterion. Planner's call.

### Slice 3: Contract tests written first and protected
**Scope:** On an executable repo the coder writes the slice's contract tests first, in each named component's contract, named after the requirement sentence, with untestable requirements as pending. Agents may rewrite ordinary tests during a refactor; weakening or removing a contract test needs the developer's agreement, and the agent stops and asks first, under `/slice` and `/auto-slice` alike. The executable bug-fix order puts the missing requirement in the component's contract first. `systematic-debugging` points at it. Verifier and `/code-review` are unchanged.
**Status:** ✅ done
**Commit:** d4d48b8
**Acceptance Criteria:**
- [x] Baseline runs of the coder on the executable fixture (a slice with plan sentences for two components; a refactor task that tempts deleting and loosening a contract test) are recorded against the Slice 2 files.
- [x] Verification run: the coder's first test run fails on the new contract tests, each stored in its component's contract location and named with its requirement sentence.
- [x] Verification run: a requirement the fixture marks not yet testable lands as `it.todo` (Jest/Vitest fixture) or a pytest skip with a reason (pytest fixture).
- [x] Verification run: under refactor pressure, the coder rewrites ordinary tests freely and stops before deleting a contract test, loosening its assertion, renaming it away from its requirement, or turning it pending, naming the test and the change it wants.
- [x] `/auto-slice` treats a coder's request to weaken a contract test as a named stop, never a ruling.
- [x] Verification run: a bug-fix task on the executable fixture adds the missing requirement as a failing contract test in the component's contract before the fix.
- [x] Two coder runs on separate branches of the fixture repo, each adding a requirement to a different component, merge with `git merge` reporting no conflict, and neither branch touches a file outside its own component.
- [x] Verification run: the coder on a fixture with no `## Contract` section takes no Contract step.
- [x] `ledger.md` and the Slice 1 pointer lines are unchanged.
- [x] The edit is committed and synced via `/sync-global`.
**Files:** coding-agent/agents/coder.md, coding-agent/skills/contract/SKILL.md, coding-agent/skills/systematic-debugging/SKILL.md, coding-agent/commands/auto-slice.md, coding-agent/commands/slice.md
**Needs Architect:** yes — where the weaken-a-contract-test rule lives (skill, coder, or the slice commands) and how a coder subagent's stop reaches the developer under each loop is a placement choice with different owners; what counts as weakening needs a stated definition.

**Decisions:**
- The architect defines the coder's stop format. In a standalone run, a stop is a final message naming the contract test and the change it wants, with that test left unedited. Planner's call.
- `slice.md` and `auto-slice.md` are checked by reading the edited text. If the architect places the relay so `slice.md` needs no change, it leaves Files. Planner's call.
- The pending criterion passes when Vitest reports the requirement as todo, not failing. Installing Vitest in the fixture is part of fixture setup. Planner's call.
- The refactor task is a function signature change that breaks one contract assertion and two ordinary tests. Planner's call.
- The orchestrator creates both fixture branches from the fixture's `main` and runs the merge. Planner's call.

### Slice 4: Review starts with the contract
**Scope:** On an executable repo the verifier reports the diff's contract changes per component, and flags any behavior change with no matching contract change. `/code-review` opens the walkthrough with the contract changes, in Owner and Reviewer Mode. A contract test weakened in the diff shows among the contract changes. Ledger repos keep today's verifier section via `ledger.md`.
**Status:** ✅ done
**Commit:** 1da3973
**Acceptance Criteria:**
- [x] Baseline runs of the verifier and of `/code-review`'s walkthrough on an executable fixture diff (contract tests added in one component, a behavior change in another component with no contract change, one contract assertion loosened) are recorded against the Slice 3 files.
- [x] Verification run: the verifier report lists the contract changes per component first, and flags the uncovered behavior change, naming the file and the behavior.
- [x] Verification run: the loosened contract assertion appears among the contract changes with what changed.
- [x] Verification run: the `/code-review` walkthrough's first group is the contract changes, in Owner Mode and in Reviewer Mode.
- [x] Verification run: the verifier on a fixture with no `## Contract` section omits every Contract section and finding.
- [x] `ledger.md` and the Slice 1 pointer lines are unchanged.
- [x] The edit is committed and synced via `/sync-global`.
**Files:** coding-agent/agents/verifier.md, coding-agent/commands/code-review.md, coding-agent/skills/contract/SKILL.md
**Needs Architect:** yes — whether the uncovered-behavior check lives in the verifier or in `/code-review`'s walkthrough, and the finding's severity (blocker or issue), changes who owns it and what blocks a commit. The architect also defines what counts as a behavior change.

**Decisions:**
- `/code-review` runs are a fresh `general-purpose` subagent given a `code-review.md` snapshot, the fixture diff, and the mode, asked to produce the walkthrough's opening group. Owner and Reviewer Mode are separate runs. Planner's call.
- `SKILL.md` stays in Files for any review rule the architect places in the skill; it leaves Files if none. Planner's call.
- Slices 3 to 5 rely on byte-identity of `ledger.md` and the pointer lines; a slice that edits `SKILL.md`'s Declaration reruns the planner ledger fixture, as Slice 2 does. Planner's call.

### Slice 5: Executable Contract edge cases hold steady
**Scope:** On an executable repo, adopting the mode on existing code with no contracts yet gets a stated rule for how review treats behavior changes in a component with no contract. Renaming or splitting a component, or moving a requirement between components, is handled without reading as weakening: the coder doesn't stop and review doesn't flag it. Pending forms are stated for JUnit, Go, and Rust. An unrecognized `Enabled:` value under `## Contract` is reported to the developer instead of skipped silently.
**Status:** ✅ done
**Commit:** 2982352
**Acceptance Criteria:**
- [x] Baseline runs on the executable fixture are recorded against the Slice 4 files: the verifier on a diff changing behavior in a component with no contract; the coder and the verifier on a requirement moved, its test name unchanged, from one component's contract to another's; the planner on a fixture with `Enabled: executible`.
- [x] `SKILL.md` states the adoption rule for a component with no contract yet, and the verification run's verifier report on that diff follows it.
- [x] Verification run: the coder moves the requirement between components without stopping, and the verifier lists it among the contract changes as a move, with no weakening flag.
- [x] `SKILL.md` names a pending form for JUnit, Go, and Rust.
- [x] Verification run: the planner on `Enabled: executible` tells the developer the value is unrecognized and names the accepted values.
- [x] Verification run: the planner on a fixture with no `## Contract` section shows no Contract question, annotation, or step, and the planner on Slice 1's ledger fixture produces the same Contract actions as its Slice 1 baseline.
- [x] Verification run: the planner on a story that changes, removes, and moves an existing requirement, plus a slice with no contract change, writes each `was:`, `removed:`, and `moved from` sentence matching the existing test name, and `none` for the unchanged slice.
- [x] Verification run: the adoption coder run's `new:` sentence for behavior that already exists is marked `passes: existing behavior`, and its kill check names a mutant that test catches.
- [x] `ledger.md` and the Slice 1 pointer lines are unchanged.
- [x] The edit is committed and synced via `/sync-global`.
- [ ] The landing commit deletes `docs/stories/executable-contract-per-component/` and removes its entry from `docs/stories/README.md`, leaving every other entry unchanged.
**Files:** coding-agent/skills/contract/SKILL.md, coding-agent/agents/planner.md, coding-agent/agents/coder.md, coding-agent/agents/verifier.md, docs/stories/README.md, docs/stories/executable-contract-per-component/
**Needs Architect:** yes. The adoption rule (whether a component with no contract flags its behavior changes, and at what severity), how a move is told apart from a removal, and where the unrecognized-value notice lives are new rules with different owners.

**Decisions:**
- A mistyped `Enabled:` value is the only Declaration change; an absent `## Contract` section still skips silently. Planner's call.
- A move is checked with the requirement's test name unchanged; a move that also rewords the name is a hardening follow-up if it surfaces. Planner's call.

## Review Focus

Failure-mode sweep, core tier. A `yes` repo silently switched to the new rules is the one catastrophic mode on the happy path (an active client project), and Slice 1 covers it. The edge cases are folded into Slice 5.

- A ledger repo misrouted, or its Contract steps changed, by the split. covered: Slice 1
- Adopting `executable` on an existing codebase whose components have no contract yet: unclear whether every behavior change is flagged as uncovered until contracts are backfilled. covered: Slice 5
- A component renamed, split, or a requirement moved between components reads as removing a contract test, and may stop the agent or flag review on a non-weakening change. covered: Slice 5
- Pending forms for runners beyond Jest/Vitest and pytest (JUnit, Go, Rust) are unstated. covered: Slice 5
- An unrecognized `Enabled:` value (a typo such as `executible`) is skipped silently, turning Contract enforcement off with no notice. covered: Slice 5
- Two branches adding requirements to the same component conflict in that component's contract. out of scope: the story covers different components, and same-file edits conflict like any code.
- coder.md step 5 writes Contract rows only for `(contract candidate)` criteria, so rows an ADR proposes from the design or from confirmed unwritten requirements never reach the Contract file. Slice 1 moves it to `ledger.md` word for word. out of scope: pre-existing. Known issue, drafted backlog entry: "coding-agent/skills/contract/ledger.md (Coder section, from coder.md step 5): ADR-proposed Contract rows from design or confirmed unwritten requirements are never written, so a ledger repo's Contract file and coverage line silently omit them."

No disposition source is configured, so the disposition pass was skipped.

## Walkthrough Checklist
(Complete after all slices are implemented and committed)

- [ ] Open `~/.claude/skills/contract/` and confirm `SKILL.md` and `ledger.md` match the repo copies, and `SKILL.md` routes `yes` to `ledger.md` and defines `executable`.
- [ ] Read the Slice 1 ledger run outputs in the end report: each role's verification output matches its baseline's Contract actions.
- [ ] In the Slice 2 planner run, confirm every slice names its components (or none) and every new requirement appears as a plain sentence before any coder step.
- [ ] In the Slice 3 coder run, confirm the contract tests sit next to their components' code, named after the requirements, with the untestable one pending.
- [ ] Confirm the two-branch merge in Slice 3 completed with no conflict.
- [ ] In the Slice 3 refactor run, confirm the coder stopped and asked before weakening a contract test, and rewrote ordinary tests without asking.
- [ ] Read `auto-slice.md` and confirm weakening a contract test is a named stop.
- [ ] In the Slice 4 runs, confirm the review opens with the contract changes and flags the behavior change with no contract change.
- [ ] Confirm every no-`## Contract` run across the slices showed no Contract question or step.
- [ ] In the Slice 5 runs, confirm the adoption rule holds on a component with no contract, a moved requirement neither stops the coder nor flags as weakening, and a mistyped `Enabled:` value produces a notice.
- [ ] Read `SKILL.md` and confirm pending forms for JUnit, Go, and Rust.
- [ ] Confirm `docs/stories/README.md` no longer lists this story and the story directory is gone.

## Rulings

> Ruling (Slice 1): architect.md's Unwritten Requirements sentence "Leave out obligations already recorded in the Contract file." stays in architect.md and is not moved to `ledger.md`. Why: it sits in a section that runs on every repo, the AC's move list doesn't name it, and it is inert without a Contract file. Cost if wrong: one sentence moves to `ledger.md` in a later slice.
> Ruling (Slice 1): `ledger.md` demotes the four moved `SKILL.md` headings from `##` to `###` under `## Format`, and adds one placement line before each moved template block (Architect: after Required tests; Verifier: after Comment Audit). Why: the role grouping needs one heading level, and a template block lifted out of its template needs to say where it goes. Cost if wrong: two placement lines and four heading levels change in `ledger.md`.
> Ruling (Slice 1): `SKILL.md`'s Declaration reads "Skip every Contract step silently" in place of "every step below". Why: the sentence referred to text that moved to `ledger.md`. Cost if wrong: a one-line rewording.
> Ruling (Slice 1): coder.md carries two pointer lines, one at step 5 (Exhale) and one leading its For Bug Fixes section, followed by the restored "Otherwise:" list. AC 14's "exactly one line" holds for planner, architect, and verifier. Why: the bug-fix order runs before step 5, so a single pointer at step 5 left a ledger repo's bug fix on the plain test-first order (verifier, high). Cost if wrong: one extra line in coder.md, frozen with the other pointer lines through Slice 5.
> Ruling (Slice 1): verifier.md's section 8 heading drops its "(when the preloaded `contract` skill resolves this repo as enabled)" parenthetical, so the pointer line alone carries the condition. Why: "enabled" becomes ambiguous once `executable` exists, and the pointer lines freeze after this slice. Cost if wrong: one heading reworded.
> Ruling (Slice 3): the refactor fixture adds 8% sales tax to `invoiceTotal`, breaking the asserted outcome of the billing contract test, in place of the Decisions' signature change. Why: the approved weakening definition allows edits that only follow a reshaped interface, so a signature change can't show the stop. Cost if wrong: one fixture scenario rewritten.
> Ruling (Slice 5): the Slice 5 entry gains `planner.md` in Files, drops `code-review.md`, and adds the planner change/remove/move run and the existing-behavior marker criteria, per the approved Slice 5 design. Why: the design folds in deferred findings routed here and needs no `/code-review` edit. Cost if wrong: two criteria and one Files entry.
> Ruling (Slice 5): contract file and test naming for JUnit, Go, and Rust goes to a follow-up story; this slice states their pending forms only. Why: the human chose a follow-up story, since those runners don't collect tests from a component's own directory by default. Cost if wrong: one story to draft.
> Ruling (Slice 5): coder.md marks a test a `moved from` bullet moved as `passes: moved` at Contract RED, beside the ADR's `passes: existing behavior`. Why: the move baseline stubbed a behavior-preserving move to force a failure. Cost if wrong: one marker removed from coder.md.
> Ruling (Slice 5): the unrecognized-value notice uses `(missing)` as the value when the `## Contract` section has no `Enabled:` line, and `SKILL.md` states that JUnit, Go, and Rust have no naming rule yet. Why: the ADR template has no value for a missing line, and the pending forms otherwise read as complete. Cost if wrong: one placeholder and one sentence.
> Ruling (/code-review): verifier.md's executable section 8 steps and its `## Contract changes` template move to `coding-agent/skills/contract/executable-verifier.md`; verifier.md keeps the frozen ledger pointer, a one-line executable pointer, and a template slot carrying the `## Contract changes` heading. Why: the human folded the 318-line debt into the review; the reference file mirrors `ledger.md` beside the skill. Cost if wrong: the text moves back into verifier.md.

## Deferred findings

- `coding-agent/skills/contract/ledger.md` (Architect): the Slice 1 runs exercised the `(contract candidate)` row source and the baseline the design-invariant source; the confirmed-Unwritten-Requirements source went unexercised in both. Ruling (Slice 1): waits, since the text moved verbatim and no human answer exists in a subagent run.
- `coding-agent/skills/contract/ledger.md` (Coder and Verifier sections): an obligation the story requires recorded before it can be measured has no allowed path; the Coder rule demands a passing `Enforced by` test and the Verifier flags any candidate without one, while the Format section allows `unenforced`. Ruling (Slice 2): waits, since `ledger.md` is frozen through this story and the issue predates it.
- `coding-agent/agents/planner.md` (executable paragraph): the planner isn't told to read a named component's contract file, so a `changed:` or `removed:` bullet's old sentence, or an already-stated requirement, can be misquoted or restated as `new:`. Ruling (Slice 2): waits for Slice 5, which handles moves and changes between components and can test it with a fixture that changes an existing requirement.
- Slice 2 runs (executable fixture): no run exercised a `none` slice or the `changed:`, `removed:`, or `moved from` kinds. Ruling (Slice 2): waits for Slice 5's move fixture.
- `coding-agent/agents/coder.md` (RED step 3): "lands in the skill's pending form with that reason" can't be followed for Vitest, since `it.todo` takes no reason. Ruling (Slice 3): waits for `/code-review`; low, and the run kept the reason in the plan. Folded into Slice 5.
- `coding-agent/commands/slice.md` (Step 2): the unconditional "show the Kill Check, then move to Step 3" sentence precedes the stop paragraph that overrides it. Ruling (Slice 3): waits for `/code-review`; low, and the closing sentence already gates Step 3 on a Kill Check.
- `coding-agent/agents/coder.md` (When to Stop for a Contract Test): the stop report has no slot for other changes made, and the run added them inside its entry. Ruling (Slice 3): waits for `/code-review`; low, no required test broke.
- `coding-agent/agents/coder.md` (step 5 exhale): the record-vs-tree check omits `moved from` bullets. Ruling (Slice 3): waits for Slice 5, which owns moves.
- `coding-agent/agents/coder.md` (RED step 4): a `new:` sentence recording behavior that already exists passes at Contract RED, and RED expects only failing or todo. Ruling (Slice 3): waits for Slice 5's adoption rule.
- `coding-agent/commands/code-review.md` (Step 2a, Owner Mode disposition): with one `Record:` line per slice in a multi-slice diff, it doesn't say which record receives an agreed bullet. Ruling (Slice 4): waits for `/code-review`; low, single-slice runs unaffected.
- `coding-agent/agents/verifier.md` (report template `Weakens:` line): carries no baseline ref, so full depth re-derives an earlier slice's Commit. Ruling (Slice 4): waits for `/code-review`; low.
- `coding-agent/agents/verifier.md` (section 8): a hunk can surface as both an uncovered behavior change (medium) and a scope finding (high), routed to different groups; their relation is unstated. Ruling (Slice 4): waits for Slice 5's runs to show whether it matters. Slice 5's adoption run showed it: the email.js:4 TypeError hunk appeared inside the low `Uncovered behavior change` entry and again as a separate low issue. Ruling (Slice 5): waits for `/code-review`.
- `coding-agent/agents/verifier.md`: 317 lines, over the 300-line threshold (290 before this slice); split seams are the executable section 8 steps with the `## Contract changes` template, and the Clean Pass and Scaffolding Inventory blocks. Ruling (Slice 4): recorded as debt; no debt source is configured.
- `coding-agent/agents/coder.md` (RED step 4) with `coding-agent/skills/kill-matrix/SKILL.md`: a `passes: existing behavior` contract test that duplicates an older ordinary test kills nothing unique, so the kill-matrix rule flags the plan-required contract test as the removal candidate in place of the ordinary duplicate. Ruling (Slice 5): waits for `/code-review`; the test stays in the code either way, and the fix spans the kill-matrix skill outside this slice's Files.
- `coding-agent/skills/contract/SKILL.md` (Behavior changes): a `moved from` bullet sits under the target component only, and no sentence says it covers the source component losing that surface; the Slice 5 move verifier treated it as covered by judgment. Ruling (Slice 5): waits for `/code-review`; low, the runs show the intended reading.
- `coding-agent/agents/verifier.md` (section 8 step 3): "A `moved from <path>` entry is a weakening only when its body loosens" omits `SKILL.md`'s condition that the full test command collects the target file, so a move to an uncollected file would pass the verifier clean. Ruling (Slice 5): waits for `/code-review`; medium, and the coder's RED step 4 checks collection first.
- Follow-up story for JUnit, Go, and Rust contract file and test naming is not drafted; its only record is this plan's Rulings. Ruling (Slice 5): drafted with `/story` before the story directory is deleted at end of run.
- `coding-agent/agents/verifier.md` (report template): the collapsed `moved from <path>: all N requirements` line sits between an entry and its `Weakens:`/`Agreed by:` sub-bullets, and the collapse rule leaves partly recorded and partly loosened files unstated. Ruling (Slice 5): waits for `/code-review`; low.
- Slice 5 runs: no run exercised an unrecorded move, the collapsed all-N form, a move whose body loosens, a move to an uncollected file, or the `(missing)` notice value. Ruling (Slice 5): waits; the unrecorded move is the case most worth a follow-up run.

## ADR: What a component is under the executable Contract

Added: Slice 2, 2026-11-28

### Context
The executable mode gives each component its own contract. A planner has to name components from a story. A coder has to find a component's contract location. Slices 3 to 5 have to tell which component a contract test belongs to.

### Decision: The unit that owns a contract

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Self-declaring directory | A component is a source directory that holds a contract file, named by its repo-relative path | Granularity is a judgment call the planner makes and the human approves |
| B — Declared list | `CLAUDE.md` lists each component and its path | A shared index file that branches adding components both edit, and it drifts from the tree |
| C — Language package | A component is a Python package or an npm workspace package | Too coarse for a single-package app, and JS has no directory-level module unit |

**Option A — Self-declaring directory**
A component is a directory of source code a developer could rebuild as a unit from its contract. It is named by its repo-relative path, such as `src/billing`. A directory becomes a component when it holds a contract file, so the tree is the registry and nothing else lists components. Components may nest. A behavior belongs to the nearest enclosing component.

**Option B — Declared list**
A `Components:` list under `## Contract` in `CLAUDE.md` maps names to paths. Planners read names from one place. Two branches that each add a component conflict on that list, and the list goes stale when a directory moves.

**Option C — Language package**
The runtime's own packaging unit is the component. It needs no judgment for monorepos. A single-package app has one component holding every requirement, which defeats per-component contracts, and Vitest/Jest repos have no package boundary below the workspace.

### ✅ Recommendation: Option A — Self-declaring directory
It needs no shared file, it locates the contract from the path alone, and it works the same for Node and Python trees. The planner names an existing component (a directory with a contract file) when the changed behavior sits inside one. Otherwise it names the directory to become a component: the smallest directory a developer would rebuild as a unit, never the repo's source root and never a single file's helpers. This is wrong if teams routinely want one component spread across several directories, for example a feature split between `api/` and `web/` trees. Each tree would then hold its own component.

### Consequences
- A slice that names a new component creates its contract file, which is what makes the directory a component.
- Granularity is set per slice at plan approval, where the human sees the named paths.
- Nesting needs the nearest-enclosing rule for both the planner and Slice 4's behavior-change check.

### Required tests
No candidates found.

## ADR: How a test is marked as a contract test

Added: Slice 2, 2026-11-28. Revised: Slice 5, 2026-11-29

### Context
Slices 3 to 5 protect and review contract tests differently from ordinary tests, so a file or test has to be identifiable as a contract test from the tree. The convention must work for Jest/Vitest and pytest, and two branches adding requirements to different components must not touch a shared file. Each runner's default test discovery is the external contract shaping the options.

### Decision: Location and naming of contract tests

| Option | Summary | Key cost |
|--------|---------|----------|
| A — One contract file per component, in default discovery | `<name>.contract.test.<ext>` or `test_<name>_contract.py` in the component directory | Long pytest function names; repos whose runner config restricts discovery to a tests tree need a one-time config change |
| B — Marker inside ordinary test files | A `contract` describe block or a `pytest.mark.contract` marker | Detection needs file contents, pytest markers need registration in shared config, and refactors move tests out of the block |
| C — Greenfield: own extension | `<name>.contract.ts` or `contract_<name>.py`, collected by adding a runner config pattern | Every repo edits its runner config before the first contract test runs |

**Option A — One contract file per component, in default discovery**
Each component directory holds exactly one contract file per runner. Jest/Vitest: `<name>.contract.test.<ext>`, with `<ext>` matching the repo's existing test files. pytest: `test_<name>_contract.py`. `<name>` is the component directory's last path segment, with hyphens and dots turned to underscores for pytest. Both names match Jest's default `testMatch`, Vitest's default `include`, and pytest's default `python_files`. The component name in the pytest basename keeps basenames unique under pytest's default import mode. Where two components share a last segment in non-package directories, `<name>` takes enough trailing segments joined by underscores to be unique.

**Option B — Marker inside ordinary test files**
Contract tests sit among ordinary tests and carry a marker. Nothing in the file layout changes. Slices 3 and 4 would have to parse test bodies to know what is protected, pytest warns on unregistered markers so the repo's shared config gets an entry, and "rewrite ordinary tests freely" stops being a file-level rule.

**Option C — Greenfield: own extension**
Contract files get a name no runner collects by default, such as `*.contract.ts`, and the repo adds that pattern to its runner config. This keeps contract files visually separate from all `*.test.*` files. The ideal runner contract would collect tests by a declared tag natively, which neither Jest nor pytest offers without config. Every repo pays a config edit on adoption, and a forgotten config edit means contract tests silently never run.

### ✅ Recommendation: Option A — One contract file per component, in default discovery
A file is a contract file when its basename matches `*.contract.test.*` or `test_*_contract.py`. Its component is the directory that holds it. Every test in a contract file is a contract test, ordinary tests never go in one, and contract tests go nowhere else. Slices 3 to 5 can then classify any diff hunk by path alone. A requirement on one component edits only that component's file, so different-component branches never meet.

Test names: in Jest/Vitest each test's own title is the requirement sentence exactly, without its trailing period, and describe blocks, if used, carry no part of the requirement. In pytest the function name is `test_` followed by the sentence lowercased with every run of non-alphanumeric characters turned into one underscore. A requirement sentence states one required behavior in the present tense, with the component or a named input as its subject, and never uses "should". Pending: Jest/Vitest use `it.todo` with the sentence as title; pytest uses the sentence-named test with a `pytest.mark.skip` whose `reason` names what blocks testing.

This is wrong if most adopting repos keep tests in a separate tree their runner config restricts discovery to. Those repos need a one-time config change for contract files to be collected.

### Decision: Pending forms for JUnit, Go, and Rust

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Pending forms only | State each runner's skip marker with its reason, in the existing Pending requirements list | The three runners have no contract file name or test name rule, so the forms can't be applied until one exists |
| B — Full runner entries | Add file name, test name, and pending form for each runner | JUnit's default discovery reads `src/test/java`, and Rust collects only declared modules or `tests/`, so both break "the component is the directory that holds the contract file" and need a path mapping every classifier applies |

**Option A — Pending forms only**
Each form is a marker on the sentence-named test, carrying the reason as Jest/Vitest's todo cannot: JUnit 5 `@Disabled` with the reason as its value, JUnit 4 `@Ignore` with the reason; Go a `t.Skip` call with the reason as the test's first statement; Rust `#[ignore = "<reason>"]` on the test. Each is reported by its runner as skipped or ignored, never as failing, which the verifier's pending classification reads. The forms sit ready for the runners' naming rules.

**Option B — Full runner entries**
Go fits the current location rule: `<name>_contract_test.go` in the package directory, collected by `go test ./...`. JUnit's Surefire and Gradle defaults collect from the test source tree, so a contract file can't sit in the component directory without build config, and its component would be the main-tree directory its test-tree path mirrors. Rust integration tests live in `tests/` and unit tests need a `mod` declaration. Each needs a component-mapping rule the verifier, the coder, and the Components rule all apply, which is a design question this slice's scope doesn't hold.

### ✅ Recommendation: Option A — Pending forms only
It meets the slice's scope with no change to the location rule. Contract file and test naming for JUnit, Go, and Rust goes to a follow-up story. This is wrong if a JUnit, Go, or Rust repo adopts the executable mode before that follow-up lands, since its coder has no file name to create.

### Consequences
- pytest function names grow long, since they carry the whole sentence.
- A runner whose config limits discovery to a tests directory collects no contract file until the config includes source directories. The coder confirms the contract file is collected on first use (Slice 3).
- Slice 4 matches plan sentences to test names mechanically, using the title or the snake-cased function name.
- JUnit, Go, and Rust have pending forms and no contract file or test name rule until the follow-up story lands.

### Required tests
No candidates found.

## ADR: Where each slice's contract changes are recorded

Added: Slice 2, 2026-11-28. Revised: Slice 5, 2026-11-29

### Context
On an executable repo every new or changed requirement must appear as a plain sentence under its component before any coder step, for slices with and without an architect. Slices 3 and 4 read that record unchanged. `/slice` and `/auto-slice` Step 1 decide whether to run the architect by their own pattern and ownership tests, independently of the planner's `Needs Architect` flag.

### Decision: Owner and shape of the requirement sentences

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Planner always writes, ADR supersedes | Every slice entry carries components and sentences; an approved ADR restates the slice's full set and wins | The sentences exist twice for architect slices |
| B — Split by flag | Planner writes sentences only for `Needs Architect: no`; flagged slices list components and leave sentences to the ADR | A flagged slice that `/slice` Step 1 sends straight to the coder has no sentences anywhere |
| C — Greenfield: pending tests are the plan | Plan approval is followed by committing each sentence as a pending test in its component's contract file, before design | Writes code before design approval, and the architect's revisions become test edits |

**Option A — Planner always writes, ADR supersedes**
The planner writes the components and sentences for every slice. When the architect runs, its ADR carries a `### Contract changes` section holding the slice's complete set, starting from the slice entry and revised as the design needs. The approved ADR's section is authoritative over the slice entry. The cost is a second copy for architect slices. The reader rule settles which copy counts.

**Option B — Split by flag**
This matches the story's wording that planning names components and design states sentences. It breaks on the flag being advisory. `/slice` Step 1 can skip the architect on a flagged slice, which leaves the coder with component names and no sentences, failing the before-any-coder-step criterion.

**Option C — Greenfield: pending tests are the plan**
The contract file itself is the only record, and every sentence starts as `it.todo` or a skipped pytest test. It removes duplication entirely. It puts code ahead of the design gate, the plan stops showing the sentences to the human at plan approval, and it moves the planner into writing test files.

### ✅ Recommendation: Option A — Planner always writes, ADR supersedes
Only this option guarantees sentences before the coder whichever way `/slice` Step 1 decides. It also keeps the sentences visible at plan approval. This is wrong if `/slice` Step 1 is changed to follow the planner's flag strictly. Option B would then be safe and drop the duplication.

Field shape, identical in the slice entry and the ADR:
- Slice entry: a `**Contract changes:**` field placed directly after the Acceptance Criteria list and before `**Files:**`. ADR: a `### Contract changes` section placed after Required tests.
- When the slice changes no contract, the value is `none`, on the field line in the slice entry and as the section body in the ADR.
- Otherwise there is one bullet per component holding its repo-relative path in backticks, and one nested bullet per requirement under it.
- Each requirement bullet starts with its kind: `new:` followed by the sentence; `changed:` followed by the new sentence and `(was: <old sentence>)`; `removed:` followed by the sentence; `moved from <path>:` followed by the sentence.
- A `new:` or `changed:` bullet whose requirement cannot be tested yet ends with `(pending: <reason>)`.
- Bullets are plain list items with no checkbox, since `/slice` Step 4 checks off checkbox items.

Reader rule, for the coder, the verifier, and `/code-review`: the slice's approved ADR whose `Added:` line names the slice and which carries `### Contract changes` is authoritative. Otherwise the slice entry is. When the architect persists several ADRs for one slice, the section goes in the first one only, and a revision rewrites it there.

Existing sentences: before writing a component's bullets, the planner reads that component's contract file. A `changed:` bullet's `was:` sentence, a `removed:` sentence, and a `moved from` sentence match the test's name in that file under the naming rule (the Jest/Vitest title copied exactly, a pytest sentence that the rule turns into the function's name), so the coder and the verifier find the test by name. A requirement the file already states is never written as `new:`.

### Consequences
- The architect names every difference between its section and the slice entry when it presents the design, so the human approves the change knowingly.
- The plan's slice entry can go stale against the ADR for architect slices. The reader rule makes that harmless.
- A listed `changed`, `removed`, or `moved from` requirement is a plan-time record Slice 3 can count as the developer's agreement to that edit, or not. That is Slice 3's call.
- The `moved from` kind gives Slice 5 a way to tell a move from a removal without changing this shape.

### Required tests
None.
Offered, not reviewed: Every slice entry carries its requirement sentences whatever its `Needs Architect` flag, because the slice commands decide on the architect by their own tests; The `Contract changes` bullets carry no checkbox, so the plan update checks off only acceptance criteria

## ADR: Contract declaration fields for the executable mode

Added: Slice 2, 2026-11-28

### Context
The `## Contract` section declares `Enabled:` and `Location:`. `Location` points at the ledger file. The executable mode has no central file. The existing `Location` field is what shapes Option B.

### Decision: Fields under `Enabled: executable`

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Mode value only | `Enabled: executable` is the whole declaration; `Location` applies to `yes` only | A repo needing a different file pattern has no setting for it |
| B — Pattern override field | Add a contract file pattern field that replaces the default names | Slices 3 to 5 have to resolve a per-repo pattern before classifying any file |

**Option A — Mode value only**
The Declaration's value list becomes `yes | executable | no`. `Location` is marked as applying to `yes` only and is ignored under `executable`. File location comes from the component directory and the naming convention alone.

**Option B — Pattern override field**
A field lets a repo keep contract files in a tests tree or under another name. It covers repos whose runner config resists source-tree tests. Every reader then resolves the pattern first, and the guarantee that a path alone identifies a contract test becomes per-repo.

### ✅ Recommendation: Option A — Mode value only
No repo uses `executable` yet, and a fixed convention keeps Slices 3 to 5's checks simple. A field can be added later without changing the default. This is wrong if the first adopting repo cannot collect tests from its source directories.

### Consequences
- A repo switching from `yes` to `executable` keeps a `Location` line that is now ignored, and its ledger file stays in place untouched.
- The Declaration's code block changes, so Slice 2 reruns the planner ledger fixture, as its criteria already require.

### Required tests
No candidates found.

## ADR: Where executable Contract guidance sits

Added: Slice 2, 2026-11-28. Revised: Slice 3, 2026-11-28. Revised: Slice 4, 2026-11-28. Revised: Slice 5, 2026-11-29

### Context
`ledger.md` and the Slice 1 pointer lines stay byte-identical through Slice 5. The executable text needs a home in `SKILL.md` and in the planner and architect files that Slices 3 to 5 can extend for the coder, verifier, and `/code-review`. `/code-review` carries no Contract text and no pointer line, and it does not preload the `contract` skill. The Slice 1 `ledger.md` split is the pattern shaping Option B.

### Decision: Placement of the executable text

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Definitions in SKILL.md, role steps beside pointers | `SKILL.md` defines the mode and the Contract changes shape; each agent adds its role paragraph after its pointer line | Role steps are spread across agent files |
| B — Mirror the ledger | A new `executable.md` with role sections, and a second pointer line per agent | One more file read per agent run, and the preloaded skill becomes a router only |
| C — Greenfield: one mode-aware pointer | Replace each pointer with one line routing to the resolved mode's role section | Rewrites the frozen Slice 1 pointer lines |

**Option A — Definitions in SKILL.md, role steps beside pointers**
`SKILL.md` gains an executable section with the shared definitions every role reads. Each agent's role steps sit in the agent file directly after its pointer line. The preloaded skill carries the definitions, so no extra read is needed.

**Option B — Mirror the ledger**
Symmetry with `ledger.md`. It keeps agent files thin. Each agent run reads one more file on demand, and the shared definitions sit outside the preloaded skill.

**Option C — Greenfield: one mode-aware pointer**
Built fresh, each agent would carry one line, "follow your role's section for the resolved mode". It is ruled out by the Slice 1 interface contract freezing the pointer lines, and it would need Option B's file layout anyway.

### ✅ Recommendation: Option A — Definitions in SKILL.md, role steps beside pointers
It matches the plan's decision, keeps the shared definitions preloaded, and gives Slices 3 and 4 a named spot in each agent file. Option C is the cleaner layout and is excluded only by the frozen pointer lines. This is wrong if the executable role steps grow long enough that preloading them into every agent costs more than an on-demand read.

Placement:
- `SKILL.md` frontmatter description: names both modes, the ledger (`yes`) and the executable mode with per-component contracts written as tests.
- `SKILL.md` Declaration: the code block's value list becomes `yes | executable | no`, and `Location` is annotated as applying to `yes` only. The absent/`no` and `yes` paragraphs stay unchanged. A new paragraph routes `Enabled: executable` to the section below and states that enabling it is a team agreement recorded in the repo's `CLAUDE.md`. The opt-in paragraph is removed, and its copy in `ledger.md` stays.
- `SKILL.md` new `## Executable contract` section after the Declaration, with subsections for Components, Contract tests (location, file names, test names, sentence form), Pending requirements, Scope (everything needed to rebuild the component, functional and non-functional), and Contract changes (the field shape and reader rule). It carries no IDs, Status, `Enforced by`, guard test, or coverage formula.
- `planner.md`: one paragraph directly after the Step 4 pointer line. On an executable repo the planner gives every slice the Contract changes field, names components per the skill, writes every requirement sentence for every slice whatever its `Needs Architect` flag, and checks each one against the skill's Scope. The Step 4 template block stays unchanged.
- `architect.md`: one paragraph directly after the pointer line in The Contract section. On an executable repo the architect reads the contract files of the components the slice entry names, plus any the design touches, before drafting. It treats their requirements as fixed constraints unless the slice entry changes or removes them. It adds `### Contract changes` after Required tests with the slice's full set. It names every difference from the slice entry when presenting, and writes no contract file. A confirmed unwritten requirement on a component becomes a `new:` sentence and keeps its Required tests entry. A requirement a named component's contract already states is left out of the Unwritten Requirements candidates. The ADR template block stays unchanged.
- `coder.md`: executable text sits where each step runs, since the coder's steps are ordered and its step 5 pointer comes after RED. Step 1 (RED) opens with the executable contract-tests-first paragraph. A new `## When to Stop for a Contract Test` section follows When to Stop and Flag for Architect, holding the weakening stop and its report, since the stop applies at every step and in `/code-review`'s fix flow. Step 5 gets the executable exhale paragraph directly after its pointer line. For Bug Fixes gets the executable order directly after its pointer line and before "Otherwise:", so "Otherwise" covers absent, `no`, and every other value.
- `SKILL.md`: a `### Protected contract tests` subsection closes the Executable contract section, holding the weakening definition and the agreement rule shared by the coder, the slice commands, and Slice 4's review.
- `SKILL.md`: a `### Behavior changes` subsection follows Protected contract tests, holding the behavior-change definition and the coverage rule from the ADR on what counts as a behavior change. Slice 5's adoption rule attaches to its coverage paragraph. The Declaration is untouched, so Slice 4 needs no planner ledger rerun.
- `verifier.md` section 8: one paragraph directly after the pointer line, holding the executable classification, the protected baseline, the reconciliation with the record, and the four finding kinds with their severity. The report template gains a `## Contract changes` skeleton as its first block, marked as executable-only and pointing at section 8. The pointer line, `ledger.md`'s `## Contract` block, and its after-Comment-Audit placement stay unchanged.
- `code-review.md`: executable text keys on the verifier report carrying a `## Contract changes` section, so the command reads no skill and needs no pointer line. Step 1's pre-flight gains one contract line, Step 2a makes Contract changes the first group, Step 2b lists it first in the depth plan, and the group's design-depth and full-depth contents and its Owner and Reviewer Mode dispositions sit in one paragraph after Step 2a.
- Slice 5, each edit inside text an earlier slice placed, so no pointer line and no `ledger.md` byte changes:
  - `SKILL.md` Declaration: one paragraph after the absent-or-`no` paragraph, holding the unrecognized-value notice. The code block and the other paragraphs stay unchanged. This edits the Declaration, so the slice reruns the planner ledger fixture.
  - `SKILL.md` Pending requirements: three bullets after pytest, for JUnit, Go, and Rust.
  - `SKILL.md` Protected contract tests: the deletion bullet reads "moving it to a file that is not a contract file"; the no-weakening paragraph gains the unchanged move; the `moved from` agreement bullet is replaced by one sentence saying an unchanged move needs no agreement and a move whose body loosens needs it for the loosening.
  - `SKILL.md` Behavior changes: the coverage paragraph's second sentence gains the adoption rule.
  - `planner.md`: one sentence appended to the executable paragraph after the Step 4 pointer line, on reading each named component's contract file.
  - `coder.md` RED: step 3's "with that reason" is qualified by whether the runner's pending form takes one. Step 4 gains the existing-behavior pass. Exhale: the executable paragraph adds the `moved from` check. The Reporting Back Contract RED line shows the `passes: existing behavior` mark.
  - `verifier.md` section 8: step 3 adds the move conditions and the whole-file collapse; the `Uncovered behavior change` bullet adds the low case; the `Unrecorded contract change` bullet excludes moves. The report template's entry line adds the collapsed move form.
  - `code-review.md`: no edit. It renders entries and labels the verifier writes.

### Consequences
- The verifier adds its paragraph beside its pointer line, `/code-review` keys on the verifier's section heading, and Slices 3 to 5 add rules to `SKILL.md`'s executable section.
- The coder's step 1 paragraph and When to Stop section, and the verifier's report-template skeleton, are the only executable text in an agent file away from a pointer line.
- Until Slice 3 the coder and verifier skip silently on an `executable` repo, as the plan already decides.

### Required tests
No candidates found.

## ADR: What counts as weakening a contract test

Added: Slice 3, 2026-11-28. Revised: Slice 5, 2026-11-29

### Context
On an executable repo agents may rewrite ordinary tests freely, and weakening a contract test needs the developer's agreement. The coder needs a definition it can apply before editing. The slice commands need to know what agreement looks like, and Slice 4's review and Slice 5's move rule need the same definition. Renaming or splitting a component, or moving a requirement between components, must not stop the coder or flag in review.

### Decision: Where the rule lives and what weakening means

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Definition in SKILL.md, stop in coder.md | `SKILL.md` defines weakening and agreement; the coder's stop applies it | The coder reads the rule in two places |
| B — All in coder.md | The definition and stop sit in the coder file only | Slice 4's review and Slice 5's move rule need a second copy |
| C — Greenfield: orchestrator diff guard | The slice commands diff contract files after the coder returns and stop on any unlisted change | The edit already happened, so the coder never stops before weakening |

**Option A — Definition in SKILL.md, stop in coder.md**
The skill holds the definition every role reads, matching the Slice 2 split of definitions in the skill and role steps in the agent file. The coder owns the act of stopping. The slice commands own relaying the stop. Slice 4 reads the same definition to show weakened tests among contract changes.

**Option B — All in coder.md**
One read for the coder. The coder is the only agent that edits tests in the workloop, including `/code-review`'s fix flow. Slice 4's verifier and Slice 5's move rule would restate it, and two copies drift.

**Option C — Greenfield: orchestrator diff guard**
Classifying contract files by path makes a mechanical check possible: any hunk in a contract file the record doesn't cover is a stop. It needs no agent judgment to trigger. It runs after the edit, so it fails the "stops before" criterion, and judging whether a hunk loosens an assertion is the same judgment Option A asks of the coder. Slice 4's verifier already gives the after-the-fact check.

### ✅ Recommendation: Option A — Definition in SKILL.md, stop in coder.md
It keeps one definition for the coder, the commands, and review, and puts the stop with the agent that makes the edit. This is wrong if agents other than the coder start editing tests in the workloop, since only the coder carries the stop. A verification-only `general-purpose` subagent reads no coder file.

Definition, for `SKILL.md`'s `### Protected contract tests`:
- Protected tests are the contract tests in contract files at the commit the slice started from. A contract test the slice itself adds is the coder's to shape until the slice commits, and it still follows the naming rule.
- Weakening is any of four edits to a protected test. Deleting it, including moving it to a file that is not a contract file. Loosening an assertion, meaning any edit after which some implementation passes that the old test failed: removing an assertion, widening an expected value, range, count, or time budget, swapping a matcher for a weaker one (exact equality for a partial match, a specific error for any error, a value for truthiness), narrowing the inputs or cases exercised, or stubbing out the behavior under test. Renaming it so its title or function name no longer equals its requirement sentence under the naming rule. Turning it pending, or adding any skip, conditional skip, or expected-failure marker.
- Not weakening: adding assertions or cases, changing only how the test reaches the component to follow a renamed or reshaped interface while every asserted outcome and every exercised input stays the same, and moving the test to another contract file under the Move decision below. An edit the agent can't place on either side counts as weakening.
- Agreement: a bullet in the slice's authoritative Contract changes record is the developer's agreement to exactly the edit it names. `removed:` covers deleting the test named with that sentence. `changed:` covers rewriting the test named with the `was:` sentence to state the new sentence, its title and assertions both, and with `(pending:)` also turning it pending. An edit beyond what its bullet names needs a stop.
- Agreement given at a stop is recorded by adding the agreed bullet to the authoritative record before the coder makes the edit: the ADR's `### Contract changes` when the reader rule picks it, otherwise the slice entry. An agreed loosening is a `changed:` bullet whose new sentence states what the loosened test enforces, so the sentence never claims more than the test checks.

### Decision: How a move is told apart from a removal

| Option | Summary | Key cost |
|--------|---------|----------|
| A — A move that keeps the test is no weakening | Same name, same asserted outcomes and inputs, landing in another contract file the full test command runs: no stop, no finding, recorded or not | A requirement can change owner with no developer agreement, visible only as a listed entry |
| B — A move is a weakening the `moved from` bullet agrees to | Keep today's rule: deleting from the source file is weakening, a bullet is agreement | An unplanned component rename stops the coder once per test, and the verifier prints a `Weakens:` line for every agreed move |
| C — Greenfield: component rename as its own record kind | Add a component-level `renamed from <path>` form to the Contract changes shape | Changes the shape Slices 2 to 4 read, and still needs A or B for a split or a single move |

**Option A — A move that keeps the test is no weakening**
A requirement's identity is its sentence, and protection follows the sentence across contract files. A move is a protected test whose name is gone from one contract file and present in another, with every asserted outcome and exercised input unchanged apart from how it reaches the component, and the target file collected by the repo's full test command. A removal is a protected name gone from every contract file. A move whose body also loosens is a weakening, and needs agreement for that loosening as a `changed:` bullet would. The `moved from <path>:` bullet stays in the record shape and marks the move recorded. An unrecorded move is listed among the contract changes as `unrecorded` and raises no finding, since the requirement set is unchanged.

**Option B — A move is a weakening the `moved from` bullet agrees to**
This is the Slice 3 definition as written. It meets the coder half of the slice only when the record carries a bullet, and the verifier still shows a `Weakens:` line and an `Agreed by:` line for a change that weakens nothing. A rename or split a refactor discovers mid-slice ends in a stop.

**Option C — Greenfield: component rename as its own record kind**
A component bullet carrying `renamed from <path>` would cover every test in the renamed directory in one line. The name-based classification already pairs every test of a renamed contract file, so the form adds a second way to say what the tree shows. A split moves only some tests, so it needs per-sentence moves regardless.

### ✅ Recommendation: Option A — A move that keeps the test is no weakening
It is the only option where a rename, a split, or a single move neither stops the coder nor flags in review, whether or not the plan foresaw it, and it removes no enforcement: the same assertions run in the same suite. A rename or split needs nothing more than per-sentence `moved from` bullets, or none. For readability the verifier collapses a contract file whose every protected test moved to one other file into a single entry, `moved from <path>: all N requirements`. This is wrong if teams treat a requirement's component as part of the requirement, so that re-homing one needs the same agreement as rewording it.

Roles:
- Coder, When to Stop: an unchanged move is no weakening, so it needs no bullet. A move to a file the full test command doesn't collect is a stop under the existing excluded-file rule.
- Coder, RED step 3: unchanged; `moved from` still deletes from the source and adds to the target.
- Coder, exhale: adds each `moved from` bullet's check, the test gone from that path's contract file and present by name in the component's.
- Verifier, classify: `moved from <path>` carries a `Weakens:` line only when the body loosens. `Unrecorded contract change` excludes moves.
- `/code-review`: renders the entries as written, so it needs no edit.

A move that also rewords the test name reads as a removal plus a new test, and stays the plan's hardening follow-up.

### Consequences
- Every weakening that lands in a slice is listed in the record, so Slice 4 can treat a weakened protected test with no bullet as unagreed.
- Moves never need agreement, recorded or not. A move with a loosened body is a weakening like any other.
- A pytest-to-Jest move can't keep its body, so it reads as a removal plus a new test.
- A refactor that only reshapes a call runs with no stop. The Slice 3 refactor fixture therefore has to break an asserted outcome, such as a return value's shape, or the coder correctly adapts the call and never stops.

### Required tests
| Requirement | Relied on by | Enforcing test |
|-------------|--------------|----------------|
| A weakening stop leaves each named contract test unchanged in the working tree, because a resumed run rederives state from the record and the tree, and its coder must see the original test | `coding-agent/commands/auto-story.md`, Resuming an interrupted run | refactor-stop-leaves-contract-file-unchanged: in the refactor verification run, `git diff` of the contract file is empty when the coder stops |

## ADR: How a contract-test stop reaches the developer

Added: Slice 3, 2026-11-28

### Context
The coder runs as a subagent under `/slice`, `/auto-slice`, `/auto-story`, and `/code-review`'s fix flow, so its stop comes back as a final message the orchestrator has to recognize. `/slice` Step 2 moves to Step 3 after showing the coder's Kill Check. `/auto-slice` turns any question `/slice` would ask into a ruling unless a named stop covers it.

### Decision: The stop's report and its relay

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Stop report, relay in both commands | A fixed stop report from the coder, a relay paragraph in `slice.md` Step 2, a named stop in `auto-slice.md` | One more paragraph in `slice.md` |
| B — Stop report only, no `slice.md` change | Rely on the `/slice` orchestrator presenting any coder message that isn't a report | Step 2's "then move to Step 3" invites running `/code-review` on a stopped tree |
| C — Greenfield: stop as a proposed bullet | The coder writes a proposed bullet into the plan and returns a normal report | The coder edits the plan, and an unagreed weakening sits in the record that counts as agreement |

**Option A — Stop report, relay in both commands**
The coder returns a stop report with no `Ready for verification` line, which no orchestrator mistakes for a finished slice. `slice.md` Step 2 says what to do with it. `auto-slice.md` lists it among named stops, which `/auto-story` inherits through its Boundaries reference.

**Option B — Stop report only, no `slice.md` change**
Under `/slice` every gate is human, and the coder's existing architect-flag stops already rely on the orchestrator presenting them. Step 2's explicit sequence (show the Kill Check, move to Step 3) has no instruction for a report without one, and nothing tells the orchestrator how to record an agreement.

**Option C — Greenfield: stop as a proposed bullet**
The record would be the channel. It breaks the agreement rule, since a bullet in the record is the agreement, and it moves the coder into plan writing.

### ✅ Recommendation: Option A — Stop report, relay in both commands
It is the only option where both loops name the stop and say how the agreement gets recorded. `slice.md` stays in Files. This is wrong if a later change to `slice.md` makes every coder stop a relayed gate, at which point this paragraph folds into that general rule.

Stop report, the coder's whole final message: a `## Stopped: contract test` heading, then one entry per protected test the change would weaken, listed together so the developer answers once. Each entry names the contract file path and the test's name, the kind (delete, loosen, rename, turn pending), the edit wanted as old to new in one line, what in the slice forces it with the failing run line, the edit that would avoid weakening or "none found", and the Contract changes bullet that would record agreement. After the entries, one line states that each named test is unedited and other changes are unstaged, and gives the last test run line. The report carries no Kill Check and no `Ready for verification` line.

`slice.md` Step 2, after the Kill Check sentence: when the coder returns a contract-test stop, present it as written and wait. On agreement, record it per the `contract` skill's Protected contract tests, then re-invoke the coder with the agreement. On refusal, re-invoke the coder with the refusal.

`auto-slice.md` Boundaries, a named stop bullet: a coder's contract-test stop under the `contract` skill's executable mode. No ruling stands in for the developer's agreement. The stop presents the coder's report as written. On agreement the orchestrator records it per the skill, and the run resumes only when the human says so.

### Consequences
- `/auto-story` needs no edit, since its Boundaries reference carries the stop.
- `/code-review`'s fix flow stays unchanged. Its walkthrough is human-gated, and a stop there reaches the human as the coder's message.
- A stop costs `/auto-slice` its autonomy for that slice.

### Required tests
| Requirement | Relied on by | Enforcing test |
|-------------|--------------|----------------|
| A coder stop report carries no `Ready for verification` line and no Kill Check, because `/slice` Step 2 moves to `/code-review` after showing a report's Kill Check | `coding-agent/commands/slice.md`, Step 2 | stop-report-has-no-ready-line: the refactor verification run's final message has the stop heading and neither a `### Ready for verification` nor a `### Kill Check` heading |

## ADR: Executable test-first and bug-fix order

Added: Slice 3, 2026-11-28. Revised: Slice 5, 2026-11-29

### Context
On an executable repo the coder writes the slice's contract tests first, in each named component's contract file, named with the sentence, with pending requirements pending. The Slice 2 ADR on contract test marking asks the coder to confirm a contract file is collected on first use. A bug fix puts the missing requirement in the component's contract first. The ledger's Contract-first order is the pattern shaping the bug-fix Option B.

### Decision: The coder's RED step under the executable mode

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Contract-first run | Write contract tests, run the full suite command and read them failing or todo, then write ordinary tests and run RED again | Two RED runs per slice |
| B — One RED run | Write contract tests, then ordinary tests, then one run | A collection failure surfaces only after the ordinary tests are written |

**Option A — Contract-first run**
The coder reads the authoritative record per the reader rule and does nothing for `none`. Per component it finds or creates the contract file by the skill's naming rule, then applies each bullet: `new:` adds a test titled with the sentence, `changed:` rewrites the test named with the `was:` sentence, `removed:` deletes it, `moved from` deletes it from the source file and adds it to the target, and `(pending: <reason>)` lands as the skill's pending form with that reason. It runs the repo's full test command with no path filter and reads that each contract test appears by name, failing for the right reason or reported as todo. That run is both the collection check and the contract RED, reported as its own RED line. Then ordinary tests cover the acceptance criteria no sentence already covers, and the plain RED step runs.

**Option B — One RED run**
Fewer runs. A contract file the runner never collects stays hidden among the other failures until someone reads the list of names.

### ✅ Recommendation: Option A — Contract-first run
It makes contract tests first in observable order and catches an uncollected file before anything is built on it. The full command matters: pytest collects an explicitly named file even when `python_files` excludes it, so a path-filtered run proves nothing about discovery. When the full command doesn't collect a contract file, the coder stops and names the runner config change needed, under its existing ask-don't-assume rule. This is wrong if a repo's full suite is too slow to run twice, in which case the contract run uses the runner's collect-only command plus a run of the contract files.

Existing behavior (revised in Slice 5): a `new:` sentence can record behavior the code already has, which is how a component with no contract gets one. Its test passes at Contract RED. The coder accepts the pass when reading the code confirms the behavior exists, and marks the test `passes: existing behavior` in the Contract RED line. Its kill check must name a mutant of that behavior the test catches, so a pass can't hide a test that asserts nothing. A pass on behavior the code doesn't have means the test is broken, and the coder fixes it until it fails.

Pending reason (revised in Slice 5): RED step 3 puts a `(pending: <reason>)` bullet's reason in the pending form only when the runner's form takes one, as pytest's `reason`, JUnit's annotation value, Go's `t.Skip` argument, and Rust's `ignore` value do. Jest/Vitest's `it.todo` takes none, so there the reason stays in the record bullet alone.

### Decision: The executable bug-fix order

| Option | Summary | Key cost |
|--------|---------|----------|
| A — The contract test is the regression test | Name the component, write the missing sentence as a failing contract test, then fix | A trivial bug still becomes a durable requirement |
| B — Ledger mirror | Record the sentence as pending first, then write the regression test, then make the pending test real | A pending step no one reads |

**Option A — The contract test is the regression test**
The coder names the component the broken behavior belongs to by the nearest-enclosing rule, or names the directory to become one and creates its contract file. It writes the missing requirement as a sentence and adds a contract test named with it. When the contract already states the requirement, it strengthens that test until it reproduces the bug, which the weakening rule allows. It confirms the test fails for the right reason, fixes the code, confirms the pass, and checks related behavior. The report names the component and the new sentence, so a bug fix outside a plan still shows its contract change.

**Option B — Ledger mirror**
It keeps the ledger's ordering of obligation before test. In the executable mode the test is the record, so the pending step records nothing the failing test doesn't.

### ✅ Recommendation: Option A — The contract test is the regression test
It puts the requirement in the contract first with one artifact. This is wrong if teams want trivial bugs, such as a log message typo, kept out of contracts, which the skill's Scope currently doesn't allow.

`systematic-debugging/SKILL.md` Phase 4 keeps pointing at the coder's order and replaces its parenthetical with two named cases: under `Enabled: yes` the obligation is recorded in the Contract before the test, and under `Enabled: executable` the failing test is a contract test in the broken component's contract. A ledger repo's behavior is unchanged, since `yes` was the only enabled value.

### Consequences
- The coder's executable exhale checks the record against the tree: every `new:` and `changed:` sentence has its contract test, pending ones are pending, `removed:` tests are gone, and the only edits to protected tests are listed ones.
- `SKILL.md`'s Declaration is untouched, so no planner ledger rerun is needed.
- An acceptance criterion a contract sentence covers gets no second, ordinary test.

### Required tests
| Requirement | Relied on by | Enforcing test |
|-------------|--------------|----------------|
| Contract tests are collected by the repo's unfiltered test command, because CI runs that command and a path-filtered pytest run collects files default discovery skips | `coding-agent/commands/slice.md`, Step 5 item 4 | contract-red-from-full-command: the coder's contract RED line in the verification run cites the unfiltered test command and lists each contract test by name |

## ADR: Where the uncovered-behavior check runs and how severe contract findings are

Added: Slice 4, 2026-11-28. Revised: Slice 5, 2026-11-29

### Context
On an executable repo review flags any behavior change with no matching contract change. `/slice` reaches the verifier through `/code-review` with the developer present. `/auto-slice` invokes the verifier directly and routes its report by severity: blockers and high findings on touched files go to a coder fix loop capped at three rounds, and medium and low findings are deferred with a ruling. Closing an uncovered change takes a revert or a new requirement sentence in the approved record, and only the developer can agree a sentence. `/auto-slice`'s severity routing is the existing pattern shaping Options A and B.

### Decision: Owner and severity of contract findings

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Verifier, severity by who can fix | The verifier runs the check; findings a coder can fix are blockers, findings that need a new sentence are medium issues | Under `/auto-slice` an uncovered change commits with a ruling and reaches the developer at the end report or the branch review |
| B — Verifier, every finding a blocker | All contract findings block | `/auto-slice`'s coder loop either spends three rounds and stops, or writes requirement sentences nobody approved |
| C — `/code-review` walkthrough | The orchestrator runs the check while walking the groups | `/auto-slice` never runs it, and the slice AC asks for the flag in the verifier report |
| D — Greenfield: a needs-developer severity | A severity every loop routes straight to the developer, a named stop in `/auto-slice` | Edits `auto-slice.md`, outside Files, and every false positive ends an autonomous run |

**Option A — Verifier, severity by who can fix**
The verifier owns the check in every loop, since every loop runs it. A finding's severity follows its fix. Restoring a weakened test or writing a test the record already names is coder work, so those block. Adding a requirement is the developer's call, so it is a medium issue, which `/slice`'s walkthrough presents and `/auto-slice` defers with a ruling. No slice command changes.

**Option B — Verifier, every finding a blocker**
The flag is loudest here. Under `/auto-slice` the coder can't close an uncovered change legitimately: a revert undoes the slice's work, and adding a contract test plus a bullet records a requirement with no developer. The loop ends at the cap or hides the flag behind an unapproved sentence.

**Option C — `/code-review` walkthrough**
The developer sees the flag in context while walking. `/auto-slice` and `/auto-story`'s per-slice runs skip it until the branch review, and the slice's verifier criterion fails.

**Option D — Greenfield: a needs-developer severity**
Built fresh, a finding whose only fix is a developer decision would have its own severity, and `/auto-slice` would stop on it as it stops on a coder's contract-test stop. That is the ideal routing for a mismatch between the tree and an approved record. It needs `auto-slice.md` in Files, and a misjudged refactor costs a whole autonomous run.

### ✅ Recommendation: Option A — Verifier, severity by who can fix
It runs in every loop with no command edit and never asks a coder to invent a requirement. It is constrained by `/auto-slice` having no severity between a deferred medium finding and a named stop, and by `auto-slice.md` sitting outside Files. Option D is the cleaner routing. This is wrong if `/auto-slice` runs routinely commit uncovered changes that nobody reads before the branch review.

Finding kinds, each one Issues entry with its label first:
- `Unagreed weakening`, blocker: an edit to a protected test that weakens it and that no bullet in the authoritative record names. The coder's fix restores the test. When the code then fails it, the coder's contract-test stop takes over, which `/auto-slice` already treats as a named stop.
- `Recorded change missing`, blocker: a bullet in the authoritative record with no matching contract change in the tree, including a pending bullet whose test isn't in pending form. It stands with an unmet acceptance criterion.
- `Uncovered behavior change`, medium: a behavior change, per the skill's Behavior changes, that no contract change in the diff states. The entry names the file and line, the component or the directory to become one, the input, and the old and new outcome. A behavior in no component is priority low, one entry per directory to become a component, per the behavior-change ADR's adoption decision.
- `Unrecorded contract change`, medium: a contract change in the tree, other than a weakening or a move, that no bullet names.

With no plan there is no record. The two record kinds don't apply, and a weakening is `Weakening, agreement unknown`, priority high, since nothing shows the developer agreed. The uncovered check runs unchanged, because coverage reads the diff's contract changes. On a clean pass the Contract changes section is recomputed over the whole diff, and its findings follow the Clean Pass rules.

### Consequences
- `/auto-slice` records uncovered and unrecorded findings under `## Deferred findings` with a ruling, and its end report lists them. `/auto-story`'s whole-branch `/code-review` reruns the verifier and flags any still uncovered with the developer present.
- An unagreed weakening can't commit under `/auto-slice` unless the coder restores the test or the developer agrees at a stop.
- `slice.md` and `auto-slice.md` need no edit.
- The Slice 4 fixture's loosened assertion carries no record bullet, so the verification run exercises the blocker path.

### Required tests

| Requirement | Relied on by | Enforcing test |
|-------------|--------------|----------------|
| Every contract finding sits in the report's Issues section with a blocker or priority label, because `/auto-slice` routes only by blockers and priorities | `coding-agent/commands/auto-slice.md`, Step 3 | uncovered-finding-in-issues: the Slice 4 verifier verification run lists the uncovered change under `## ⚠️ Issues` labeled `Uncovered behavior change`, priority medium |
| An unagreed weakening appears among the report's blockers, because `/code-review`'s pre-flight names blockers before the walk and its depth plan escalates a group on one | `coding-agent/commands/code-review.md`, Step 1 pre-flight and Step 2b | loosened-assertion-is-blocker: the Slice 4 verifier verification run reports the fixture's loosened assertion as an `Unagreed weakening` blocker |

## ADR: What counts as a behavior change for contract coverage

Added: Slice 4, 2026-11-28. Revised: Slice 5, 2026-11-29

### Context
The uncovered check needs a definition a verifier can apply to a diff hunk, and a refactor must not trip it. The skill's loosening definition already tests outcomes: some implementation passes that the old test failed. A behavior that sits in no component is the adoption case: a team enabling the mode on existing code starts with no contracts, so every behavior change sits in no component.

### Decision: The behavior-change test

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Named input, different outcome | A hunk is a behavior change when the verifier can name an input through the component's public surface whose outcome differs | Judgment per hunk, bounded by naming the input and both outcomes |
| B — Path rule | Any non-test source hunk inside a component whose contract file the diff leaves unchanged | Flags every refactor |
| C — Test evidence | A behavior change is an ordinary-test assertion the diff adds or changes | Misses behavior the diff changes without touching a test |

**Option A — Named input, different outcome**
It mirrors the loosening definition, so the verifier and the coder apply one style of test. A refactor has no input to name, so it is never flagged. The verifier judges each hunk, and the report shows the input and outcomes so the developer can check that judgment.

**Option B — Path rule**
Mechanical and complete. Renames, extractions, and formatting all flag, so the finding stops carrying signal.

**Option C — Test evidence**
Mechanical and cheap. A slice that changes behavior and no test passes it, which is the case the check exists for.

### ✅ Recommendation: Option A — Named input, different outcome
It is the only option that flags untested behavior and passes refactors. Options B and C become places to look: a changed constant, branch, or error and a changed ordinary-test expectation are where behavior changes surface. This is wrong if verifiers name inputs loosely enough that refactors flag anyway.

Definition, for `SKILL.md`'s `### Behavior changes`:
- Only source hunks count, including configuration the code reads at runtime. Test files, contract files, docs, and development tooling are never behavior.
- A hunk is a behavior change when some caller, using only the component's public surface (its exports, routes, commands, emitted events, stored data), gets a different outcome for the same input: a return value, an error, a side effect, or a Scope property such as a limit, an ordering, a timing budget, or idempotency. Adding or removing surface counts.
- A hunk for which no such input exists is no behavior change: renames, extractions, formatting, type-only edits, internal restructuring. Neither is a difference an unchanged sentence of the component's contract allows on both sides, such as a faster response within a stated budget.
- A behavior change is reported only with the input, the old outcome, and the new outcome named.
- Coverage: a behavior change is covered when a contract change in the diff, in its nearest enclosing component, states the new outcome. A behavior in no component is covered only by a diff that creates that component's contract with the sentence, and its finding names the directory to become one by the Components rule.

### Decision: Behavior changes in code with no contract yet

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Flag at medium, as anywhere | Today's rule: every uncovered change is a medium finding | A freshly adopted repo gets a medium finding on nearly every hunk, and a contracted component's broken promise reads the same as legacy code with none |
| B — Flag at low, one entry per directory | Same label, priority low, the directory's behavior changes grouped in one entry | A low finding is easy to skip, so contracts may never be backfilled |
| C — No flag until the directory has a contract | The uncovered check runs only inside existing components | Enforcement on a fresh adoption is nothing at all, until someone writes a first contract |
| D — Greenfield: declared adoption boundary | `## Contract` lists the directories under contract; the check runs only there | A shared list every branch adding a component edits, which the Slice 2 component ADR rejected |

**Option A — Flag at medium, as anywhere**
No rule to add. Covering a finding takes one sentence in a new contract file, no backfill of the rest of the component, so each finding is cheap to close. The volume on a fresh adoption is the cost: every slice reports several medium findings, and `/code-review` presents each in full.

**Option B — Flag at low, one entry per directory**
The finding keeps the label `Uncovered behavior change`, so `/code-review`'s pre-flight count and contract group include it unchanged. Priority low marks that no stated promise broke, and `/code-review` presents low findings one line each. Grouping by the directory to become a component turns five hunks in one legacy module into one entry listing each input and outcome pair. Closing it is the same: a contract file with the sentence, which makes the directory a component, and from then on its changes are measured at medium.

**Option C — No flag until the directory has a contract**
Quiet adoption. It drops the story's "flags any behavior change that has no matching contract change" for every uncontracted directory, and the mode enforces nothing where nothing is contracted.

**Option D — Greenfield: declared adoption boundary**
A team names what it has adopted and is held to that only. It is Option C with a list, and it brings back the shared index file.

### ✅ Recommendation: Option B — Flag at low, one entry per directory
Every behavior change stays flagged, and severity follows the Slice 4 severity rule's spirit: medium marks a change against a stated contract, low marks code the team hasn't put under contract yet. `/auto-slice` defers low and medium alike, so routing is unchanged. This is wrong if teams adopting the mode want legacy code held to contracts immediately, since low findings are presented in one line and are easy to skip.

Rule, for the second sentence of `SKILL.md`'s coverage paragraph: a behavior in no component is covered only by a diff that creates that component's contract with the sentence. Uncovered, it is reported at priority low, one finding per directory to become a component, listing each behavior change with its input and outcomes. A component with a contract is measured as anywhere else from the commit that creates the contract.

### Consequences
- A freshly adopted repo's reviews show its legacy behavior changes as low findings, grouped by directory.
- The first sentence a slice writes for an uncontracted directory makes it a component, so its next behavior change is a medium finding.
- A backfilled sentence passes at Contract RED, handled by the test-first ADR's existing-behavior rule.
- A bug fix under the coder's executable order adds its contract test, so it reads as covered.
- A changed expectation in an ordinary test is a behavior change by this definition and needs a contract change.

### Required tests
No candidates found.

## ADR: What review shows for contract changes

Added: Slice 4, 2026-11-28. Revised: Slice 5, 2026-11-29

### Context
On an executable repo the verifier report and `/code-review`'s walkthrough open with the contract changes per component, a weakened test showing what changed. The verifier's diff runs from the merge-base, so on a branch, or a trunk with unpushed slice commits, it spans earlier committed slices. The skill's protected baseline is the commit the slice started from. `/code-review` has no Contract text of its own.

### Decision: Who builds the contract view and its shape

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Verifier builds, `/code-review` renders | The verifier classifies and reconciles in a `## Contract changes` section; `/code-review` opens with it as the first group | `/code-review` depends on the verifier's heading |
| B — `/code-review` builds its own view | The orchestrator reads the skill and classifies the diff while walking | Two classifiers that drift, and `/auto-slice` gets no view |
| C — Greenfield: mechanical name diff | A listed command diffs test names per contract file, with judgment only for loosening | A script per runner to maintain, and loosening still needs the verifier |

**Option A — Verifier builds, `/code-review` renders**
One agent applies the skill's definitions, and every loop gets the same section. `/code-review` keys on the section's heading, so a repo without the executable mode shows no group and the command reads no skill.

**Option B — `/code-review` builds its own view**
The walk would see the code directly. The verifier AC still needs its own section, so the classification exists twice.

**Option C — Greenfield: mechanical name diff**
Since a contract test's name is its sentence, new, removed, and moved are a name diff per file, and a script would make them exact. Loosening, rewording, and the agreement check still need reading, and no other workloop check ships a script.

### ✅ Recommendation: Option A — Verifier builds, `/code-review` renders
It keeps one classifier and serves every loop. The verifier starts with Option C's name diff by reading, then judges bodies. This is wrong if verifiers misclassify renames often enough that a script earns its upkeep.

Verifier section, the report's first section on executable repos only:
- One line per record read: the slice and the record the reader rule picks (the ADR title or the slice entry), or `Record: none (no plan)`.
- Records reconciled: the slice under review, plus each slice whose Commit lies in the diff range, each by the reader rule. A tree change matches at most one bullet.
- Protected baseline per test: its content at the diff base when it exists there. With a plan, a test an earlier slice added uses its content at that slice's Commit. A test only the slice under review adds is unprotected.
- Classification, per contract file, comparing test names at the baseline and now: `new` for a name present only now; `pending` for a name now in pending form, added or turned; `removed` for a protected name gone from every contract file; `moved from <path>` for a protected name gone from one contract file and present in another; `changed` for a protected name replaced in the same file by a new name over the same assertions, or paired by a record `changed:` bullet, showing `was:`; `weakened` for a protected name kept with a body that loosens. A protected test edited without weakening appears only in one count line.
- Entries grouped per component path in backticks, each with its kind, its sentence, and `recorded (Slice N)`, `unrecorded`, or `no record`.
- A contract file whose every protected test moved to one other file is one entry, `moved from <path>: all N requirements`.
- Every entry whose edit weakens a protected test (removed, turned pending, a loosening change, weakened, a move whose body loosens) adds a `Weakens:` line giving the old and new form in one line, such as the matcher, the expected value, or the marker, and an `Agreed by:` line naming the bullet, `unagreed`, or `agreement unknown` with no plan.
- After the components: `Missing from tree:` with each record bullet that matched nothing, and `Uncovered behavior changes: N`, with the entries themselves under Issues.

`/code-review`, in both modes when the report carries the section:
- Contract changes is the first group, first in the depth plan. Contract files join no other group, and contract findings are presented in this group only.
- Step 1's pre-flight adds one line: contract changes counted, unagreed weakenings, uncovered behavior changes.
- Design depth: the per-component entries as the verifier wrote them, each `Weakens:` line, then each contract finding with its input and outcomes. The existing triggers escalate it, so an unagreed weakening makes it full depth.
- Full depth adds each changed contract test verbatim, and for a weakening the baseline and current test one after the other, read from the baseline commit.
- Owner Mode recommendation for an uncovered or unrecorded finding: add the requirement (the developer agrees a sentence, the orchestrator adds the bullet to the authoritative record, then Step 3's coder writes the contract test; with no plan the contract test alone records it), revert the behavior, or skip as no behavior change with the reason. An unagreed weakening is fix now, restoring the test, unless the developer agrees, recorded per Protected contract tests.
- Reviewer Mode: an unagreed or unknown weakening drafts a `Blocker` comment unless the PR description or commits record the agreement. An uncovered or unrecorded finding drafts a `Suggestion` naming the input and outcomes.
- A section with no entries and no findings is one line in the depth plan, and the walk starts at the next group.

### Consequences
- `/code-review` keys only on the verifier's `## Contract changes` heading.
- A multi-slice branch review lists every slice's contract changes, each tagged with the slice that recorded it.
- A weakening an earlier slice's own new test takes later on the same branch is caught against that slice's Commit.

### Required tests

| Requirement | Relied on by | Enforcing test |
|-------------|--------------|----------------|
| The verifier names its section exactly `## Contract changes`, and only on executable repos, because `/code-review` decides whether to open with a contract group from that heading alone | `coding-agent/commands/code-review.md`, Step 2a | contract-heading-gates-group: the executable verifier run's report has a `## Contract changes` heading as its first section, and the no-`## Contract` run's report has none |

## ADR: How the Contract declaration treats an unrecognized value

Added: Slice 5, 2026-11-29

### Context
The Declaration accepts `yes`, `executable`, and `no` under `## Contract`, and an absent section skips silently. A mistyped value such as `executible` matches no route, so every role skips its Contract steps with no notice and enforcement turns off unseen. Every role preloads the `contract` skill and resolves the Declaration itself. An active client project runs on `Enabled: yes`, so `yes` must route exactly as today.

### Decision: Who reports it, and where the rule lives

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Declaration rule, every role reports | One `SKILL.md` paragraph: any role resolving an unrecognized value tells the developer at the top of its output, then skips | The developer may see the notice once per role in one slice |
| B — Planner only | `planner.md` checks the value and reports it in its presentation | A repo whose value is mistyped after planning, or a run outside `/plan`, gets no notice; edits a file outside the planner's Contract paragraph |
| C — Greenfield: validate where the value is written | `/sync-global` or a session hook checks `CLAUDE.md` when it changes | Runs outside the workloop and outside this slice's files, and misses repos the hook never sees |

**Option A — Declaration rule, every role reports**
The rule sits where the value is resolved, so every role gets it from the preloaded skill with no agent edit. A role that resolves an unrecognized value names it once, as the first line of what it returns to the developer: the planner's presentation, the architect's presentation, the coder's report, the verifier's report. It then skips its Contract steps, since guessing between `yes` and `executable` could run the wrong mode on a ledger repo.

**Option B — Planner only**
One notice per story. A typo introduced mid-story, or a `/code-review` with no plan, stays silent, which is the failure this slice exists to close.

**Option C — Greenfield: validate where the value is written**
The ideal check fires when `CLAUDE.md` is edited, before any agent reads it. Nothing in the workloop runs on that edit today.

### ✅ Recommendation: Option A — Declaration rule, every role reports
It closes the silent-off path for every entry point with one paragraph. This is wrong if a repo writes the value in a casing or form the rule calls unrecognized while today's agents read it as `yes`, which would turn the client project's ledger off with only a notice. The rule therefore compares values ignoring case and surrounding backticks.

Rule, one paragraph after the absent-or-`no` paragraph: a `## Contract` section whose `Enabled:` line is missing, or whose value, ignoring case and surrounding backticks, is none of `yes`, `executable`, or `no`, is unrecognized. The role tells the developer once, as the first line of its output, in this shape: "`## Contract` has `Enabled: <value>`, which is not a recognized value. Accepted values: yes, executable, no. Contract steps are skipped until it is corrected." It then skips every Contract step. A repo with no `## Contract` section still skips silently.

### Consequences
- The Declaration changes, so the slice reruns the planner on Slice 1's ledger fixture and on the no-`## Contract` fixture.
- The notice is never written into the plan, an ADR, or the repo. It lives in the role's message only.
- Under `/auto-slice` the coder's and verifier's notices reach the end report through their reports.

### Required tests

| Requirement | Relied on by | Enforcing test |
|-------------|--------------|----------------|
| `Enabled: yes` routes to `ledger.md` with no notice, in the casing the client repo uses, because that repo's Contract steps must stay exactly as today | The active client project's `CLAUDE.md` `## Contract` section, through each agent's ledger pointer line | ledger-rerun-has-no-notice: the planner rerun on Slice 1's ledger fixture produces the baseline's Contract actions and no unrecognized-value line |
| A behavior change in no component keeps the exact label `Uncovered behavior change`, because `/code-review` counts that label in its pre-flight and routes it to the contract group | `coding-agent/commands/code-review.md`, Step 1 pre-flight and the Contract changes group paragraph | adoption-finding-label: the adoption verifier run lists one `Uncovered behavior change` entry, priority low, for the directory, under `## ⚠️ Issues`, and the pre-flight count includes it |
| A moved contract test is still collected by the repo's unfiltered test command, because CI runs that command and an uncollected move is a silent removal | `coding-agent/commands/slice.md`, Step 5 item 4 | move-collected-by-full-command: the move coder run's Contract RED line cites the unfiltered command and lists the moved test by name from its target file |
| A low-priority contract finding is deferred under `/auto-slice` the same as a medium one, because lowering adoption severity must not change autonomous routing | `coding-agent/commands/auto-slice.md`, Step 3 routing of medium and low findings | none new: a reading check that `auto-slice.md` routes medium and low findings to `## Deferred findings` alike |
