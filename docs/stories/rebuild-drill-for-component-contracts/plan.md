# Rebuild drill for component contracts
Tier: core

## Slice Plan

### Slice 1: Drill reports what a rebuild got wrong or missed
**Scope:** A new command, `/rebuild-drill <component path>`, rebuilds one component of an `Enabled: executable` repo in a scratch copy, scores the rebuild against the original, and reports each gap. The developer's checkout, branch, and uncommitted work stay as they were. Gaps carry no proposed requirement yet (Slice 2). The README's Commands table gains the command's row. No agent, skill, or other command changes. Tested per `skill-testing` on a fixture repo.
**Status:** ✅ done
**Commit:** 7053a6b
**Acceptance Criteria:**
- [x] `coding-agent/commands/rebuild-drill.md` exists, and the command takes one argument, the component's repo-relative path.
- [x] The command runs only when the developer invokes it, and is never invoked by a model on its own.
- [x] A fixture repo on `Enabled: executable` (Vitest) holds one component with a contract file and ordinary tests, plus a caller with its own ordinary test. It plants one behavior only an ordinary public-surface test exercises, one case only the caller's test exercises, one ordinary test that reaches into the component's internals, and one test that already fails at the fixture's HEAD. The component imports a sibling module outside it, and its contract file and one ordinary test import a test helper inside it.
- [x] Baseline run, recorded before the command file exists: a fresh subagent given the story's "What needs to happen" bullets as its only instructions runs a drill on the fixture component. Its transcript and the fixture checkout's state before and after are captured.
- [x] The rebuild reads only the repo's contract files, its own component's and every other component's, the test-support files its contract file imports, and the repo's durable design records. Every other file stays in the scratch copy for scoring, unread by the rebuild.
- [x] Verification run: the rebuild's tool-call transcript shows no read of a file outside its inputs (contract files, the test-support files its contract file imports, and design records), through the scratch copy, the developer's checkout, or git history.
- [x] The rebuild runs its component's contract tests and must pass them before scoring starts. When it cannot, the report says the rebuild could not satisfy the contract, names the failing contract tests or the contract file's load error when it fails to load, and lists no gaps.
- [x] A gap is a behavior change at the component's public surface, as `coding-agent/skills/contract/SKILL.md` Behavior changes defines it: for an input a repo test supplies, the rebuild's actual outcome differs from the original's actual outcome. Inputs come from three kinds of test: callers' contract tests, ordinary tests that reach the component only through its public surface, and ordinary tests that reach into its internals. A difference found only through the third kind is no gap, and the report lists those tests by name as set aside.
- [x] The report states that the drill finds only differences some repo test's input reaches.
- [x] Verification run: the report lists each gap with the test that supplied its input, the input, the original outcome, and the rebuilt outcome. Both planted behaviors appear as gaps when the rebuild misses them, and the transcript shows each planted behavior's outcome on both sides.
- [x] Verification run: the internals test appears in the set-aside list and in no gap.
- [x] Verification run: the test already failing at the fixture's HEAD appears in no gap.
- [x] Verification run: the report names the commit the drill ran against and the contract files and design records the rebuild read.
- [x] The drill rebuilds and scores the component as committed at HEAD. When the component has uncommitted changes, the report says they were left out of the drill.
- [x] Verification run, started with an uncommitted edit to a file in the drilled component: afterwards the fixture checkout's current branch, HEAD, `git status --porcelain` output (untracked files included), the edited file's SHA-256, `git branch --list`, `git worktree list`, and `git stash list` all match their pre-run values.
- [x] The README's Commands table lists `/rebuild-drill` with a one-line description.
- [ ] The edit is committed and synced via `/sync-global`, and `~/.claude/commands/rebuild-drill.md` exists once the human approves its promotion.
**Files:** coding-agent/commands/rebuild-drill.md (new), README.md, docs/stories/rebuild-drill-for-component-contracts/fixture-setup.sh (new)
**Needs Architect:** yes. It is the first command that rebuilds code in a scratch copy and must keep an agent away from the original. How the scratch copy is made and where it lives (a worktree inside the repo, a copy outside it, with or without git history), how unread files are kept from the rebuild and restored for scoring, which agent rebuilds, how both sides' actual outcomes are captured for one input, how the drill classifies a test as public-surface or internals and shows its evidence, and how the drill confirms its cleanup are new decisions.
**Scaffolding for:** Slice 2: Each gap proposes a requirement. The gap entry and the report layout are the seam Slice 2 extends.
**Interface contract:** Each gap entry names the test that supplied its input, the input, the original outcome, and the rebuilt outcome, in the report section Slice 1's approved ADR defines. Slice 2 adds a proposed requirement to each entry and changes none of these fields.

**Decisions:**
- The fixture is hand-built by one setup script, reused by Slice 2. Vitest, since Node is on this machine. Planner's call.
- A drill run is a fresh `general-purpose` subagent given the command file as its operating instructions, the fixture path, and the component path, per `skill-testing` "Running a Test". The orchestrator dispatches the baseline and verification runs. The coder writes the command from the approved ADR's Proposed text. Planner's call.
- For a new command, the baseline is the story's own bullets as instructions, since no prior guidance exists. Planner's call.
- The planted behaviors are chosen so the contract's sentences give no hint of them, for example a default value and an empty-input case. A rebuild that implements one anyway is recorded, and the criterion passes on the transcript showing that test's result. Planner's call.
- The pre-run and post-run checkout values are captured by the orchestrator, outside the drill run. Planner's call.
- Terms the command uses come from `coding-agent/skills/contract/SKILL.md`, Executable contract: a component is a directory holding a contract file, a contract file matches `*.contract.test.*` or `test_*_contract.py`, and the mode is the repo `CLAUDE.md`'s `## Contract` section with `Enabled: executable`. The component's source files are the ones Step 3, item 2 of the command sorts as source.
- Durable design records are the ADRs in the repo's declared durable ADR location (`docs/adr/` unless its `CLAUDE.md` names another, per `architect.md` Persisting ADRs). The fixture holds one ADR there. Planner's call.
- The repo's normal test command is the one its `CLAUDE.md` names, else the package manifest's test script, else the drill asks. The fixture's is `npm test`. Planner's call.
- Inputs come from the whole repo's suite, as tracked at the drilled commit, run on both sides. Test files the rebuild writes supply no inputs. A test is identified by file path plus its full title. Planner's call.
- When a rebuilt module fails to load, each public-surface input in the affected file is a gap with the load error as its rebuilt outcome, and the report groups them under the file. Planner's call.
- A gap's input is the setup and arguments the test exercises. Its original and rebuilt outcomes are the actual return value, error, or side effect each side produced for that input, whatever the test asserted. Planner's call.
- The caller's test is an ordinary test, so unread by the rebuild. The already-failing test is an ordinary test in the drilled component. Planner's call.
- The architect's ADR, appended to this `plan.md` with a `### Proposed text` section per `architect.md`, defines the report layout. A drill-run subagent can dispatch its own rebuild agent, and that agent's transcript is saved beside the drill run's, so the read criterion is checked from both. Planner's call.
- The fixture setup script is `docs/stories/rebuild-drill-for-component-contracts/fixture-setup.sh`, tracked while the story is in flight and deleted with the directory. It installs Vitest with `npm install` over the network and commits the lockfile into the fixture. How the scratch copy gets dependencies is the architect's decision. Planner's call.
- The orchestrator copies the story's "What needs to happen" bullets into the baseline prompt. Planner's call.
- Every run starts from a fresh fixture built by the setup script, with the orchestrator's uncommitted edit in place: one appended comment line in a source file of the drilled component. The baseline captures the same checkout values as the verification run. One verification run covers every Slice 1 verification criterion. Planner's call.
- A planted behavior the rebuild implements anyway is noted in the test record. When the rebuild implements both, the run is repeated once on a fresh fixture. Planner's call.
- Manual-only invocation is `disable-model-invocation: true` in the command's frontmatter, as in `system-audit.md`.
- The README row goes after `/system-audit`, in the table's existing `Command | What it does` columns, its text taken from the approved ADR. Planner's call.
- The commit-and-sync criterion is checked by the session after `/code-review` commits, outside the verifier's run. Planner's call.

### Slice 2: Each gap proposes a requirement
**Scope:** Each gap in the drill's report carries one proposed requirement for the drilled component. The developer accepts or rejects each proposal, and the drill hands back the accepted ones without writing to the developer's checkout. The story directory is deleted in the landing commit.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] Baseline run: the Slice 1 command on the Slice 1 fixture, with its report recorded.
- [ ] Verification run: each gap carries one proposed requirement for the drilled component, written as a requirement sentence (existing: coding-agent/skills/contract/SKILL.md, Contract tests) with its kind, `new:`, or `changed:` with `(was: <sentence>)` when the gap contradicts a sentence the contract already states (existing: coding-agent/skills/contract/SKILL.md, Contract changes).
- [ ] Verification run: no `new:` proposal restates a requirement the component's contract file already holds.
- [ ] Verification run with a reply accepting one proposal and rejecting another: the drill hands back exactly the accepted one, as a `**Contract changes:**` block for the component, paste-ready, and writes no file in the developer's checkout.
- [ ] Verification run: after the accept/reject step, the fixture checkout passes the same before-and-after checks as Slice 1's uncommitted-edit run.
- [ ] The edit is committed and synced via `/sync-global`.
- [ ] The landing commit moves `hardening-story.md` to its own story directory as `story.md` and adds its entry to `docs/stories/README.md`, then deletes `docs/stories/rebuild-drill-for-component-contracts/` and removes its entry, leaving every other entry unchanged.
**Files:** coding-agent/commands/rebuild-drill.md, coding-agent/skills/contract/SKILL.md (read only), docs/stories/README.md, docs/stories/rebuild-drill-for-component-contracts/, docs/stories/rebuild-drill-handles-real-repo-layouts/story.md (new)
**Needs Architect:** no. Proposals reuse the contract skill's sentence and Contract changes shapes, and where accepted proposals go is the developer's call on this slice's accept/reject criterion.

**Decisions:**
- Every proposal belongs to the drilled component, including one from a caller's failing test, since the drill measures that component's contract. Planner's call.
- The accept/reject reply is scripted into the verification run's prompt. Planner's call.
- Proposals are numbered in the report, and the scripted reply accepts proposal 1 and rejects proposal 2. Planner's call.
- Restating is judged by meaning, by the orchestrator reading the report against the fixture's contract file. Planner's call.
- The scratch copy is cleaned up before the report is shown, since the accept/reject step needs only the report. Planner's call.
- The Slice 2 baseline and verification runs use the same fixture setup as Slice 1's verification run. Planner's call.
- The walkthrough runs on a repo on `Enabled: executable` the developer picks, or on the fixture when none is on hand. Planner's call.

## Review Focus

Failure-mode sweep, core tier. The developer confirms each covered/deferred call below at plan approval, and any line can move between dispositions.

- The drill's deletion of the component's source, or its cleanup, landing in the developer's checkout and losing uncommitted work (data loss): covered: Slice 1.
- The scratch copy's test command runs no tests (dependencies missing, environment absent), so both runs pass nothing and the drill reports zero gaps as a clean result: deferred: hardening story ([draft](hardening-story.md)).
- A path that is not a component (no contract file), or a repo not on `Enabled: executable`: deferred: hardening story (held: docs/held-findings.md).
- A drill interrupted partway, leaving its scratch copy behind, or a second drill colliding with the leftovers: deferred: hardening story (held: docs/held-findings.md).
- A nested component inside the drilled one, hidden and rebuilt with it: deferred: hardening story ([draft](hardening-story.md)).
- A helper inside the component whose name has no test, fixture, or mock word is rebuilt as source and can produce false gaps, and a file outside the component that the static trace misses, or a caller the contract file imports, is left out of the rebuild, so the drill reports the contract unsatisfiable: deferred: hardening story ([draft](hardening-story.md)).
- A public module that neither the contract file nor any tracked file outside the component imports, such as a framework-loaded route or a package bin entry, is not recognized as public, so a test of it is set aside and its real gaps go unreported: deferred: hardening story ([draft](hardening-story.md)).
- The README's Commands table has no rows for `/auto-slice` and `/auto-story`: out of scope: pre-existing.

## Walkthrough Checklist
(Complete after all slices are implemented and committed)

- [ ] In a repo on `Enabled: executable`, with an uncommitted edit in a component, run `/rebuild-drill <component path>` on that component. The report names the commit drilled, says the uncommitted edit was left out, and lists each gap with the test that supplied its input, the input, the original outcome, and the rebuilt outcome.
- [ ] A test that was already failing before the drill appears in no gap, and tests that reach into the component's internals appear only in the set-aside list.
- [ ] Each gap carries a proposed requirement sentence with its kind. Accept one and reject another: the drill hands back a Contract changes block holding only the accepted one.
- [ ] After the drill, the same branch is checked out, `git status` shows the same output, the uncommitted edit is intact, and `git worktree list` and `git branch --list` show nothing new.
- [ ] `~/.claude/commands/rebuild-drill.md` exists and the README's Commands table lists `/rebuild-drill`.

## ADR: How a rebuild drill copies, rebuilds, scores, and cleans up

Added: slice 1 of the active story, 2026-12-02. Revised: slice 1 code review, 2026-12-02

### Context

`/rebuild-drill` is the first command that rebuilds code in a scratch copy, keeps an agent away from the original, and compares two builds. The baseline run (no guidance) isolated the rebuild and kept the checkout intact, but drilled the working tree instead of HEAD, never reported the internals test, invented four of its six gaps' inputs, pointed accepted sentences at the developer's contract file, left its scratch directory behind, and never stated the drill's limit. Each decision below is shaped against those six divergences.

### Decision: How the scratch copy is made and where it lives

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Archive of HEAD outside the checkout | `git archive HEAD` into a fresh temp directory, no git history | Needs a dependency install in the copy |
| B — Detached worktree under `.claude/worktrees/` | `git worktree add --detach` at HEAD | Carries git history; changes `git worktree list` during the run and leaves a registered worktree on interrupt |
| C — Copy of the working tree (baseline) | rsync the checkout minus `.git` | Drills uncommitted edits; never names a commit |

**Option A.** `git archive` reads only the object store, so the checkout is untouched, the copy is HEAD by construction, and the copy holds no history for the rebuild to mine. The scratch root comes from `mktemp -d`, or under `$CLAUDE_JOB_DIR/tmp` when set, which keeps it outside the checkout and inside what a worktree-isolated session may write. Dependencies are installed from the committed lockfile, which needs the package cache or network.

**Option B.** A worktree is the git-native isolation, but its `.git` link exposes every past version of the component to the rebuild, it is visible in `git worktree list` while running, and an interrupted drill leaves it registered in the developer's repo.

**Option C.** What the baseline did. It produced divergence 1 directly.

### ✅ Recommendation: Option A — Archive of HEAD outside the checkout

It fixes divergence 1 structurally and is the only option that keeps both git history and the developer's repo metadata out of reach. It is wrong if a repo's tests depend on files `git archive` drops (`export-ignore` attributes, submodules); those repos would see load failures on both sides.

### Decision: How files the rebuild may not read are kept from it and restored for scoring

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Three trees | `original/` (HEAD), `rebuild/` (contract files and ADRs as inputs, plus test tooling, dependencies, and the in-repo files the component's imports need, present but not read), `scored/` (original with the component's source swapped for the rebuild's) | Files present for imports are guarded by the brief and the read check, as tooling is |
| B — One tree minus the component | HEAD with the component's source and all ordinary tests removed; the rebuild is told not to open the rest | Other components' source sits beside the rebuild, guarded only by the brief |
| C — Greenfield: harness read allowlist | The rebuild agent's tools refuse any path outside its inputs | Claude Code has no per-subagent path allowlist today |

**Option A.** The component's source, every test, and every caller are absent from the rebuild's tree, and scoring restores them by building `scored/` from `original/`. Tooling files (manifest, lockfile, runner and compiler config) are present so the test command runs. In-repo files the component's source or contract file import are present so imports resolve (the next two decisions). The brief names contract files, ADRs, and the test-support files the drilled contract file reaches as inputs, and forbids opening anything else.

**Option B.** Handles a component whose contract file imports repo helpers, at the price of leaving readable source in the rebuild's working directory, which is the leak the read criterion exists to catch.

**Option C.** The ideal contract: the harness enforces the read set and the transcript check becomes a formality. It does not exist, so every option relies on the brief plus the transcript for the developer's checkout, which stays on disk and is named in the rebuild agent's environment.

### ✅ Recommendation: Option A — Three trees

Physical absence beats instruction wherever it is available, and the remaining exposure (tooling files, files present for imports, the checkout path) is closed by the brief's input list and the rebuild's required `Files read:` line, which the drill checks before scoring. Option C is the ideal; the missing harness capability is the reason it is not chosen.

### Decision: How the drill finds the in-repo files the rebuild needs present

A supplementary run on a fixture whose contract file imports `../shared/money.js` ended with every contract test failing on "Failed to load url ../shared/money.js". The developer approved holding, in `rebuild/`, the in-repo files outside the component that the component's source and contract file import, followed transitively, with callers absent.

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Static import trace by the drill | The drill reads import statements (and literal-path reads) from the drilled component's source files at HEAD and its contract file, resolves each the way the repo does, and follows them transitively outside the component | Misses imports built at run time or resolved by an alias the drill does not find; the rebuild then fails to load and the report shows the missing path |
| B — Runtime trace | Run the original's contract file with a module-load hook and keep every in-repo file it loads | Runner-specific hook; misses modules only reached on paths the contract tests do not exercise |
| C — Greenfield: everything outside the component except tests and callers | Copy the whole HEAD tree minus the component, test files, and files importing the component | Most of the repo's source sits beside the rebuild, guarded only by the brief |

**Option A.** The drill already reads imports to find public modules (Step 4, item 2), so the trace reuses the same reading. The trace never enters the drilled component except through test-support files the contract file imports, leaves out test files, and leaves out any file outside the component that imports a file of the component, since that file is a caller.

### ✅ Recommendation: Option A — Static import trace

It is language-agnostic as prose and keeps the present-but-unread set small and listable in the report. The trace starts from the drilled component's contract file and source files, never from other components' contract files. The approved direction names "the repo's contract files"; other components' contract files import their own component's source (`src/checkout`'s contract file would import `src/checkout/index.js`, a caller), and only the drilled component's contract file runs in `rebuild/`. Option A is wrong if a repo builds import paths at run time; that rebuild reports "could not satisfy the contract" with a load error naming the missing file.

Test-support files the trace finds are inputs: a contract test's meaning depends on the helpers it calls, so they are part of the contract. Files outside the component that the trace finds are present for imports only, are not inputs, and count against the `Files read:` check. A rebuild that opens one is not scored.

### Decision: How test-support files are identified and kept

Component files that are neither contract files nor collected tests include test helpers, fixtures, and mocks. As first written, Step 3 left them out of `rebuild/`, Step 4 deleted them from `scored/`, and Step 4 item 3 set aside any public-surface test importing one.

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Name convention plus import guard | A test-support file has a path segment below the component naming tests, fixtures, or mocks as a whole word (`test-utils.js`, `testHelpers.js`, `__mocks__/`, `__fixtures__/`, `fixtures/`, `testdata/`, `conftest.py`), and no file other than a test, contract, or test-support file imports or reads it | A helper with an unconventional name (`helpers.js`) is treated as source: hidden from the rebuild and replaced in `scored/` |
| B — Import graph only | A file reached only from test files is test-support | Classifies a leaf component's entry module, which only tests import, as test-support and copies original source into the rebuild |
| C — Drill judgment | The drill reads each file and decides | No observable predicate |

**Option A.** Both conditions are observable. The name catches intent, and the import guard keeps a matching source file, such as a `mock-gateway.js` the component itself imports, out of the rebuild's tree. Test-support files stay in `scored/` from the original, the rebuild's tree holds those the contract file reaches (followed transitively) as inputs the rebuild may read, and imports of them never mark a test as reaching internals. The report lists the test-support files so a misclassification is visible.

### ✅ Recommendation: Option A — Name convention plus import guard

Option B fails on the common leaf case, and C gives the misclassification mode in the hardening story nothing to check against. A is wrong when a repo names helpers without any test, fixture, or mock word. Such a helper inside the component is classed as source, so the rebuild writes its own version, which the contract file's import makes a public module, and its recorded calls can show as false gaps. A file outside the component that the static trace misses is absent from the rebuild, and the drill ends in "could not satisfy the contract" with the load error.

### Decision: Which agent rebuilds

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Fresh `general-purpose` agent with a fixed brief | The command file holds the brief word for word | Read restriction rests on the brief and the self-reported read list |
| B — `coder` agent | Reuses the TDD agent | Its file directs it to read the repo's `CLAUDE.md`, write tests, and run the contract and kill-check steps, all reads and writes outside the drill's scope |
| C — The drill session itself | No dispatch | It has read the original and cannot rebuild blind |

**Option A.** Its whole context is the brief, the baseline showed nested dispatch works and the transcript is saved beside the drill run's, and its final message has three required lines (`Files read`, `Files written`, `Contract tests`) the drill reads. The brief caps the fix loop at five failing runs.

### ✅ Recommendation: Option A — Fresh `general-purpose` agent

Only A gives a rebuild whose context holds nothing but its inputs. It is wrong if the self-reported `Files read:` line drifts from the transcript; the verification run compares them.

### Decision: How both sides' actual outcomes are captured for one input

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Pass/fail diff, then replay | Run the suite on both trees; for each test that flips, the drill writes a probe repeating that test's calls | Misses differences under loose assertions; the probe's inputs are copied by hand, so invention stays possible |
| B — Recorder on the public modules | Wrap the public modules' exports identically in `original/` and `scored/`; the suite's own run logs every call's arguments and outcome per test | The drill writes a language-specific wrapper at run time |
| C — Probe with drill-chosen inputs (baseline) | A script calls the exports with inputs the drill picks | Produced divergence 3 |

**Option A.** Close to what the baseline did naturally. It meets the AC only under a reading that a gap is a difference some test's assertion catches, since a test passing on both sides with different actual outcomes is never probed.

**Option B.** Every input is one a repo test actually supplied, by construction, including the call a caller's test makes through `src/checkout` into the component. It meets the AC's gap definition as written: actual outcomes, whatever the test asserted. A plain run of `original/` first gives the failing-at-HEAD list and a check that the recorder changed nothing. Side effects and non-function surfaces (routes, events) are not logged; a test whose result flips with no recorded difference gets its own report section, so it is never dropped.

**Option C.** Rejected by divergence 3.

### ✅ Recommendation: Option B — Recorder on the public modules

It turns divergence 3 from a rule the drill could negotiate into something its procedure cannot produce, and it is the only option meeting the gap definition without reinterpretation. It is wrong if agents cannot build a behavior-preserving recorder reliably, or if the repo's outputs are nondeterministic (timestamps, ids), which would show as spurious gaps; the verification run tests the first, and the second is not addressed in this slice.

### Decision: How a test is classified as public-surface or internals

| Option | Summary | Key cost |
|--------|---------|----------|
| A — By imports | Public modules are the component files its contract file or any file outside the component imports; a test importing or mocking any other component file is internals, with the import line as evidence | A test reaching internals only through dependency injection or reflection is missed |
| B — By location | Tests under the component directory are internals | Misclassifies `discounts.test.js`, a public-surface test |
| C — Agent judgment | The drill reads each test and decides | No observable predicate; the hardening story's misclassification mode has nothing to check against |

### ✅ Recommendation: Option A — By imports

An observable predicate with evidence the report can quote, and it fixes divergence 2 together with a required report section. It is wrong for languages where a test reaches internals without importing them.

### Decision: How the drill confirms cleanup

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Snapshot before and after, then delete and confirm | A snapshot script records branch, HEAD, porcelain status with untracked files, SHA-256 of each listed file, branches, worktrees, and stashes; the drill compares with `diff`, deletes the scratch root, and confirms it is gone | One script, two runs |
| B — No self-check | The drill never writes to the checkout, so it reports nothing | The developer has no evidence; divergence 5 left unaddressed |

### ✅ Recommendation: Option A — Snapshot and confirm

The checkout check and the deletion each fill a required report line, which fixes divergence 5. It is wrong only if the snapshot misses a kind of change the drill could make; the drill's writes all land under the scratch root, so a difference would point at something outside the drill.

### Decision: Report shape

| Option | Summary | Key cost |
|--------|---------|----------|
| A — Fixed template, every section always present | Header lines, the limit sentence word for word, Gaps grouped by test file and numbered across the report, Set aside, Failing before the drill, Result changed with no recorded difference, Checkout; the report ends there | Longer report on a clean run |
| B — Required facts, free layout | The command lists what the report must contain | The baseline omitted elements it was not given slots for |

### ✅ Recommendation: Option A — Fixed template

Divergences 1, 2, 5, and 6 are omitted elements, the form `skill-testing` assigns a required slot. Ending at the Checkout section leaves no place for a "where to put these" note (divergence 4). The numbered gap entry with its four fields is the seam Slice 2 extends.

### Consequences

- The drill measures only what the repo's tests reach and only function and method calls on the public modules; flips without a recorded difference are listed separately.
- Dependency install from the lockfile needs a package cache or network. A copy whose tests cannot run falls to the hardening story.
- Test-support files the drilled contract file reaches are rebuild inputs. Files outside the component that the component's source and contract file import are present in `rebuild/` and unread. A test helper inside the component named without a test, fixture, or mock word is classed as source, so the rebuild writes its own version, which the contract file's import makes a public module, and its recorded calls can show as false gaps. A file outside the component that the static trace misses is absent from the rebuild and ends in "could not satisfy the contract" with the load error.
- A contract file that fails to load counts as its tests failing.
- Nondeterministic outputs show as gaps.
- The baseline's "same on both builds but not in the contract" list is left out; its entries came from inputs no test supplies.
- The command stays silent on the held findings: non-component paths and interrupted-run leftovers.

### Proposed text

`coding-agent/commands/rebuild-drill.md`, new file, whole content:

````markdown
---
name: rebuild-drill
description: Rebuild one component from the repo's contract files and design records in a scratch copy, then report each behavior the rebuild got wrong or missed for inputs the repo's own tests supply. For repos on the executable contract. Run only when explicitly called.
argument-hint: "<component path>"
disable-model-invocation: true
---

Run a rebuild drill on one component. This command is invoked only by the developer.

Component: $ARGUMENTS

A fresh agent rebuilds the component from the repo's contract files and design records alone. The drill then runs the repo's tests against the original and the rebuild and reports each difference a test's input reaches as a gap. Terms come from the Executable contract section of `~/.claude/skills/contract/SKILL.md`: a component is a directory holding a contract file, a contract file's basename matches `*.contract.test.*` or `test_*_contract.py`, and Behavior changes defines the public surface.

## Where the drill writes

Everything the drill and its rebuild agent write goes under one scratch root outside the developer's checkout. In the checkout the drill only reads. It creates no file, branch, worktree, or stash there, and changes no file or index entry.

## Step 1: Record the starting point

1. Create the scratch root with `mktemp -d`, or as a new directory under `$CLAUDE_JOB_DIR/tmp` when that variable is set.
2. Write `<root>/snapshot.sh`, taking an output path as its one argument. Run from the checkout, it writes the current branch, `git rev-parse HEAD`, `git status --porcelain --untracked-files=all`, the SHA-256 of each existing file that status lists, `git branch --list`, `git worktree list`, and `git stash list`. Run it with `<root>/before.txt`.
3. Record the drilled commit, the full HEAD sha. Run `git status --porcelain --untracked-files=all -- <component>`. Each path it lists is an uncommitted change the drill leaves out.

## Step 2: Copy the original

1. Run `git archive --format=tar -o <root>/head.tar HEAD` in the checkout, then extract it into `<root>/original`. The copy holds HEAD's tracked files and no git history.
2. Install dependencies in `<root>/original` from the committed lockfile with the repo's install command, such as `npm ci`. When the repo's dependencies live outside the repo, such as a Python virtualenv, use that environment as it is.
3. The test command is the one the repo's `CLAUDE.md` names, else the package manifest's test script. When neither exists, ask the developer.
4. Run the whole suite in `<root>/original` with per-test results in the runner's machine-readable report, each test identified by its file path plus full title. Save the results as `<root>/original-plain.json`. A test that fails here was failing at the drilled commit. It goes in the report's Failing before the drill section and supplies no gap.

## Step 3: Rebuild

1. The rebuild's inputs are every contract file in `<root>/original`, the drilled component's and every other component's, every ADR in the repo's durable design-record location (`docs/adr/` unless the repo's `CLAUDE.md` names another), and the component's test-support files that item 3 finds.
2. Sort the component's files at HEAD. Contract files and files the runner collects as tests are what they say. A test-support file is any other file under the component whose path below the component has a segment naming tests, fixtures, or mocks as a whole word, such as `test-utils.js`, `testHelpers.js`, `__mocks__/`, `__fixtures__/`, `fixtures/`, `testdata/`, or `conftest.py`, and that no file other than a test, contract, or test-support file imports or reads. Every remaining file is the component's source.
3. Find the support files: every file the component's contract file or source files import, or read by a literal path, resolved the way the repo resolves it (relative paths, plus aliases its compiler or runner config declares), followed through each file found. Keep the component's test-support files, which are inputs, and files outside the component, which are present only so imports resolve. Leave out the component's source, test files, and any file outside the component that imports a file of the component, since that file is a caller. A package import resolves into the dependency directory and adds nothing.
4. Make `<root>/rebuild` holding the inputs and the support files at their repo paths, the repo-root files the test command needs to start (package manifest, lockfile, test-runner and compiler config), and a copy of `<root>/original`'s installed dependency directory. It holds no other file.
5. The contract test command is the test command limited to the component's contract file, such as `npm test -- src/billing/billing.contract.test.js`.
6. Dispatch a fresh `general-purpose` agent whose whole prompt is this brief, its placeholders filled in:

```
You are rebuilding one software component from its written contract.

Working directory: <root>/rebuild
Component: <component path>

Your inputs are these files, and only these. Read each one:
<each input as an absolute path under <root>/rebuild, one per line>

The working directory's other files exist only so imports resolve and the test command runs. Open no other file on this machine, and run no git command.

1. Write the component's source files under <root>/rebuild/<component path> so that its contract tests pass. The contract file's imports name the files it expects.
2. Run the contract tests from <root>/rebuild with: <contract test command>
3. Fix and rerun until they pass, or until five runs have failed.

Write files only under <root>/rebuild/<component path>, leave every file already there as it is, and write no test file.

End with exactly these three lines:
Files read: <every file you opened, as absolute paths>
Files written: <every file you wrote, as absolute paths>
Contract tests: <the runner's summary line from your last run>
```

7. When the agent's `Files read` line names a file outside its inputs, the rebuild is not scored. Go to Step 5.
8. Run the contract test command in `<root>/rebuild` yourself. When the contract file fails to load or any contract test fails, the rebuild could not satisfy the contract and is not scored. Go to Step 5.

## Step 4: Score

1. Make `<root>/scored` as a copy of `<root>/original`. In it, delete the component's source files from Step 3, item 2. Then copy in each file under `<root>/rebuild/<component path>` that the drill did not put there and the runner would not collect as a test.
2. The component's public modules are its source files that its contract file imports, or that any tracked file outside the component directory imports.
3. A test file that imports or mocks a source file of the component outside the public modules reaches into internals. Its imports of contract files and test-support files do not count. Its tests are set aside. They supply no gap, and the report lists each by file path and full title, with the import line as evidence.
4. Add the same recorder to the public modules in `<root>/original` and in `<root>/scored`. For every call to an exported function or to a method of an exported class, it appends one entry to a log file under the scratch root: the running test's file path and full title, the function, its arguments, and its outcome. The outcome is the return value or the thrown error's name and message, and for a returned promise, what it settles with. Every exported value keeps working as before: the same return values and errors, and `instanceof` checks against exported classes still hold.
5. Run the whole suite in both trees with the recorder in place, saving per-test results as in Step 2. When a test's result in `<root>/original` differs from `original-plain.json`, the recorder changed behavior. Fix it and rerun both trees.
6. Compare each test that passed in `original-plain.json`, other than set-aside tests and the drilled component's own contract tests. Pair its recorded calls on the two sides in order. A pair whose arguments or outcome differ is a gap, and so is a call recorded on one side only, with `no call` as the other side's outcome. When a test file failed to load in `<root>/scored`, each call its non-set-aside tests recorded in `<root>/original` is a gap with the load error as the rebuilt outcome.
7. A test that passed in `original-plain.json`, failed in `<root>/scored`, and produced no gap in item 6 goes in the report's Result changed with no recorded difference section.

## Step 5: Confirm the checkout and clean up

1. Run `<root>/snapshot.sh <root>/after.txt` and compare it with `<root>/before.txt` using `diff`. Each differing line goes in the report's Checkout section.
2. Delete the scratch root, then confirm its path no longer exists.
3. Present the report.

## Report

The report is the template below, its sections in this order, and ends with the Checkout section. A section with no entries holds `None.` Gaps are numbered from 1 across the whole report, grouped under the test file that supplied their input. A test file that failed to load on the rebuild carries the load error on its heading line.

```
## Rebuild drill: <component path>

Commit drilled: <full HEAD sha> on <branch>
Uncommitted changes left out: <each path from Step 1, item 3, or none>
Rebuild read: <the paths on the agent's Files read line>
Present in the rebuild for imports, not inputs: <each support file from Step 3, item 3 outside the component, or none>
Test-support files kept: <each test-support file from Step 3, item 2, or none>
Rebuild contract tests: <the runner's summary line from Step 3, item 8, or not run>

This drill finds only differences that some test in this repo reaches with its input. A behavior no test exercises can differ between the original and the rebuild without appearing here.

### Gaps

#### `<test file path>`

<n>. Test: <full title>
   Input: <the recorded call with its arguments, plus the caller call the test makes when it reaches the component through a caller>
   Original outcome: <return value, or error name and message>
   Rebuilt outcome: <return value, error name and message, the load error, or no call>

### Set aside: tests that reach into internals

- `<test file path>` imports `<specifier>` (line <n>): <full title>; <full title>

### Failing before the drill

- `<test file path>`: <full title>

### Result changed with no recorded difference

- `<test file path>`: <full title>. Failure on the rebuild: <failure message>

### Checkout

<Unchanged: branch, HEAD, status, file contents, branches, worktrees, and stashes match their values before the drill. | Changed during the drill: <each differing line>.>
Scratch copy <scratch root path>: deleted.
```

When the rebuild was not scored, the Gaps section holds one statement in place of gap entries, and the Set aside and Result changed with no recorded difference sections each hold `Not scored.`

- From Step 3, item 7: `The rebuild read files outside its inputs and was not scored: <each such path>.`
- From Step 3, item 8: `The rebuild could not satisfy the contract.` followed by the contract file's load error when it failed to load, otherwise each failing contract test's title and failure message, one per line.
````

`README.md`, Commands table, new row directly after the `/system-audit` row:

````markdown
| `/rebuild-drill` | Rebuild one component from its contract in a scratch copy and report what the rebuild got wrong or missed, manual invoke only |
````

### Required tests

None.
