---
name: kill-matrix
description: Finds mutations that new or changed tests miss, using the repo's mutation-testing tooling or a manual kill check, and test cases repeated in one of two patterns, and defines how both are reported. Read by the verifier on every review, on every repo.
---

# Kill-Matrix

The check answers two questions about the new or changed tests: which mutations do they miss, and do they repeat cases in one of the two patterns under Repeated cases?

**When the repo already has mutation-testing tooling configured** (a Stryker config, a `mutmut` config, a PIT/pitest plugin entry, `cargo-mutants`, or the equivalent for the stack): run it scoped to the new or changed tests.

**When no such tooling exists**, the common case on a repo you don't control the toolchain for: do a manual kill check instead. For each new test, name the specific mutation it's supposed to catch (a flipped comparison, a dropped branch, an off-by-one), and confirm by inspection that the test would actually fail under that exact mutation. This is an approximation, not a replacement for real mutation testing, so say so when reporting it.

When applying mutations by hand, follow these steps:

1. Before the first mutation, run `git hash-object <file>...` without `-w` on every file you will mutate, and run `git status --porcelain --untracked-files=all`. Keep both outputs.
2. Apply each mutation with one Edit call, and restore it with the inverse Edit: the same file, with the old and new text swapped. The original text in your own Edit call is the restore source. A mutation one Edit cannot express is several Edits, restored by their inverses in reverse order.
3. Make sure each mutant is what actually runs: clear build or bytecode caches between mutations (for Python, delete `__pycache__` or set `PYTHONPYCACHEPREFIX` to a temporary directory), and confirm the original code passes again after restoring it.
4. After the last restore, run both commands from step 1 again and compare each output with the recorded one.
5. Report the result as the `Working copy:` line in the Kill-Matrix section, with one of these values:
   - **Matches:** both outputs equal the recorded ones. The line states the working copy holds only the intended changes, matching its state before the check, and names the two commands run after the last restore.
   - **Differs:** an output still differs. When a file still holds your own mutated text, apply that mutation's inverse Edit and run both commands again. Leave any difference that remains in place. The line names each differing file and states it differs from its state before the check. It never states a match.
   - **No file mutated by hand:** the check was inspection-only, mutation tooling ran, the mutations ran in a separate copy of the repo, or there were no new or changed tests. The line states that no file was mutated by hand and cites no command.

## Repeated cases

Look for two patterns:

- **Grid:** the same inputs run through several methods, paths, roles, or fields that share one check in the code. Keep every input for one of them, and one case for each of the others.
- **Retest:** a rule's cases, already run against the unit that holds the rule, run again through its caller. Keep one case through the caller that fails if the caller skips the rule or uses a looser one, and name that exact case.

Cases that check different code are neither pattern. Read the code under test before reporting one.

## Reporting the outcome

The report's Kill-Matrix section holds the method, the `Working copy:` line, then the lines below, and nothing else.

First, each mutation no test catches is a gap, one line per mutation:

```
- uncaught: `file:line` <mutation no test catches>
```

Last, one line for each grid or retest that has cases to drop:

```
- repeated: `<test file>:<line>` <grid|retest>, <count> cases to drop. <the one check they share, or the test file that already covers the rule>. Keep: <cases>
```

When the plan or an ADR asks for a dropped case, the line ends with `Asked for at <file>:<line>.`

These lines are the whole report on overlap between tests. Any other overlap, such as extra examples in one table or two tests that would catch the same mutation, goes unreported. A `repeated:` line stays out of Issues, Refactoring Suggestions, the quality rating, and the approval status. The verifier leaves the tests in the code.

On a clean pass, the verifier's Clean Pass rules set the scope.

## No new tests

When the diff adds or changes no tests, or the repo has no test suite, the Kill-Matrix section says the check found no new tests. Name no mutations for tests that don't exist.
