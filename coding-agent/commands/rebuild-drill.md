---
name: rebuild-drill
description: Rebuild one component from the repo's contract files and design records in a scratch copy, then report each behavior the rebuild got wrong or missed for inputs the repo's own tests supply, with a proposed requirement where the contract lacks one. For repos on the executable contract. Run only when explicitly called.
argument-hint: "<component path>"
disable-model-invocation: true
---

Run a rebuild drill on one component. This command is invoked only by the developer.

Component: $ARGUMENTS

A fresh agent rebuilds the component from the repo's contract files and design records alone. The drill then runs the repo's tests against the original and the rebuild and reports each difference a test's input reaches as a gap. Where the contract lacks a requirement for a gap, the drill proposes one, and it hands back the proposals the developer accepts. Terms come from the Executable contract section of `~/.claude/skills/contract/SKILL.md`: a component is a directory holding a contract file, a contract file's basename matches `*.contract.test.*` or `test_*_contract.py`, Behavior changes defines the public surface, Contract tests defines a requirement sentence, and Contract changes defines the hand-back's shape.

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

7. When the agent's `Files read` line names a file outside its inputs, the rebuild is not scored. Go to Step 6.
8. Run the contract test command in `<root>/rebuild` yourself. When the contract file fails to load or any contract test fails, the rebuild could not satisfy the contract and is not scored. Go to Step 6.

## Step 4: Score

1. Make `<root>/scored` as a copy of `<root>/original`. In it, delete the component's source files from Step 3, item 2. Then copy in each file under `<root>/rebuild/<component path>` that the drill did not put there and the runner would not collect as a test.
2. The component's public modules are its source files that its contract file imports, or that any tracked file outside the component directory imports.
3. A test file that imports or mocks a source file of the component outside the public modules reaches into internals. Its imports of contract files and test-support files do not count. Its tests are set aside. They supply no gap, and the report lists each by file path and full title, with the import line as evidence.
4. Add the same recorder to the public modules in `<root>/original` and in `<root>/scored`. For every call to an exported function or to a method of an exported class, it appends one entry to a log file under the scratch root: the running test's file path and full title, the function, its arguments, and its outcome. The outcome is the return value or the thrown error's name and message, and for a returned promise, what it settles with. Every exported value keeps working as before: the same return values and errors, and `instanceof` checks against exported classes still hold.
5. Run the whole suite in both trees with the recorder in place, saving per-test results as in Step 2. When a test's result in `<root>/original` differs from `original-plain.json`, the recorder changed behavior. Fix it and rerun both trees.
6. Compare each test that passed in `original-plain.json`, other than set-aside tests and the drilled component's own contract tests. Pair its recorded calls on the two sides in order. A pair whose arguments or outcome differ is a gap, and so is a call recorded on one side only, with `no call` as the other side's outcome. When a test file failed to load in `<root>/scored`, each call its non-set-aside tests recorded in `<root>/original` is a gap with the load error as the rebuilt outcome.
7. A test that passed in `original-plain.json`, failed in `<root>/scored`, and produced no gap in item 6 goes in the report's Result changed with no recorded difference section.

## Step 5: Propose a requirement for each gap

1. List the sentences of the drilled component's contract file in `<root>/original`: each Jest/Vitest test title, or each pytest function name without `test_` and with underscores as spaces. Each listed sentence ends with a period.
2. For each gap, write one requirement sentence for the drilled component, including for a gap whose input came through a caller's test. It states the behavior the original outcome shows for the gap's input, in the present tense, with the component or a named input as its subject, and never uses "should".
3. Compare the sentence with each listed sentence and take the first case that holds:
   - A listed sentence that, read word for word, covers the gap's input and requires an outcome other than the original outcome: the proposal is `changed: <new sentence> (was: <listed sentence>)`. The new sentence keeps the listed sentence's requirement for every other input. When whether a listed sentence covers the gap's input turns on a reading the sentence does not settle, this case does not hold for that sentence.
   - A listed sentence that states the same requirement as the new sentence, or requires the original outcome for the gap's input: the gap has no proposal, and its Proposal line names that listed sentence.
   - Neither: the proposal is `new: <sentence>`.
4. A proposal carries its gap's number.
5. A gap whose proposal is the same as an earlier gap's gets no proposal of its own.
6. A gap whose item 3 result is a `changed:` proposal with the same `was:` sentence as an earlier gap's `changed:` proposal gets no proposal of its own. The drill revises that earlier proposal's new sentence so it states the original outcome for the input of every gap it carries, this gap included, and keeps the listed sentence's requirement for every other input.
7. A gap with no proposal of its own under item 5 or 6 has the Proposal line `Proposal: same as <n>.`, where `<n>` is the number of the earlier gap that carries the proposal. That line is unnumbered and is never offered.

## Step 6: Confirm the checkout and clean up

1. Run `<root>/snapshot.sh <root>/after.txt` and compare it with `<root>/before.txt` using `diff`. Each differing line goes in the report's Checkout section.
2. Delete the scratch root, then confirm its path no longer exists.
3. Present the report, ending the message as Step 7, item 1 says.

## Step 7: Hand back the accepted proposals

1. When the report holds at least one numbered proposal, the message that presents it ends with this line after the Checkout section:

   `Reply with accept or reject for each proposal, such as: Accept <a>. Reject <b>.`

   `<a>` and `<b>` are the report's two lowest proposal numbers, so a report offering proposals 1 and 3 shows `Accept 1. Reject 3.`. When the report offers one proposal, the example is `Accept <a>.` with that proposal's number.

   When the report holds no numbered proposal, the report is the drill's last output and the drill asks nothing. A rebuild that was not scored, a Gaps section of `None.`, and gaps that all have no proposal are this case.
2. When the developer's reply accepts or rejects at least one of the report's numbered proposals and names no number the report does not offer, the drill's response is one fenced code block and nothing else. The block holds the accepted proposals in the Contract changes shape:

   ```
   **Contract changes:**
   - `<component path>`
     - <accepted proposal>
   ```

   Each nested bullet is one accepted proposal's text after `Proposal <n>: ` in the report, word for word, in proposal-number order. A proposal the reply does not accept is left out of the block. When the reply accepts no proposal, the block holds `**Contract changes:** none`.
3. When the reply accepts or rejects none of the report's numbered proposals, such as a question, or names a number the report does not offer, the drill answers the reply without a code block, names the proposal numbers the report offers, and ends its response with the line from item 1.
4. The hand-back writes no file and needs nothing from the scratch root.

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
   <Proposal <n>: new: <sentence> | Proposal <n>: changed: <new sentence> (was: <listed sentence>) | Proposal: none. Already stated by "<listed sentence>", whose contract test passes on the rebuild. | Proposal: same as <earlier gap number>.>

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
