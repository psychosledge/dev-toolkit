# Missing tests are written by default at review

## Summary

When this story is done, a developer reviewing a change finds every break in the changed code that no test would catch already queued for a new test, and skips one only with a stated reason.

## Background

The test check also finds breaks no test would catch, the gaps where a wrong change could ship unnoticed. Today only the person writing the code reports them. In step-by-step mode they show once and then vanish, and the independent reviewer never looks for them. A gap like that is a bigger risk than a redundant test.

## What needs to happen

- The independent reviewer reports uncaught breaks, alongside the code writer
- Uncaught breaks in the changed code join the review's fix list by default
- Each new test proves itself against its break: it fails with the break in place and passes once the break is undone
- A break with no visible effect can be skipped with a one-line reason
- Uncaught breaks in code the change doesn't touch are recorded for later
- In step-by-step mode they reach review. In the autonomous modes they stay out of each slice's fix loop and arrive at the whole-branch review

## Notes

- "Break" means a mutant. "Uncaught" means the coder's uncaught: lines, which the verifier doesn't produce today.
- Today /slice shows uncaught: lines and drops them. /auto-slice records them under Deferred findings.
- Writing the test, failing it against the applied mutant, then restoring the code counts as the test's red step. The coder's "test written after the implementation skips RED" reasoning no longer applies to these tests.
- "No visible effect" is a mutation that leaves behavior the same (logging, caching, dead branches). The Born-at-ZAR case study tests this by asking whether a reimplementation would break the test.
- Uncaught breaks outside the diff follow the existing pothole rules.
- Files likely: coding-agent/skills/kill-matrix/SKILL.md, agents/coder.md, agents/verifier.md, commands/slice.md, commands/code-review.md, commands/auto-slice.md.
- Shares files with "Redundant tests are removed by default at review" and "Broad tests are split into focused ones".
- Behavior-shaping, so skill-testing applies.

## Acceptance criteria

- A developer at review sees each uncaught break in the changed code already queued for a new test.
- Each new test written for a break is shown failing with the break in place and passing once it is undone.
- A break with no visible effect leaves the list marked skipped, with a one-line reason the developer can read.
- An uncaught break in code the change didn't touch is recorded for later and isn't fixed in this review.
- The review's list includes uncaught breaks the independent reviewer found, even when the code writer reported none.
- In step-by-step mode, an uncaught break found while writing a slice still appears at review.
- In the autonomous modes, uncaught breaks don't stop or extend a slice, and they appear at the whole-branch review.
- A developer can drop a queued new test by calling out its number, like any other queued fix.
- Each queued new test names the break it targets, so the developer can judge it before fixes run.

## Out of scope

- Writing tests for breaks in code the change doesn't touch
- Requiring a minimum mutation score for a change to merge
- Adding mutation-testing tooling to repos that lack it
Everything else: out
