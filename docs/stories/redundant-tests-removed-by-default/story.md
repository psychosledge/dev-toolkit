# Redundant tests are removed by default at review

## Summary

When this story is done, a developer reviewing a change finds tests that catch nothing other tests miss already queued for removal, and keeps one only by saying so.

## Background

The test check already flags tests that add no protection beyond the rest of the suite, but the flag leads nowhere. The test stays unless the developer notices a choice exists and speaks up, and nothing tells them a choice exists. Redundant tests pile up and slow every run. The principle the check comes from keeps a test only if it catches something no other test catches. Applied naively, the same check also favors broad tests over focused ones and can flag both copies of a duplicate.

## What needs to happen

- Flagged tests join the review's fix list by default, the way weak comments already do
- Each flag names the test that already catches what the flagged test checks
- A stated keep order decides which of two overlapping tests stays, with focused tests winning over broad ones
- Removal candidates are chosen so that removing all of them together loses nothing the suite caught before
- When a flag first appears during a slice, it says the decision happens at review
- Removal happens only during review fixes, never while the code is being written

## Notes

- Reverses the landed testing-safeguards-on-every-repo criterion "A flagged test is only removed when the developer agrees."
- Source: impatientprogramming.org Rule 26, listed under Linked sources in reference/README.md.
- Model: comment-audit Remove verdicts, queued as fix-now at /code-review consolidation.
- Contract-test candidates already use the "no unique kill beyond <test>" line shape. Ordinary candidates adopt it.
- Keep order when tests catch the same breaks, first difference wins: contract test over ordinary; focused (checks one behavior) over broad; tests through the public interface over tests that reach internals; name states the behavior checked; cheaper to run; existing test over the slice's new test.
- One behavior: a single requirement the test name can state as one sentence.
- Candidates are picked one at a time, weakest by the keep order first, each against the suite with earlier candidates already removed.
- Files likely: coding-agent/skills/kill-matrix/SKILL.md, agents/coder.md, agents/verifier.md, commands/slice.md, commands/code-review.md, commands/auto-slice.md.
- Shares files with "Missing tests are written by default at review" and "Broad tests are split into focused ones".
- Behavior-shaping, so skill-testing applies.

## Acceptance criteria

- A developer at review sees each redundant test already queued for removal, and keeps one by calling out its number.
- Each flagged test names the other test that already catches what it checks.
- No test is removed before the developer has seen the review's fix list.
- A flag shown during a slice says it will be decided at review.
- The default holds whether the check ran a mutation-testing tool or read the code by hand.
- When two tests catch exactly the same breaks, only one is queued for removal, and a stated rule picks which one stays.
- Removing every queued test together never leaves a break uncaught that the suite caught before.
- The test each flag names as already covering it is never itself queued for removal.
- When focused tests together catch everything a broader test catches, the broader test is the one queued for removal.
- A test that checks one behavior is never queued for removal only because a test checking several behaviors also catches its breaks.
- In the autonomous modes, flagged tests from every slice arrive already queued for removal at the whole-branch review.
- After removals, the developer sees the remaining tests pass before being asked to commit.

## Out of scope

- Removing tests without the developer seeing the review's fix list
- Adding mutation-testing tooling to repos that lack it
- Changing how contract tests are protected from removal
- Splitting broad tests into focused ones (story: Broad tests are split into focused ones)
Everything else: out
