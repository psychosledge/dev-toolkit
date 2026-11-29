---
name: contract
description: Resolves whether a repo has adopted the Contract and in which mode. The ledger mode (`Enabled: yes`) keeps a durable, versioned record of what the software must do, functional and non-functional, each obligation backed by an executable test, with its location, schema, coverage metric, and Contract-first bug fix order. The executable mode (`Enabled: executable`) gives each component its own contract, written as contract tests next to its code whose names state its requirements. Read by architect, planner, coder, and verifier whenever a slice changes behavior a contract states or might introduce a durable invariant.
---

# Contract

The Contract records the system's required behavior, functional and non-functional, as a per-repo ledger or as per-component contract tests, kept separate from any one story's acceptance criteria because it's meant to outlive the story that introduced it. A caller with a 150ms timeout against a component that happens to average 100ms is exactly the kind of obligation this exists to catch: nothing about the code states it, so a later "improvement" can break it with no test anywhere to catch the regression.

## Declaration

Check the repo's own `CLAUDE.md` for a `## Contract` section:

```
## Contract
- Enabled: yes | executable | no
- Location: <path>   (default: docs/contract.md; applies to `yes` only)
```

Absent entirely, or `Enabled: no`: the Contract doesn't apply to this repo. Skip every Contract step silently, the same way an unconfigured `tracking-config` means skip tracking steps silently.

Values are compared ignoring case and surrounding backticks. A `## Contract` section whose `Enabled:` line is missing, or whose value is none of `yes`, `executable`, or `no`, is unrecognized. The role tells the developer once, as the first line of its output, with `<value>` replaced by the value as written, or by `(missing)` when there is no `Enabled:` line:

```
`## Contract` has `Enabled: <value>`, which is not a recognized value. Accepted values: yes, executable, no. Contract steps are skipped until it is corrected.
```

It then skips every Contract step. A repo with no `## Contract` section still skips silently.

`Enabled: yes`: each role follows its section of `ledger.md` in this skill's directory (Planner, Architect, Coder, Verifier). Its Format section defines the Contract file.

`Enabled: executable`: each role follows its executable steps in its own agent file or the reference file it points to, using the definitions in Executable contract below, and no part of `ledger.md` applies. `Location` is ignored. Enabling this mode is a team agreement recorded in the repo's `CLAUDE.md`.

## Executable contract

### Components

A component is a directory of source code a developer could rebuild as a unit from its contract, named by its repo-relative path, such as `src/billing`. A directory is a component when it holds a contract file. Components may nest, and a behavior belongs to the nearest enclosing component.

When a changed behavior sits in no existing component, name the directory to become one: the smallest directory a developer would rebuild as a unit, never the repo's source root and never a single file's helpers. The slice that names it creates its contract file.

### Contract tests

A contract file is a file whose basename matches `*.contract.test.*` or `test_*_contract.py`. Its component is the directory that holds it. Each component holds one contract file per runner:

- Jest/Vitest: `<name>.contract.test.<ext>`, with `<ext>` matching the repo's existing test files.
- pytest: `test_<name>_contract.py`.

`<name>` is the component directory's last path segment, with hyphens and dots turned to underscores for pytest. When two components share a last segment in non-package directories, `<name>` joins enough trailing segments with underscores to be unique.

Every test in a contract file is a contract test, ordinary tests never go in one, and contract tests go nowhere else.

A requirement sentence states one required behavior in the present tense, with the component or a named input as its subject, and never uses "should". Each contract test is named with its sentence:

- Jest/Vitest: the test's own title is the sentence exactly, without its trailing period. Describe blocks carry no part of it.
- pytest: the function name is `test_` followed by the sentence lowercased, with every run of non-alphanumeric characters turned into one underscore.

### Pending requirements

A requirement that cannot be tested yet is pending:

- Jest/Vitest: `it.todo` with the sentence as its title.
- pytest: the sentence-named test with a `pytest.mark.skip` whose `reason` names what blocks testing.
- JUnit: the test with JUnit 5 `@Disabled("<reason>")`, or JUnit 4 `@Ignore("<reason>")`.
- Go: the test with `t.Skip("<reason>")` as its first statement.
- Rust: the test with `#[ignore = "<reason>"]`.

JUnit, Go, and Rust have no contract file name or test name rule yet.

### Scope

A component's contract holds everything needed to rebuild the component, functional and non-functional: behavior, error handling, limits, ordering, timing budgets, and idempotency a caller relies on.

### Contract changes

Each slice records its contract changes in one shape, in two places:

- Plan slice entry: a `**Contract changes:**` field directly after the Acceptance Criteria list and before `**Files:**`.
- ADR: a `### Contract changes` section after Required tests.

When the slice changes no contract, the value is `none`, on the field line or as the section body. Otherwise it holds one bullet per component with its repo-relative path in backticks, and one nested bullet per requirement:

```
**Contract changes:**
- `src/billing`
  - new: An applied discount never takes an invoice total below zero.
  - changed: An expired discount code is rejected. (was: A discount code is rejected after its end date.)
- `src/promotions`
  - new: A promotions lookup returns within 300ms. (pending: no load harness yet)
```

Each requirement bullet starts with its kind:

- `new:` followed by the sentence.
- `changed:` followed by the new sentence and `(was: <old sentence>)`.
- `removed:` followed by the sentence.
- `moved from <path>:` followed by the sentence.

A `new:` or `changed:` bullet whose requirement cannot be tested yet ends with `(pending: <reason>)`. Bullets carry no checkbox.

Reader rule: the slice's approved ADR whose `Added:` line names the slice and which carries `### Contract changes` is authoritative. Otherwise the slice entry is. When several ADRs are persisted for one slice, the section goes in the first one only, and a revision rewrites it there.

### Protected contract tests

Protected tests are the contract tests in contract files at the commit the slice started from. A contract test the slice itself adds is the coder's to shape until the slice commits, and it still follows the naming rule.

Weakening is any of these edits to a protected test:

- Deleting it, including moving it to a file that is not a contract file.
- Loosening an assertion: any edit after which some implementation passes that the old test failed. This covers removing an assertion, widening an expected value, range, count, or time budget, swapping a matcher for a weaker one (exact equality for a partial match, a specific error for any error, a value for truthiness), narrowing the inputs or cases exercised, and stubbing out the behavior under test.
- Renaming it so its title or function name no longer equals its requirement sentence under the naming rule.
- Turning it pending, or adding any skip, conditional skip, or expected-failure marker.

Adding assertions or cases is no weakening. Neither is changing only how the test reaches the component to follow a renamed or reshaped interface, while every asserted outcome and every exercised input stays the same. Neither is a move: the test's name gone from one contract file and present in another that the repo's full test command collects, with every asserted outcome and every exercised input unchanged apart from how it reaches the component. An edit that fits neither side counts as weakening.

Weakening a protected test needs the developer's agreement. A bullet in the slice's authoritative Contract changes record is agreement to exactly the edit it names:

- `removed:` covers deleting the test named with that sentence.
- `changed:` covers rewriting the test named with the `was:` sentence to state the new sentence, its title and assertions both. With `(pending: <reason>)` it also covers turning that test pending.

A move needs no agreement, recorded or not. A move whose body also loosens needs agreement for the loosening, as a `changed:` bullet gives it.

An edit beyond what its bullet names needs agreement at a stop. Agreement given at a stop is recorded before the edit is made, by adding the agreed bullet to the authoritative record: the ADR's `### Contract changes` when the reader rule picks it, otherwise the slice entry. An agreed loosening is a `changed:` bullet whose new sentence states what the loosened test enforces.

### Behavior changes

Only source hunks are behavior, including configuration the code reads at runtime. Test files, contract files, docs, and development tooling never are.

A hunk is a behavior change when some caller, using only the component's public surface (its exports, routes, commands, emitted events, stored data), gets a different outcome for the same input: a return value, an error, a side effect, or a Scope property such as a limit, an ordering, a timing budget, or idempotency. Adding or removing surface counts. A hunk for which no such input exists is no behavior change: renames, extractions, formatting, type-only edits, internal restructuring. Neither is a difference an unchanged sentence of the component's contract allows on both sides, such as a faster response within a stated budget. A behavior change is reported only with its input, its old outcome, and its new outcome named.

A behavior change is covered when a contract change in the diff, in its nearest enclosing component, states the new outcome. A `moved from` bullet also covers the source component losing that surface. A behavior in no component is covered only by a diff that creates that component's contract with the sentence. Uncovered, it is reported at priority low, one finding per directory to become a component by the Components rule, listing each behavior change with its input and outcomes. A component with a contract is measured as anywhere else from the commit that creates the contract.
