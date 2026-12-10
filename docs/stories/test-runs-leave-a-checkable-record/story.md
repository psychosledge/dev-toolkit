# Test runs leave a checkable record

## Summary

A developer reviewing a guidance change can check every test run's claims against a saved, untouched record of that run.

## Background

Behavior-shaping edits in this toolkit are proven by subagent test runs, and the verifier and the developer judge the edit by what those runs did. Today a run's actual output lives only in session history, so checking a claim means searching for it. Runs can also start from a copy of another run's leftovers, which quietly changes what they see. Either problem makes the test evidence hard to trust.

## What needs to happen

- Every test run starts from its own new fixture.
- Every run's full output is saved next to its fixture.
- Reading a run "in full" means reading that saved record.

## Notes

- File: `.claude/skills/skill-testing/SKILL.md`, sections "Running a Test" and "The Cycle".
- Recorded incident, from Slice 2 of `explicit-scope-boundary-on-stories`:
  - The plan's AC said "the presented card is recorded," but the fixture directories held only each run's written story.md. The presented cards, gate exchanges, and readbacks existed only in subagent transcripts (`~/.claude/projects/<project>/<session>/subagents/*.jsonl`), and the verifier had to search for them.
  - One fix round copied the baseline's fixture repo, which still held the baseline's written story.md, so every run in that round saw a leftover file. The coder had to rebuild clean fixtures and rerun.
- The incident's fixtures sit under the session scratch directory `/Users/bo/.claude/jobs/a68003bf/tmp/` (`s2/`, `s2fix/`). That directory is deleted along with its job.
- Recorded incident, from Slice 9 of `explicit-scope-boundary-on-stories`: the slice tested an edit to the repo-root `CLAUDE.md`. Subagents dispatched from the session inherited the session's loaded copy, the pre-edit `CLAUDE.md` with its Light lane section, as ambient context. Verification run verify2 reported seeing that section and choosing not to apply it. The re-run told the subagent that the fixture's copy replaces any `CLAUDE.md` in ambient context.
- The later fix rounds already ran this way by hand (`s2fix7` to `s2fix10`: a fresh fixture per run, `transcript.md`, `prompt.txt`, a `story.under-test-*.md` snapshot).

## Acceptance criteria

- A test run starts from a fixture made new for it, holding nothing left over from another run.
- A run's full output is saved next to its fixture, so a reviewer finds what the run presented and how it answered without searching session history.
- Reading a run "in full" means reading its saved record.
- A run's saved record includes what the run was told: the guidance text it operated under and the scripted human replies.
- A reviewer can tell from a run's saved record which version of the file under test it ran against.
- A run testing a file the dispatching session already loaded is told that the fixture's copy replaces the loaded one, and its record says whether the run reports seeing another copy.

## Out of scope

- Cleaning up or archiving old scratch fixtures
- Changing how the verifier reviews test evidence
- Adding records for runs that already finished
Everything else: out
