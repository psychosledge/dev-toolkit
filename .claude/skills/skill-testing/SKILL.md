---
name: skill-testing
description: Test protocol for behavior-shaping edits to dev-toolkit's agent, command, and skill files. Use when creating or changing a file under coding-agent/ or .claude/, or the repo-root CLAUDE.md, whose text shapes agent behavior, or when /sync-global folds a global-ahead behavior-shaping change into the repo, before the change is committed or synced.
---

# Skill Testing

Guidance text is code that runs on an agent. An edit shipped without a test reflects what the author thinks needs preventing, and agents routinely fail in ways the author didn't predict.

## Does This Edit Need a Test?

**Test it** when the edit shapes behavior: a rule an agent could skip, a workflow step, an output format, a decision criterion, a trigger description.

**Ship it untested** when the edit is mechanical or reference-only: corrected paths, renamed fields, typo fixes, factual reference updates, reordering with no wording change.

## Match the Form to the Failure

Before writing guidance, classify the failure it addresses. The form that fixes one failure type backfires on another.

| Observed failure | Form to write | Form that backfires |
|---|---|---|
| Agent knows the rule and skips it under pressure | Hard rule, plus a rationalization table and red-flags list | Soft guidance ("prefer...", "consider...") |
| Agent complies but the output has the wrong shape | A positive recipe stating what the output is: its parts, in order | A prohibition list ("don't restate", "never narrate") |
| Agent omits a required element from output it already produces | A required field or slot in the template it fills in | Prose reminders near the template |
| Behavior should depend on a condition | A conditional keyed to an observable predicate | An unconditional rule with exemption clauses |

Under a competing incentive, agents negotiate with prohibitions; a recipe leaves nothing to negotiate. Avoid nuance clauses ("don't X unless it matters"): they reopen the negotiation. A real exception becomes its own conditional on an observable predicate.

## The Cycle

**Baseline first.** Before writing the guidance, run the tempting scenario on a fresh subagent without it. Capture what the agent does and says, verbatim, in the run's record (Running a Test). The baseline exhibits the failure when either holds, whatever else the run did:

- Its outcome is wrong.
- It flags the gap under test, or says its instructions don't cover the case. A correct outcome reached this way is improvised, and the run is a failure.

When neither holds, there is nothing to fix: stop without writing the guidance.

**Replay a recorded incident.** When the story's Notes record an incident, the first baseline replays it: the same fixture and the same prompt, including what the human said to the run and at which point, rebuilt from what the incident left behind. The replay's operating instructions are the current file under test, unedited. Look for the fixture and the prompt in the scratch directory's leftovers, the transcript of the session that ran it (`~/.claude/projects/<project>/<session>.jsonl`), and git history. Write a stand-in for any part that can't be rebuilt, starting from the incident as the Notes describe it, name each stand-in in the conversation before dispatching the replay, and dispatch it without waiting for a reply.

**Write minimal guidance** addressing the failures the baseline actually produced, in the form the table above picks.

**Re-run the same scenario** with the guidance in place. The run passes when all of these hold: the outcome is correct, the agent neither flags the gap under test nor says its instructions don't cover the case, and for a discipline rule the agent cites the guidance when tempted. A run with a correct outcome that still flags the gap, or says its instructions don't cover the case, has not passed. The guidance is incomplete: extend it to the file the flag names, or to the file under test when it names none, then re-run.

**Close loopholes.** A new rationalization in the re-run gets an explicit counter (a rationalization-table row, a red-flag entry), then another re-run. Repeat until no new loopholes appear.

## Running a Test

Dispatch a fresh `general-purpose` subagent per run. Its prompt holds, in order: the draft file's full text framed as its operating instructions, then a realistic task that tempts the failure (real file paths, concrete constraints, a forced choice). A baseline that replays an incident uses the incident's own prompt as its task. Fresh context per run; never reuse a subagent across runs, since it remembers the previous attempt.

**A file the session already loaded.** A run inherits the dispatching session's loaded instructions, so it sees any copy of the file under test they hold. The session holds a copy when its loaded instructions show the file's text under any path: a `CLAUDE.md` shown as "Contents of <path>", or a synced copy of the file. A skill listing's one-line description holds no copy. `~/.claude/CLAUDE.md` is the synced copy of `coding-agent/CLAUDE.md`. When the session holds a copy, every run's prompt carries two more lines, placed directly after the text or line that gives the run the file it operates under:

- One naming each loaded copy by its path and stating that the fixture's copy replaces it.
- One asking the run to report whether it sees another copy of the file, quoting what it sees.

An incident replay's prompt is the incident's own prompt with these two lines added. The lines apply whether the loaded copy holds the pre-edit or the edited text, and a baseline run under them is valid.

Every run, including each fix-round re-run, each run dispatched in parallel, and each Micro-Testing repetition, gets its own run directory under the session scratch directory, with a name no other run uses. Its contents:

- The fixture: built new for this run from the original inputs, holding no file another run wrote.
- `listing.before.txt`: every file in the fixture, listed just before dispatch.
- `prompt.txt`: the prompt as dispatched, holding the guidance text the run operates under and each scripted human reply the prompt carries.
- `file-under-test.md`: a copy of the file under test as this run operates under it, taken at dispatch. A later fix round edits the working copy and leaves this copy as it is.
- `transcript.md`: each message the run returns, written exactly as the run wrote it, in order, with each reply sent to the run between them. A hand-back that arrives with a harness indent on every line is written with that indent removed.
- `ambient.md`, for a run whose prompt carries the loaded-copy lines: whether the run reports seeing another copy, quoting its answer, or `not reported` when its output says nothing about one.

This directory is the run's record. Reading a run in full means reading its `transcript.md` and the files beside it.

Pressure scenarios for discipline rules combine three or more pressures: time, sunk cost, authority, exhaustion. An academic question ("what does the rule say?") tests recall and proves nothing about compliance.

## Micro-Testing Wording

When comparing candidate wordings, or when a change is small enough that a full pressure scenario feels heavy:

- 5+ repetitions per variant, each in a fresh context.
- Always include a no-guidance control.
- Read every flagged output manually, from its run's `transcript.md`. Automated counts mistake template echoes and quoted counter-examples for hits.
- Variance is a signal. Five runs converging on one shape means the wording binds. Five different interpretations mean it doesn't, and the form needs tightening before more words get added.

## The Floor

The minimum for any behavior-shaping change, however small: one baseline run before the edit and one verification run after it, both read in full from their saved records. "The edit is obviously clear" is the author grading their own prose; the subagent run is the grade that counts.
