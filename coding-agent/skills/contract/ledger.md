# Contract Ledger

## Format

This is opt-in by design, including on a repo several people work in. Nothing here assumes the rest of a team is maintaining it. A partially-adopted Contract is still useful, and the coverage metric below exists specifically to report that honestly instead of implying completeness that isn't there.

### What belongs in it

Not every acceptance criterion is Contract material. A criterion describing one-off story behavior ("the button shows a spinner while loading") stays in that story's own plan. A criterion describing a durable invariant the system must keep holding regardless of which story touches it next (a latency budget, an idempotency guarantee, an ordering requirement, a security boundary) belongs in the Contract.

Functional and non-functional obligations both qualify. Non-functional ones are the ones most likely to have no other home, since nothing about a type signature states a latency budget.

### Schema

One row per obligation, in the file at the declared location:

```
| ID | Obligation | Type | Enforced by | Status | Added |
|----|-----------|------|-------------|--------|-------|
| C-001 | Fetching a user profile completes in <150ms at p99 | non-functional | test/profile.perf.test.ts > profile fetch > completes under 150ms at p99 | met | Slice 2, 2026-10-28 |
| C-002 | A duplicate webhook delivery is a no-op, not a second charge | functional | unenforced | not met | Slice 3, 2026-10-28 |
```

- **ID**: sequential, `C-NNN`, never reused once assigned.
- **Obligation**: the required behavior in prose, describing what must be true, not how it's implemented. Same rule as an ADR: no code blocks, no pasted implementation.
- **Type**: `functional` or `non-functional`.
- **Enforced by**: the identifier of the test that actually checks this obligation, in the form the test runner uses to select a single test (pytest node ID `tests/test_x.py::test_name`, JUnit `Class#method`, Jest/Vitest `file > describe > test name`), or `unenforced` if no such test exists yet. Name the test, not a line number, so edits elsewhere in the file don't make the reference stale.
- **Status**: `met` (enforced and currently passing) or `not met` (enforced but currently failing, or still `unenforced`).
- **Added**: the slice or story that introduced it, and the date.

A superseded obligation gets a `Superseded by C-NNN` note in its own Status cell instead of being deleted. The file is a versioned record, and git history alone isn't a substitute for an in-file trail when an obligation was explicitly replaced rather than just edited.

Where the repo's checks can run it, add a guard test that reads the Contract file and fails when an `Enforced by` identifier no longer resolves to a collected test, so a renamed or deleted test breaks the build.

On first adoption, write this header at the top of the file, before the table:

```
Obligations introduced through this workflow. Not a claim of full system coverage.
```

### Contract coverage

Report it as:

```
Contract coverage: <obligations with Status: met> / <total obligations recorded>
```

This is obligation-level coverage of what's recorded in the file, not a claim about the share of the whole system's behavior. Measuring true system-wide coverage would need static analysis this toolkit has no way to perform. State the number with that scope every time it's reported rather than rounding it up to sound more complete than it is.

### Contract-first bug fix order

When a production bug surfaces in a repo with the Contract enabled, the obligation comes before the test:

1. Add the missing obligation to the Contract, `Enforced by: unenforced`, `Status: not met`.
2. Write the regression test.
3. Confirm the test fails for the right reason before any fix lands.
4. Fix the code.
5. Update the obligation: `Enforced by: <test identifier>`, `Status: met`.

A bug found in code with the Contract enabled means the Contract was missing something, not just that a test was missing.

## Planner

**Contract candidate rule:** if the preloaded `contract` skill resolves this repo as enabled, check each acceptance criterion against what the skill says belongs in the Contract, a durable invariant the system must keep holding regardless of which story touches it next, not one-off behavior for this story alone. Annotate a qualifying criterion with `(contract candidate)`. This is a flag for the architect to propose as a Contract row in its ADR and for the coder to add to the Contract file once that ADR is approved, not an instruction to write the Contract yourself, that isn't the planner's job.

When the plan creates the repo, there's no CLAUDE.md to resolve yet, so ask the human whether the new repo adopts the Contract and apply this rule to their answer.

## Architect

If the preloaded `contract` skill resolves this repo as enabled, read the Contract file before drafting any design. Treat obligations touching this area as fixed constraints on the options you propose. Propose a Contract row for each durable invariant, functional or non-functional, as the skill's "What belongs in it" defines one, from three sources: a new invariant your recommended option introduces, a criterion the plan annotates `(contract candidate)`, and a requirement the human confirmed under Unwritten Requirements. A confirmed requirement that becomes a row keeps its Required tests entry. Rows never get a question of their own.

Record each proposed row in the ADR's Contract rows section with its ID, obligation and type. Add rows from confirmed requirements when you revise the ADR after the human's answer. Don't write rows to the Contract file. The ADR is persisted before the human approves it, and the Contract only holds obligations from approved designs. The coder writes approved rows to the Contract file.

Add this section to the ADR template, after Required tests:

```
### Contract rows (only when the preloaded `contract` skill resolves this repo as enabled and a durable invariant applies, see The Contract)
| ID | Obligation | Type |
|----|-----------|------|
| C-NNN | [the required behavior, in prose] | functional \| non-functional |
```

## Coder

If the preloaded `contract` skill resolves this repo as enabled and this slice touched a criterion annotated `(contract candidate)`, check the Contract file for its row. If the slice's approved ADR proposes a row for it, add that row to the Contract file with the ADR's ID and wording, completed: `Enforced by: <test identifier>`, `Status: met`. If no ADR proposes one because this slice never went through architect, create the row yourself in that same completed state. Either way, confirm it's recorded in the Contract file with a real, passing test as `Enforced by` before reporting back. An obligation that only exists in code, with nothing recorded in the Contract, didn't make it through the exhale.

If the preloaded `contract` skill resolves this repo as enabled, the obligation comes before the test, per the skill's Contract-first bug fix order:
1. Add the missing obligation to the Contract, `Enforced by: unenforced`.
2. Write a regression test that reproduces the bug (it should fail for the right reason).
3. Fix the bug.
4. Verify the regression test now passes, then update the obligation to `Enforced by: <test identifier>`, `Status: met`.
5. Check related functionality still works.

## Verifier

- For every criterion in this slice annotated `(contract candidate)`: confirm it's recorded in the Contract file with `Enforced by` pointing at a real, passing test. Flag a candidate with no Contract entry, and a Contract entry whose `Enforced by` test doesn't exist or doesn't pass.
- Compute contract coverage per the skill's definition and report it in the Verification Report.

**Populating the Contract section** (only when the preloaded `contract` skill resolves this repo as enabled; otherwise omit the section from the report entirely):
1. Read the Contract file at its declared location.
2. For each `(contract candidate)` criterion in this slice, confirm it has a corresponding row with a real, passing `Enforced by` test.
   With no slice plan, there are no `(contract candidate)` annotations. Instead, name each obligation the diff introduces that is as durable as an existing Contract row and has none, with the tests that already enforce it, as a recommendation. Report candidates covered as `n/a (no plan)`.
3. Compute contract coverage per the skill's definition.

Add this section to the Verification Report, after Comment Audit:

```markdown
## Contract
- Contract candidates covered: N/M
- Contract coverage: X/Y obligations met (obligation-level, not system-wide)
```

Contract row IDs another branch also claims are never findings, because whoever merges second resolves them.
