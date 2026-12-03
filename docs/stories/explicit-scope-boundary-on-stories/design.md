# ADR: How a story's scope is set

Added: brainstorm, 2026-12-03. Approved.

Parts owned by other stories are marked: (card 2) `implied-scope-for-every-story`, (card 3) `demo-notes-show-scope-and-rough-edges`. Everything unmarked belongs to this story.

## Context

Story scope is set by a `Tier:` field (core/hardened). dev-toolkit adds a light lane that runs when none of its three conditions hold. Condition 3 ("the developer invoked /plan") fires because the developer uses /plan as "go." Core-tier deferrals land in a drafted hardening story, and the developer bulk-drops deferred items, so the default overshoots.

## Decision: What sets a story's scope

| Option | Summary | Key cost |
|--------|---------|----------|
| A: Named levels | Quick/Standard/In depth on the card, default in workloop-config | The level must rule on unlisted gaps; "adjacent vs edge" becomes a verifier judgment |
| B: Two settings | Tier for scope plus a declared lane for ceremony | Two settings that never vary independently in practice |
| C: Explicit boundary | Required Out of scope section ending `Everything else: out` or `in`, plus the floor and implied scope; no tier | The /story gate absorbs the adjacent-vs-edge judgment; touches nine files |
| D: Fix the trigger only | Delete light-lane condition 3; keep tiers | Light paths stay dev-toolkit only; hardening-story overshoot remains |

**Chosen: C.** It replaces two settings and a lane with one card section the downstream agents read mechanically. The scope promise is visible on each card, and judgment sits at the gate where the developer makes it. It fails if the gate is routinely skimmed: with `Everything else: out` as the default, a skimmed gate under-delivers silently.

## Decision: Where implied scope lives (card 2)

| Option | Summary | Key cost |
|--------|---------|----------|
| A: Repo CLAUDE.md section | Team-shared `## Implied scope` | Client CLAUDE.md files aren't the developer's to edit |
| B: workloop-config memory | Personal list, required, may be empty | A team rule stored as a personal fact |
| C: Read existing CLAUDE.md conventions | Extend planner.md:65 to the story's own repo | Convention prose isn't written as new-work rules |

**Chosen: B.** Only the developer runs the workloop, and client CLAUDE.md files aren't theirs to change. Option C survives as an opt-in pre-fill when the list is first set up.

## Decision: Where gaps outside scope go

| Option | Summary | Key cost |
|--------|---------|----------|
| A: Hardening story | Today's core-tier draft | Overshoots; contents get bulk-dropped |
| B: Disposition pass per gap | Today's tracking batch for every gap | Chatty; gets bulk-answered |
| C: Potholes list | Short prioritized list to the repo's destination, no per-item confirmation, developer pulls back zero or more | Disposition-batch dedup runs only on pulled-back items |

**Chosen: C.** It matches observed behavior: most gaps are dropped, a few get pulled back. It fails if dropped potholes return as untraceable stakeholder bugs; a backlog destination guards against that.

## Decision: How the path is entered

| Option | Summary | Key cost |
|--------|---------|----------|
| A: Keep light-lane conditions | Delete condition 3 only | Light path stays dev-toolkit only |
| B: /plan always | Plan size follows the card; light lane removed | One-slice stories still run the builder check |

**Chosen: B.** /plan already works as "go." dev-toolkit's skill-testing steps remain its test slot under "Working in this repo."

## Consequences

- `Tier:`, both tier dispositions, the hardening-story draft, the verifier's `Deferred per plan` section, and the dev-toolkit light lane are removed.
- Every card carries an Out of scope section. The /story gate gets heavier; planning and review get more mechanical.
- The floor can be opted out of only explicitly, by name.
- system-audit's Tier 1/2/3 is unrelated and untouched.

## Change spec

### coding-agent/commands/story.md

- Remove the Tier field (story.md:46), the tier question (story.md:26, 67), and the written `Tier:` line (story.md:68).
- Add an **Out of scope** section after Acceptance criteria:
  - Zero or more exclusion bullets, specific or vague.
  - Zero or more `Opt-out:` bullets, each naming one floor or implied rule, with a reason.
  - Exactly one closing line: `Everything else: out` or `Everything else: in`.
  - Required on every card. Drafted with `Everything else: out`.
- The drafter proposes in-scope lines adjacent to the ask as extra criteria, each ending `(proposed)`. At the gate each is kept (marker removed) or cut. A written story.md contains no `(proposed)` marker.
- "Out of scope: nothing" writes no bullets plus `Everything else: in`, and the gate reads it back: "Edge cases and polish are in scope; expect a bigger plan."
- Approval requires the section.
- Confirm mode: the pointer story.md carries the Out of scope section under the `Ticket:` line. The confirm output adds the section as a paste-ready block for the ticket; pasting it is the developer's call.
- (card 2) The gate adds one line, `Implied: <rules from workloop-config, or none>`. A missing `Implied scope:` field is raised per global CLAUDE.md "Project Config Memory," directly-invoked branch, with an opt-in pre-fill from the repo's documented conventions.

### coding-agent/agents/planner.md

- Step 1: replace the tier read (planner.md:43) with reads of the Out of scope section and its `Everything else:` line. A story.md with no Out of scope section gets one drafted at the plan gate, every line marked `(awaiting the developer's answer)`; a legacy `Tier: hardened` drafts `Everything else: in`, anything else drafts `out`. (card 2) Also read the workloop-config `Implied scope:` field.
- Step 3 (planner.md:53-56): keep the wording. Replace only the tier sentence in item 2 with: error handling and edge cases get criteria only when the floor, an implied rule, or `Everything else: in` puts them in scope. Story scope is the literal ask plus blockers plus the card's other criteria; a blocker is work without which an acceptance criterion can't pass, and it lands in whichever slice needs it.
- (card 2) Guardrail mapping (planner.md:65) also runs on every story for implied scope: each implied rule the story's code path touches maps to the slice that implements it, or to the card's matching `Opt-out:` line.
- Failure-mode sweep (planner.md:127-141). Each swept mode gets one disposition:
  - `covered: Slice N` when the floor, an implied rule, a card criterion, or `Everything else: in` puts it in scope.
  - `excluded` when a card exclusion covers it.
  - `opted out: <rule>` when an `Opt-out:` line names its rule.
  - `pothole (<high|medium|low>)` for everything else under `Everything else: out`.
  - `out of scope: pre-existing` and the known-issue path stay as today.
- Floor test: the catastrophic test (data loss, a crossed security boundary, money moving) plus loud vs silent. A silent or unsafe failure is in scope.
- Delete the hardening-story draft (planner.md:141).
- Item 4 (planner.md:143) runs the disposition pass only for known issues and potholes pulled back at the gate.
- plan.md header (planner.md:150): replace `Tier:` with `Everything else: <out|in>` and (card 2) `Implied: <rules applied, or none>`.
- Gate (planner.md:160): drop the core-tier covered/deferred framing. Present potholes as one short prioritized list; the developer pulls back zero or more, each into scope (becomes `covered`) or to the destination.

### coding-agent/agents/verifier.md

- Replace tier resolution (verifier.md:167) with a scope read: `Everything else:` from plan.md, exclusions and opt-outs from story.md, (card 2) `Implied:` from plan.md. A missing or unrecognized `Everything else:` value reads as `in`, noted at the top of AC Verification.
- Findings: an unmet criterion, a quality defect in written code, a floor breach, (card 2) a breach of an implied rule not opted out.
- Under `Everything else: out`, a completeness gap outside those goes in a new `## Potholes` section, one line each with priority:
  - **high:** the demo audience hits it walking the story's own path.
  - **medium:** common use outside that path.
  - **low:** needs unusual input.
- Potholes are excluded from Issues, blockers, and the quality rating. A gap matching a card exclusion isn't reported.
- Under `Everything else: in`, completeness gaps are Issues.
- `## Potholes` replaces `## Deferred per plan` (verifier.md:189, 219-221).

### coding-agent/commands/code-review.md

- The `fix now` default (code-review.md:149) stays for quality findings.
- A completeness finding outside scope defaults to `pothole`, worded as what a user would see, with a rough size.
- Step 3b (code-review.md:219) stays for explicit defers only.
- A new step before commit merges the verifier's and the review's potholes into one list and sends it to the destination without per-item confirmation. The disposition pass runs only for pulled-back items.

### auto-slice and auto-story

- auto-slice.md:58 records verifier potholes under `## Potholes` in plan.md. They never enter the fix loop. The end report (auto-slice.md:78, auto-story.md:36) lists them.

### coding-agent/skills/tracking/SKILL.md

- Remove the hardening-story fallbacks (tracking:181, 189). A failed source read keeps the potholes in plan.md and tells the developer.
- Add a Potholes paragraph. Destination is the workloop-config `Potholes:` field: `backlog` uses the existing Sources, a path names an in-repo file, `plan only` keeps them in plan.md, `drop` records nothing beyond the run's output. A missing field is asked once per the directly-invoked config pattern.
- The Recording rule (tracking:214-222) adds `pothole (...)` as a token whose annotations seed a replan, as `deferred: hardening story` does today.

### coding-agent/skills/demo-prep/SKILL.md (card 3)

- Per item, at most two lines: "Not in this demo:" from card exclusions, and "Known rough edges:" with at most three high-priority potholes. Omit an empty line.
- Read from story.md and plan.md when present, otherwise from the potholes destination.

### workloop-config schema

- `Potholes:` one of `backlog`, a repo-relative path, `plan only`, `drop`.
- (card 2) `Implied scope:` a bullet list of rules, or `none`. Required.
- Both follow global "Project Config Memory."

### Repo CLAUDE.md (dev-toolkit)

- Delete the Light lane section (CLAUDE.md:31-58).
- Rewrite "Failure-mode sweep findings" for potholes. dev-toolkit's `Potholes:` is `docs/held-findings.md`, in its existing entry format. "Does guidance state a step that produces the failure" sets priority: yes is high, silent is low.

## Migration

- Replace `Tier: core` in `retire-the-ledger-contract-format/story.md` with an Out of scope section ending `Everything else: out`, in the landing commit.
- Close these held findings as moot in the landing commit: "Light lane limited to dev-toolkit," "Light lane edit outgrows the lane," "Light lane path at /story's closing offer," "Planner pre-planning questions without a recommendation."
- Plans written before the change need no compatibility read. A missing `Everything else:` line reads as `in`, so completeness gaps surface as Issues.

## Risks

- A skimmed gate under-delivers silently. Mitigation: `(proposed)` lines and the required section.
- Out of scope sections bloat. Mitigation: list only exclusions a reader would otherwise assume were included.
- The implied-scope list rots; it's personal memory with no review path.
- Floor opt-outs get copied card to card; each is visible on its card.
- Potholes sent to `plan only` vanish when a repo deletes story directories at landing.

## Settled points

- Pre-fill of implied scope from repo conventions is opt-in (card 2).
- No compatibility read for pre-change plans.
- Builder check and walkthrough scale-down for one-slice plans is out of scope.
- Confirm mode: the pointer story.md is the source; the ticket gets an optional paste-ready block.
- No "fold in" destination value. Pulling a pothole back into scope is fold-in.
- Pothole priority anchors get tuned after real use.

## Required tests

| Requirement | Relied on by | Enforcing test |
|-------------|--------------|----------------|
| No verifier pothole enters the capped fix loop; each is recorded under plan.md `## Potholes` and appears in the end report | auto-slice.md:56-60, auto-story.md:26, 36 | skill-testing run: /auto-slice on an `Everything else: out` story whose code leaves empty input unhandled; asserts one pothole recorded, zero fix-loop iterations for it |
| A replan seeds pothole matching from earlier annotations, so already-sent potholes aren't redrafted | tracking/SKILL.md:219-222 | skill-testing run: replan of a story whose potholes went to a backlog file; asserts each matches its existing entry |
| A missing or unrecognized `Everything else:` value never waives a finding | verifier scope read | skill-testing run: verifier on a plan with `Everything else: outt`; asserts the completeness gap lands in Issues with the value noted |
| A confirm-mode story.md carries the Out of scope section | planner Step 1 | skill-testing run: /story in confirm mode on a ticket; asserts the pointer file has the section and an `Everything else:` line |
| (card 3) Card exclusions and potholes stay readable after the story directory is deleted at landing | demo-prep/SKILL.md:34 | skill-testing run: demo-prep on a landed story; asserts both lines appear |
