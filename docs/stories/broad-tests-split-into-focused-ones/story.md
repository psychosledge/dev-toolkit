# Broad tests are split into focused ones

## Summary

When this story is done, a developer reviewing a change finds any new test that checks several behaviors queued to be split into one focused test per behavior, so a failing test points straight at what broke.

## Background

A test that checks several behaviors at once fails without saying which behavior broke, runs slower, and can hide one failure behind another. Today nothing asks for one behavior per test, so broad tests come straight out of the code writer's own test-first work. Splitting one needs no new mechanism: write a focused test for each behavior the way missing tests are written, and the broad test then becomes redundant and leaves the way redundant tests do.

## What needs to happen

- The code writer writes one test per behavior
- The independent reviewer flags a new or changed test that checks more than one behavior, listing the behaviors only it covers
- That flag joins the review's fix list by default
- The fix writes a focused test for each listed behavior, proven against a break the way missing tests are
- Once the focused tests exist, the broad test is queued for removal by the redundancy rules
- Broad tests in code the change doesn't touch are recorded for later

## Notes

- Depends on "Missing tests are written by default at review" (proving a test against a break) and "Redundant tests are removed by default at review" (focused over broad). Plan after both land.
- One behavior: a single requirement the test name can state as one sentence, the same definition card 1 uses.
- Neither coder.md nor verifier.md asks for one behavior per test today.
- Contract tests stay protected under the contract skill's Protected contract tests.
- Broad tests outside the diff follow the existing pothole rules.
- Files likely: coding-agent/agents/coder.md, agents/verifier.md, skills/kill-matrix/SKILL.md, commands/code-review.md.
- Behavior-shaping, so skill-testing applies.

## Acceptance criteria

- A developer reading the tests a slice wrote finds each one checking a single behavior its name states.
- A developer at review sees each new or changed test that checks several behaviors queued to be split, with the behaviors only it covers listed.
- Each focused test written in a split is shown failing with its break in place and passing once the break is undone.
- After a split, the broad test is queued for removal.
- A broad test in code the change didn't touch is recorded for later and isn't split in this review.
- A developer can keep a broad test unsplit by calling out its number.
- In the autonomous modes, split flags from every slice arrive queued at the whole-branch review.

## Out of scope

- Splitting broad tests in code the change didn't touch
- Splitting contract tests
- Rewriting focused tests that already exist
Everything else: out
