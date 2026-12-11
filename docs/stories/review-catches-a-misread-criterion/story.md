# Review catches a misread criterion

## Summary

When this story is done, a developer's slice review flags a criterion the coder misread, even when the slice's tests and code agree with each other.

## Background

The coder reads each acceptance criterion once and writes both the tests and the code from that reading. A misreading goes into both, the tests pass, and review today checks that tests exist for each criterion. A second independent reading of the criterion is what would catch it.

## What needs to happen

- Run a baseline first: give today's reviewer a slice whose tests and code share a plausible misreading of one criterion, and record whether it is caught.
- If the baseline misses it, the reviewer writes down what each criterion should look like to a user before it reads the coder's tests, then compares.
- A mismatch between that reading and the tests is reported as a finding against the criterion.

## Notes

- Files: `coding-agent/agents/verifier.md`, Step 1 and Acceptance Criteria Verification.
- Follows the `skill-testing` skill. The baseline fixture is a slice with one ambiguous criterion, and tests and code that agree on the wrong reading.
- If the baseline shows the reviewer already catches it, the story closes with the baseline recorded and no edit.

## Acceptance criteria

- A recorded test run shows whether review today catches a criterion that the tests and code both misread.
- A slice whose tests and code share a misreading of a criterion gets a review finding naming that criterion.

## Out of scope

- A separate test-writing agent
- Criteria whose wording supports both readings equally, where the fix is rewording the criterion at planning
Everything else: out
