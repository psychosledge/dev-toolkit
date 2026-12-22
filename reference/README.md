# Reference Material

Third-party repos vendored for study. Nothing here is synced to `~/.claude/` or executed; `/sync-global` discovery covers `coding-agent/` only.

## superpowers/

Jesse Vincent's cross-harness development methodology plugin.

- Source: https://github.com/obra/superpowers
- Snapshot: commit `22f0b463e7a5e579904dd6211a520321035526f7` (2026-11-03), `.git` removed
- License: MIT (LICENSE file in the snapshot)
- Analyzed 2026-11-04 against the coding-agent workloop. Ideas adopted from it: `systematic-debugging` skill, coder evidence rules, `skill-testing` skill, the `/plan` builder check, planner self-review with Review Focus.
- Richest files for later exploration:
  - `skills/writing-skills/` (skill TDD; `references/bulletproofing.md`, `references/testing-skills-with-subagents.md`, `references/persuasion-principles.md`)
  - `skills/subagent-driven-development/` and `skills/executing-plans/SKILL.md` (autonomous execution: ruling ledger, named stops, fix-loop caps, final whole-branch review)
  - `skills/brainstorming/SKILL.md` (Socratic requirements drawing-out, builder check, design-doc gate)
  - `skills/systematic-debugging/` supporting files (`root-cause-tracing.md`, `defense-in-depth.md`, `condition-based-waiting.md`)
  - `tests/systematic-debugging/pressure-scenarios/` (worked examples of pressure-scenario tests)

## skill-factory/

Lada Kesseler's skill-authoring workspace and the skills it produced.

- Source: https://github.com/lexler/skill-factory
- Snapshot: commit `dafc979e9d25adba45d8e4c3da3c99219b49dbf1` (2026-11-17), `.git` removed
- License: Apache-2.0 (LICENSE file in the snapshot). `docs/knowledge/writing-for-agents/` is MIT, vendored from mattpocock/skills. `docs/knowledge/anthropic-skill-creator/` carries its own LICENSE.txt.
- Analyzed 2026-12-16 against the coding-agent workloop. Nothing adopted yet.
- Richest files for later exploration:
  - `output_skills/testing/tdd/SKILL.md` and `references/zombies.md` (predictive TDD: state the expected failure or pass before every run; ZOMBIES test-case discovery; tracing a test that passed without going red)
  - `docs/knowledge/writing-for-agents/` (completion criteria, premature completion, context pointers, when to split a document)
  - `docs/create_evals-process.md` (assertions drafted before any run, pilot before fan-out, old-skill baseline)
  - `output_skills/practices/hotspots/` (git-history hotspot ranking with a do-not-refactor list)
  - `output_skills/ai/claude-code/refactoring-team/references/lenses/` (23 refactoring lenses with reviewer guides)

## ponytail/

Dietrich Gebert's "lazy senior dev" ruleset (smallest complete change), packaged for many coding-agent harnesses.

- Source: https://github.com/dietrichgebert/ponytail
- Snapshot: commit `c01848810e995f356b91dfcf5d1d24fa8c5dda67` (2026-12-14), `.git` and `assets/` (README images) removed
- License: MIT (LICENSE file in the snapshot)
- Analyzed 2026-12-05 at commit `ebd8654` against the coding-agent workloop. Nothing adopted yet.
- Richest files for later exploration:
  - `skills/ponytail/SKILL.md` (reuse ladder for the smallest complete change, "never cut" safety floor, closing line on what was skipped or not checked)
  - `skills/ponytail-review/SKILL.md` and `skills/ponytail-audit/SKILL.md` (no concrete case, no finding; scale checks against stated expected load; four-part plain-English findings)
  - `skills/ponytail-task-to-pr/SKILL.md` (task to PR with fresh-agent review rounds and a rejected-findings decisions list)
  - `skills/ponytail-debt/SKILL.md` (`shortcut:` comment markers harvested into a debt ledger, flagging markers with no upgrade trigger)
  - `benchmarks/results/2026-10-07-agentic.md` and `benchmarks/agentic/` (arm isolation, hidden checks, mutation-scored tests, blind reply judge)
  - `benchmarks/results/2026-06-17-agentic-safety.md` (bare YAGNI prompts dropping safety guards; a hook leaking into the baseline arm)

## mattpocock-skills/

Matt Pocock's small, composable engineering and productivity skills, packaged as a plugin.

- Source: https://github.com/mattpocock/skills
- Snapshot: commit `6634aff3416b6cd9cc6ac825ab68349096ff35eb` (2026-12-19), `.git` removed
- License: MIT (LICENSE file in the snapshot)
- Vendored 2026-12-22. Not yet analyzed against the coding-agent workloop. Nothing adopted yet.
- Richest files for later exploration:
  - `skills/productivity/grilling/SKILL.md` (interview in rounds: ask every question whose prerequisites are settled, each with a recommended answer; the agent looks up facts, the human makes decisions)
  - `skills/engineering/diagnosing-bugs/SKILL.md` (no hypothesis before one fast command goes red on the exact symptom; minimized repro; 3 to 5 ranked falsifiable hypotheses; tagged debug logs)
  - `skills/engineering/code-review/SKILL.md` (separate Standards and Spec reviewers, findings never merged or reranked; Fowler smell baseline)
  - `skills/engineering/tdd/` (test seams agreed before any test is written; tautological-test and mock-drift anti-patterns)
  - `skills/engineering/implement-spec/SKILL.md` (tickets as a task graph, parallel implementers in worktrees merging to one integration branch)
  - `skills/engineering/to-tickets/SKILL.md` (blocking edges between slices; expand-contract sequencing for wide refactors)
  - `skills/engineering/wayfinder/SKILL.md` (map of decision tickets for work too big for one session)
  - `skills/engineering/retro/SKILL.md` (session retrospective that prefers an automated check over a written rule)
  - `skills/engineering/pr/SKILL.md` (PR body with before/after evidence, one-way or two-way door, blast radius)
  - `skills/engineering/codebase-design/` and `skills/engineering/domain-modeling/` (deep-module vocabulary; glossary upkeep; three-part test for when an ADR is worth writing)
  - `skills/engineering/ask-matt/PHASE-BOUNDARIES.md` (decision tree for continue, clear, handoff, subagent, or compact)
  - `skills/productivity/writing-for-agents/` (same content as the copy in `skill-factory/docs/knowledge/writing-for-agents/`)

To refresh a snapshot: clone its source repo, replace its directory with the new tree minus `.git`, and update the snapshot commit and date here.

## Linked sources

Web sources the workloop draws on, kept as links and not vendored.

### Impatient Programming: XP revisited

- Source: https://impatientprogramming.org/xp-revisited/
- Related pages: https://impatientprogramming.org/rules/ (Rules 13, 20, 26, 27, 28), https://impatientprogramming.org/tools/tests-that-bite/ (mutation-testing tools for Rule 26), https://impatientprogramming.org/case-studies/born-at-zar/
- Adopted from it: the Contract's `Enabled: executable` mode, from the "The metaphor finally has a home!" section. The `kill-matrix` skill matches its Rule 26: "keep a test only if it catches something no other test catches." The pages read on 2026-12-18 never say whether a test that fails Rule 26 is removed automatically or flagged for a human.
