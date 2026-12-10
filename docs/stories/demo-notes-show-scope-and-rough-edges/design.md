# Design: Demo notes show what was left out

Carried from the `explicit-scope-boundary-on-stories` design at landing.

## Context

Every card carries an `## Out of scope` section of exclusion bullets, `Opt-out:` bullets, and a closing `Everything else: out` or `Everything else: in` line.

Under `Everything else: out`, a gap outside scope is a pothole, one line each with priority:

- **high:** the demo audience hits it walking the story's own path.
- **medium:** common use outside that path.
- **low:** needs unusual input.

The planner records potholes in plan.md's Review Focus, and `/auto-slice` records verifier potholes under plan.md `## Potholes`. `/code-review` sends the merged list to the destination named by the workloop-config `Potholes:` field: `backlog` uses the existing Sources, a path names an in-repo file, `plan only` keeps them in plan.md, `drop` records nothing beyond the run's output.

## Change spec

### coding-agent/skills/demo-prep/SKILL.md

- Per item, at most two lines: "Not in this demo:" from card exclusions, and "Known rough edges:" with at most three high-priority potholes. Omit an empty line.
- Read from story.md and plan.md when present, otherwise from the potholes destination.

## Risks

- Potholes sent to `plan only` vanish when a repo deletes story directories at landing.

## Required tests

| Requirement | Relied on by | Enforcing test |
|-------------|--------------|----------------|
| Card exclusions and potholes stay readable after the story directory is deleted at landing | demo-prep/SKILL.md Step 2, item 1 | skill-testing run: demo-prep on a landed story; asserts both lines appear |
