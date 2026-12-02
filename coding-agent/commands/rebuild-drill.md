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
