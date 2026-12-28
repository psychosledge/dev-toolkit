---
name: kill-matrix
description: Checks that each new or changed test catches a mutation no other test catches, using the repo's mutation-testing tooling or a manual kill check, and defines how uncaught mutations and redundant tests are reported. Read by the verifier on every review, on every repo.
---

# Kill-Matrix

Every new or changed test should prove it catches something no other test catches.

Each row of a parameterized test, such as `it.each` or `pytest.mark.parametrize`, is a test of its own. In nested tables, each combination is one. When one check in the code handles an input the same way for every method, path, or role, one row proves that input, and one row for each other method, path, or role proves the check covers it. Every further combination is redundant.

**When the repo already has mutation-testing tooling configured** (a Stryker config, a `mutmut` config, a PIT/pitest plugin entry, `cargo-mutants`, or the equivalent for the stack): run it scoped to the new or changed tests. A test that kills zero unique mutants is redundant.

**When no such tooling exists**, the common case on a repo you don't control the toolchain for: do a manual kill check instead. For each new test, name the specific mutation it's supposed to catch (a flipped comparison, a dropped branch, an off-by-one), and confirm by inspection that the test would actually fail under that exact mutation. This is an approximation, not a replacement for real mutation testing, so say so when reporting it.

When applying mutations by hand, follow these steps:

1. Before the first mutation, run `git hash-object <file>...` without `-w` on every file you will mutate, and run `git status --porcelain --untracked-files=all`. Keep both outputs.
2. Apply each mutation with one Edit call, and restore it with the inverse Edit: the same file, with the old and new text swapped. The original text in your own Edit call is the restore source. A mutation one Edit cannot express is several Edits, restored by their inverses in reverse order.
3. Make sure each mutant is what actually runs: clear build or bytecode caches between mutations (for Python, delete `__pycache__` or set `PYTHONPYCACHEPREFIX` to a temporary directory), and confirm the original code passes again after restoring it.
4. After the last restore, run both commands from step 1 again and compare each output with the recorded one.
5. Report the result as the `Working copy:` line in the Kill-Matrix section, with one of these values:
   - **Matches:** both outputs equal the recorded ones. The line states the working copy holds only the intended changes, matching its state before the check, and names the two commands run after the last restore.
   - **Differs:** an output still differs. When a file still holds your own mutated text, apply that mutation's inverse Edit and run both commands again. Leave any difference that remains in place. The line names each differing file and states it differs from its state before the check. It never states a match.
   - **No file mutated by hand:** the check was inspection-only, mutation tooling ran, or there were no new or changed tests. The line states that no file was mutated by hand and cites no command.

## Reporting the outcome

The report's Kill-Matrix section holds the method, the `Working copy:` line, then the lines below, and nothing else.

First, each mutation no test catches is a gap, one line per mutation:

```
- uncaught: `file:line` <mutation no test catches>
```

Last, one count of the tests that kill no unique mutant, followed by the count from each source. A source is a test file, or a table in it when the table's rows are counted. The line is left out when the count is zero:

```
- Redundant tests: <count> (<count> from `<test file>` <table>, <count> from `<test file>`)
```

That line is the whole report of a redundant test. Every observation that a test duplicates, overlaps, or adds no coverage beyond another test is in that count, whatever severity it seems to deserve. Outside that line, name no redundant test anywhere in the report, and keep it out of Issues, Refactoring Suggestions, the quality rating, and the approval status. The tests stay in the code until the human calls them out for removal.

When asked which tests are redundant, reply with one line per counted test. The counted rows of one table share a line that names the rows to keep:

```
- <test identifier> — <mutation checked> — no unique kill
- <table identifier>, <count> rows — <mutation checked> — no unique kill. Keep: <rows>
```

| Rationalization | Reality |
|---|---|
| "It's only a low Issue that points to the Kill-Matrix count." | A pointer is a second listing of the same finding. |
| "The weak assertion is a test-quality problem, separate from the kill result." | No unique kill is the measure of that problem. The count covers it. |

The check runs on its own evidence. A test the human kept is counted again in a review's first verifier pass when it still kills nothing unique. On a clean pass, the verifier's Clean Pass rules set the scope.

## No new tests

When the diff adds or changes no tests, or the repo has no test suite, the Kill-Matrix section says the check found no new tests. Name no mutations for tests that don't exist.
