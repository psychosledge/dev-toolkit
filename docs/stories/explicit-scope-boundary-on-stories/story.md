# Every story states what it leaves out
Tier: core

## Summary

When this story is done, a developer agrees on a story's scope boundary at the card, and planning, review, and tracking honor it in any repo.

## Background

Story tiers default to deferring hardening into a follow-up story that the developer mostly bulk-drops. The lighter path exists only in dev-toolkit and switches off when the developer uses `/plan` as "go." The developer wants scope and overhead to shrink together in every repo, with the same quality bar on the code that gets written.

## What needs to happen

- Every story card carries a required Out of scope section, ending in "Everything else: out" or "Everything else: in." Answering "nothing" means everything is in, and the gate says so.
- The story drafter proposes nearby in-scope criteria, visibly marked as proposed for the developer to keep or cut.
- The safety floor (data loss, security, money, silent or unsafe failure) always applies unless the card opts out of a rule by name.
- Plan size follows the card. Slicing into thin increments works as today.
- Gaps outside scope become one short prioritized potholes list, sent to the repo's chosen destination. The developer pulls back what they want, with no per-item questions.
- Review keeps fixing quality problems in written code. Completeness gaps outside scope default to potholes, described as what a user would see.
- Story tiers, the drafted hardening story, and dev-toolkit's light lane retire. `/plan` is always the way in.

## Notes

- Design: `design.md` in this directory (approved brainstorm ADR, slicing correction applied).
- Files: `coding-agent/commands/story.md`, `coding-agent/agents/planner.md`, `coding-agent/agents/verifier.md`, `coding-agent/commands/code-review.md`, `coding-agent/skills/auto-slice/`, `coding-agent/skills/auto-story/`, `coding-agent/skills/tracking/SKILL.md`, repo `CLAUDE.md`. New workloop-config field `Potholes:` (`backlog`, a repo-relative path, `plan only`, `drop`).
- Migration: replace the `Tier:` line in `retire-the-ledger-contract-format/story.md`. Close the four light-lane held findings as moot. Pre-change plans need no compatibility read, since a missing `Everything else:` line reads as `in`.
- Out of scope: implied scope (`implied-scope-for-every-story`), demo-prep lines (`demo-notes-show-scope-and-rough-edges`), scaling down the builder check and walkthrough for one-slice plans, tuning the pothole priority anchors.
- Required tests: potholes never enter the autonomous fix loop; a replan doesn't redraft potholes already sent; a misspelled `Everything else:` value never waives a finding; confirm mode carries the section.

## Acceptance criteria

- A developer drafting any story sees an Out of scope section, and the card can't be approved without one.
- A developer who answers "nothing" hears back that edge cases and polish are in scope and to expect a bigger plan.
- Proposed nearby criteria are visibly marked, and any the developer cuts are gone from the saved card.
- A story marked "Everything else: out" delivers the ask and what it needs to work. Gaps outside scope arrive as one short prioritized list, and the developer can pull items back without being asked about each one.
- Data loss, a security gap, or a silent failure is still flagged as a problem unless the card opts out of that rule by name.
- A misspelled "Everything else" line never causes a real problem to go unreported.
- Typing `/plan` in any repo starts planning sized to the card, and a sliceable ask still plans as several thin slices.
- In an autonomous run, potholes never trigger fix attempts and appear in the end report.
