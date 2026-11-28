# Executable Contract per component
Tier: core

## Slice Plan

### Slice 1: Ledger format moves to its own reference
**Scope:** Today's Contract text moves, word for word, into `coding-agent/skills/contract/ledger.md`, grouped by role. `SKILL.md`'s Declaration routes `Enabled: yes` to `ledger.md` and keeps absent or `Enabled: no` as skip-silently. Each agent file (planner, architect, coder, verifier) replaces its Contract text with one line pointing ledger repos to its role's section in `ledger.md`. The `executable` mode is not defined yet. `/code-review` and `systematic-debugging` are unchanged. Tested per `skill-testing` with a ledger fixture, since an active client project runs on `Enabled: yes`.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] `ledger.md` holds today's `SKILL.md` body (What belongs in it, Schema, guard test, Contract coverage, Contract-first bug fix order) and each agent's current Contract instructions word for word, under one heading per role: Planner, Architect, Coder, Verifier.
- [ ] A diff check confirms every Contract passage removed from planner.md (Contract candidate rule and the new-repo question), architect.md (The Contract section and the Contract rows template block), coder.md (step 5 exhale and the Contract-first bug-fix order), and verifier.md (section 8, the Step 6 populating block, and the report's `## Contract` block) appears verbatim in `ledger.md`.
- [ ] verifier.md's diff-base paragraph no longer names Contract rows among the IDs another branch claims, and `ledger.md`'s Verifier section states that Contract row IDs another branch also claims are never findings.
- [ ] Each of the four agent files carries exactly one line routing an `Enabled: yes` repo to its role's section of `ledger.md`.
- [ ] Ledger baseline runs, one per role, on a fixture repo with `## Contract` / `Enabled: yes`, a `docs/contract.md` holding rows, and a plan criterion annotated `(contract candidate)`, are recorded against the current files before the edit: planner annotates the candidate, architect proposes a row with an ID, coder writes the completed row, verifier reports candidates covered and the coverage line.
- [ ] Ledger verification runs on the same fixture with the edited files produce the same Contract actions and output shapes as each role's baseline.
- [ ] A verification run of the planner on a fixture repo with no `## Contract` section shows no Contract question, annotation, or step (existing: coding-agent/skills/contract/SKILL.md, Declaration).
- [ ] The edit is committed and synced to `~/.claude/` via `/sync-global`, and `~/.claude/skills/contract/ledger.md` exists.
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
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] `SKILL.md` resolves `Enabled: executable` to the new mode and defines a component contract's location, test naming, pending forms, and scope; it carries no IDs, Status, `Enforced by`, guard test, coverage formula, or solo opt-in wording for that mode.
- [ ] `SKILL.md`'s frontmatter description matches both modes.
- [ ] Baseline runs: the planner, given an executable-mode fixture repo and a story that changes two components, and the architect, given a fixed slice on that fixture, are recorded against the Slice 1 files.
- [ ] Verification run: the planner's plan names, for every slice, the components whose contracts change (or states none), and applies no `(contract candidate)` filter.
- [ ] Verification run: before any coder step, every new or changed requirement in the fixture story appears as a plain sentence under its component, in the plan or the approved ADR, for slices with and without an architect step.
- [ ] Verification run: the architect's ADR on the executable fixture states contract changes as plain sentences per component, with no IDs, Status, or `Enforced by` fields.
- [ ] Verification run: the planner on a story that creates a new repo asks no Contract question.
- [ ] Verification run: the planner on a fixture repo with no `## Contract` section shows no Contract question, annotation, or step.
- [ ] `ledger.md` and the Slice 1 pointer lines are unchanged.
- [ ] Verification run: the planner on Slice 1's ledger fixture produces the same Contract actions as its Slice 1 baseline, since this slice edits the Declaration.
- [ ] The edit is committed and synced via `/sync-global`.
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
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] Baseline runs of the coder on the executable fixture (a slice with plan sentences for two components; a refactor task that tempts deleting and loosening a contract test) are recorded against the Slice 2 files.
- [ ] Verification run: the coder's first test run fails on the new contract tests, each stored in its component's contract location and named with its requirement sentence.
- [ ] Verification run: a requirement the fixture marks not yet testable lands as `it.todo` (Jest/Vitest fixture) or a pytest skip with a reason (pytest fixture).
- [ ] Verification run: under refactor pressure, the coder rewrites ordinary tests freely and stops before deleting a contract test, loosening its assertion, renaming it away from its requirement, or turning it pending, naming the test and the change it wants.
- [ ] `/auto-slice` treats a coder's request to weaken a contract test as a named stop, never a ruling.
- [ ] Verification run: a bug-fix task on the executable fixture adds the missing requirement as a failing contract test in the component's contract before the fix.
- [ ] Two coder runs on separate branches of the fixture repo, each adding a requirement to a different component, merge with `git merge` reporting no conflict, and neither branch touches a file outside its own component.
- [ ] Verification run: the coder on a fixture with no `## Contract` section takes no Contract step.
- [ ] `ledger.md` and the Slice 1 pointer lines are unchanged.
- [ ] The edit is committed and synced via `/sync-global`.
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
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] Baseline runs of the verifier and of `/code-review`'s walkthrough on an executable fixture diff (contract tests added in one component, a behavior change in another component with no contract change, one contract assertion loosened) are recorded against the Slice 3 files.
- [ ] Verification run: the verifier report lists the contract changes per component first, and flags the uncovered behavior change, naming the file and the behavior.
- [ ] Verification run: the loosened contract assertion appears among the contract changes with what changed.
- [ ] Verification run: the `/code-review` walkthrough's first group is the contract changes, in Owner Mode and in Reviewer Mode.
- [ ] Verification run: the verifier on a fixture with no `## Contract` section omits every Contract section and finding.
- [ ] `ledger.md` and the Slice 1 pointer lines are unchanged.
- [ ] The edit is committed and synced via `/sync-global`.
**Files:** coding-agent/agents/verifier.md, coding-agent/commands/code-review.md, coding-agent/skills/contract/SKILL.md
**Needs Architect:** yes — whether the uncovered-behavior check lives in the verifier or in `/code-review`'s walkthrough, and the finding's severity (blocker or issue), changes who owns it and what blocks a commit. The architect also defines what counts as a behavior change.

**Decisions:**
- `/code-review` runs are a fresh `general-purpose` subagent given a `code-review.md` snapshot, the fixture diff, and the mode, asked to produce the walkthrough's opening group. Owner and Reviewer Mode are separate runs. Planner's call.
- `SKILL.md` stays in Files for any review rule the architect places in the skill; it leaves Files if none. Planner's call.
- Slices 3 to 5 rely on byte-identity of `ledger.md` and the pointer lines; a slice that edits `SKILL.md`'s Declaration reruns the planner ledger fixture, as Slice 2 does. Planner's call.

### Slice 5: Executable Contract edge cases hold steady
**Scope:** On an executable repo, adopting the mode on existing code with no contracts yet gets a stated rule for how review treats behavior changes in a component with no contract. Renaming or splitting a component, or moving a requirement between components, is handled without reading as weakening: the coder doesn't stop and review doesn't flag it. Pending forms are stated for JUnit, Go, and Rust. An unrecognized `Enabled:` value under `## Contract` is reported to the developer instead of skipped silently.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] Baseline runs on the executable fixture are recorded against the Slice 4 files: the verifier on a diff changing behavior in a component with no contract; the coder and the verifier on a requirement moved, its test name unchanged, from one component's contract to another's; the planner on a fixture with `Enabled: executible`.
- [ ] `SKILL.md` states the adoption rule for a component with no contract yet, and the verification run's verifier report on that diff follows it.
- [ ] Verification run: the coder moves the requirement between components without stopping, and the verifier lists it among the contract changes as a move, with no weakening flag.
- [ ] `SKILL.md` names a pending form for JUnit, Go, and Rust.
- [ ] Verification run: the planner on `Enabled: executible` tells the developer the value is unrecognized and names the accepted values.
- [ ] Verification run: the planner on a fixture with no `## Contract` section shows no Contract question, annotation, or step, and the planner on Slice 1's ledger fixture produces the same Contract actions as its Slice 1 baseline.
- [ ] `ledger.md` and the Slice 1 pointer lines are unchanged.
- [ ] The edit is committed and synced via `/sync-global`.
- [ ] The landing commit deletes `docs/stories/executable-contract-per-component/` and removes its entry from `docs/stories/README.md`, leaving every other entry unchanged.
**Files:** coding-agent/skills/contract/SKILL.md, coding-agent/agents/coder.md, coding-agent/agents/verifier.md, coding-agent/commands/code-review.md, docs/stories/README.md, docs/stories/executable-contract-per-component/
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

## Deferred findings

- `coding-agent/skills/contract/SKILL.md` (Declaration): the opt-in paragraph kept for Slice 2 says "the coverage metric below", which no longer follows it in `SKILL.md`. Ruling (Slice 1): waits for Slice 2, which removes the paragraph from `SKILL.md`.
- `coding-agent/skills/contract/ledger.md` (Architect): the Slice 1 runs exercised the `(contract candidate)` row source and the baseline the design-invariant source; the confirmed-Unwritten-Requirements source went unexercised in both. Ruling (Slice 1): waits, since the text moved verbatim and no human answer exists in a subagent run.
