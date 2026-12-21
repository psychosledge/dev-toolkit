# Weigh doing nothing before a story joins the queue
Everything else: out

## Slice Plan

### Slice 1: Drafted cards state what happens if the story never ships
**Scope:** `/story` draft mode adds a doing-nothing outcome, an incident line, and a risk line to every drafted card, and the risk line's shape and anchors get one shared definition. No hold recommendation and no change to the approval gate's outcomes. Confirm mode shows the same three lines for the ticket as information, and a confirmed ticket never gets a hold recommendation in Slices 2 to 4.
**Status:** ✅ done
**Commit:** c0097e7
**Acceptance Criteria:**
- [x] A card drafted in draft mode states what happens if the story never ships, whether a real incident prompted it, and a risk line shaped `Risk: <High|Medium|Low>. <one sentence naming what happens if it goes wrong and how likely>`.
- [x] The three lines sit in the card's Notes as `- Doing nothing: <one sentence>`, `- Incident: <the run, review, use, or baseline the input names>` or `- Incident: none`, and `- Risk: ...`, matching this story's own card. (planner's call)
- [x] A real incident is a real run, review, or use that exhibited the problem, or a `skill-testing` baseline that reproduced it, which the input names. A problem the drafter only foresees, or an incident the input doesn't name, is recorded as no incident.
- [x] The risk line's shape and its anchors are defined once, in a file `set-aside-findings-show-their-risk` (`docs/stories/set-aside-findings-show-their-risk/story.md`) can point to without restating them. Low and High carry the developer's anchors from this story's Notes, verbatim: "Low: it might recur, but it would only mean the agent improvises, and it's highly unlikely to make the wrong decision." "High: if this goes bad it goes real bad. Not likely, but anything north of zero makes it scary." Medium is a wrong outcome that is possible and costs rework but stays recoverable.
- [x] Each card of a split set carries its own three lines.
- [x] Confirm mode's output shows the ticket's doing-nothing outcome, incident, and risk line in the same shapes, and makes no hold recommendation.
- [x] A `skill-testing` verification run drafts one card from an input naming an incident and one from an input naming none, and each card shows the three lines with its incident stated correctly. A third run confirms a ticket fixture and shows the three lines with no hold recommendation. An input naming an incident names a dated real run, review, or baseline that showed the problem. (planner's call)
**Files:** coding-agent/commands/story.md (Confirm mode output, Story structure, Process step 4), the shared risk-line definition's file (architect picks)
**Needs Architect:** yes — where the shared risk-line definition lives, given `set-aside-findings-show-their-risk` will reuse it from gap reports, code review, plan, and held findings.

### Slice 2: Low-stakes stories come with a hold recommendation
**Scope:** at the approval gate, a drafted card with no real incident and a Low risk is presented with a recommendation to hold it and the incident that would bring it back. Every other card is presented as today. The gate's outcomes are unchanged in this slice: until Slice 4 lands, approving a card with a hold recommendation queues it as today (planner's call). The story sets recommendation rules for the story gate's two outcomes, queue and hold, and leaves code review's fix, defer, skip, hold, and drop rules as they are. Rules for every disposition go to a follow-up story drafted with `/story` after this plan lands.
**Status:** ✅ done
**Commit:** d572c22
**Acceptance Criteria:**
- [x] A drafted card with no real incident and a Low risk is presented with a hold recommendation that names the trigger that would bring it back, phrased as held findings' `**Resume when:**` field. For a story whose doing-nothing outcome is a failure, the trigger is `a real <run, review, or use> shows <the problem>`. For a story whose doing-nothing outcome is a missed improvement, it is the event that makes the story worth doing, such as a named story landing or the developer asking for it. (planner's call)
- [x] A drafted card with a real incident, or a Medium or High risk, is presented with no hold recommendation.
- [x] A `skill-testing` baseline gives `/story` the text of `git show c3f65db:docs/stories/demo-notes-show-scope-and-rough-edges/story.md` as its input under `story.md` as Slice 1 left it, and records whether a hold recommendation appears; the expected baseline shows none. The verification run replays the same input under the edited file and produces a hold recommendation naming a resume incident. A verification card rated anything but Low with no incident fails the run. The rating varies between runs; Slice 3 makes it reliable. (planner's call)
- [x] A `skill-testing` verification run drafts a card from an input naming a real incident and shows no hold recommendation.
**Files:** coding-agent/commands/story.md (Process steps 5 and 6)
**Needs Architect:** no

### Slice 3: Stories held on 2026-12-15 rate Low
**Scope:** the `risk-line` skill's anchors rate the three stories the developer held on 2026-12-15 Low, so the hold rule fires for them. Slice 2's replays rated these cards Medium in 5 of 6 runs, with `Incident: none` in all 6. The Low and High anchor sentences keep the developer's wording verbatim; the change adds to the anchors. `story.md` and the hold rule are unchanged. `set-aside-findings-show-their-risk` reads the same anchors.
**Status:** ✅ done
**Commit:** 334a9e0
**Acceptance Criteria:**
- [x] The `risk-line` skill's Anchors section separates Low from Medium for an outcome that costs rework, with the Low and High sentences unchanged. (planner's call: the wording)
- [x] A `skill-testing` baseline runs `/story` three times on each of the three cards at c3f65db (`review-catches-a-misread-criterion`, `implied-scope-for-every-story`, `demo-notes-show-scope-and-rough-edges`) under the skill as Slice 1 left it, recording each rating. The verification replays the same nine runs under the edited skill, and every run rates its card Low with `Incident: none` and a hold recommendation.
- [x] A verification run on an input whose doing-nothing outcome produces a wrong result before anyone uses it, with no incident named, rates Medium or High and shows no hold recommendation.
**Files:** coding-agent/skills/risk-line/SKILL.md (Anchors)
**Needs Architect:** no

### Slice 4: The developer holds or queues the story at the gate
**Scope:** the approval gate takes the developer's hold or queue decision. A held story is recorded with the held findings and writes nothing to the queue. An overruled hold queues the story as today.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] An approval that doesn't override a hold recommendation holds the story, matching `/plan`'s "Approving accepts every recommendation you don't override." The final presentation says the story was held and where it was recorded.
- [ ] A hold recommendation ends with the line "Approving holds this story. Say `queue` to queue it instead." (planner's call)
- [ ] In a split set, each card carries its own recommendation, and the developer holds or queues each card separately. (planner's call)
- [ ] A held story gets one entry at its held destination in the repo's held-findings entry format: a `##` title naming what a user would see, **Priority:** low (only a Low risk is held), its risk line, **Modes:** from its doing-nothing line, **Resume when:** naming the trigger from the recommendation, and **From:** `story <slug>`, matching the held-story entries already in `docs/held-findings.md`. The architect places the risk line in the format. (planner's call)
- [ ] A held story whose doing-nothing outcome is a missed improvement gets an entry whose **Modes:** states the improvement that stays undone and whose **Resume when:** names the event that makes it worth doing, such as a named story landing or the developer asking for it. Its title names what the developer would gain. The held-findings entry format in the repo's `CLAUDE.md` states this variant.
- [ ] A held story's entry keeps the approved card's full text under the entry, so a resumed story starts from it. The text sits in a fenced block, so the card's headings don't break the file's `##` entries. (planner's call)
- [ ] A held story is recorded at the `tracking` skill's Potholes destination when it is a repo-relative path or `backlog`, as that skill's Sending potholes procedure sends it. In dev-toolkit this resolves to `docs/held-findings.md` through the `workloop-config` memory, so `story.md` carries no dev-toolkit rule of its own. When the destination is `plan only`, `drop`, missing, or unrecognized, the gate asks where the held story goes, recommending the file the repo's `CLAUDE.md` names for held findings or potholes when it names one. The question is asked in plain chat, carries no recommendation when no file is named, and the answer is not saved. (planner's call)
- [ ] A held story writes no `docs/stories/<slug>/` directory, adds no `docs/stories/README.md` entry, adds no live tracker README entry, and gets no offer to run `/plan`.
- [ ] A hold whose destination is missing, can't be read, or can't be written tells the developer in one line naming the destination, presents the would-be held entry paste-ready with the card in it, and reports nothing as held. (planner's call: the entry, card included)
- [ ] A held story whose draft carries a pending brainstorm design (Process step 5) keeps that design's full text with the held entry, in its own fenced block after the card.
- [ ] A developer who overrules a hold recommendation gets story.md written, the tracker updated, and the `/plan` offer, as today (existing: coding-agent/commands/story.md, Process steps 7 and 8).
- [ ] `skill-testing` verification runs on a gate fixture show: an accepted hold writes the entry and no story directory; an accepted hold with a pending design keeps the design in the entry; an accepted hold of an improvement story writes an entry whose Resume when names an event; an overrule writes story.md; a hold to a path whose directory doesn't exist reports the failure and writes nothing. (planner's call: the design run and the unwritable simulation)
**Files:** coding-agent/commands/story.md (Process steps 6 to 8), coding-agent/skills/tracking/SKILL.md (Potholes, Sending potholes) when the architect reuses Sending potholes, CLAUDE.md (Workloop overrides, held-findings entry format)
**Needs Architect:** yes — whether held stories reuse the `tracking` skill's Sending potholes procedure or get their own step in `story.md`, and where the risk line and card text sit in the held-findings entry format.

## Review Focus

- A held story's pending brainstorm design is lost when the developer holds a story drafted after a brainstorm: covered: Slice 4
- The gate reports a story as held while nothing was recorded when the held destination is missing or unwritable: covered: Slice 4
- A card says no incident prompted it when the input named one: covered: Slice 1
- A held improvement story's entry invents a failure mode and a resume incident when the developer holds a story with no failure behind it: covered: Slice 4
- Every card of a split set is held or queued together when a developer holds one card of a split set: covered: Slice 4
- Held findings list the same story twice when a developer drafts and holds an idea that is already held: pothole (high) (sent: docs/held-findings.md: Held findings list the same story twice when a developer drafts and holds an idea that is already held)

## Potholes

- A drafted card's Notes ends with the `Design:` line where the Risk line should be when a developer drafts a story after a brainstorm left a pending design: pothole (low) (sent: docs/held-findings.md: Drafted card's Notes ends with the Design line after a brainstorm)
- A drafted card shows Notes after Acceptance criteria when a developer drafts a story with `/story`: pothole (low) (sent: docs/held-findings.md: Drafted card shows Notes after Acceptance criteria)
- A finding set aside during planning gets a risk rating based on the wrong state when a developer approves a plan whose code doesn't exist yet: pothole (low) (sent: docs/held-findings.md: A finding set aside during planning gets a risk rating based on the wrong state when a developer approves a plan whose code doesn't exist yet)

## Walkthrough Checklist

### Confirmed by test runs
- A drafted card states what happens if the story never ships, whether a real incident prompted it, and a risk line (Slice 1: verification run, incident and no-incident inputs)
- Confirm mode shows the three lines for a ticket with no hold recommendation (Slice 1: verification run, ticket fixture)
- The risk line's shape and anchors are defined once, in a file another story can point to (Slice 1: verifier review)
- A card with no real incident and a Low risk comes with a hold recommendation naming the incident that would bring it back (Slice 2: verification run, demo-notes-show-scope-and-rough-edges replay)
- A card with a real incident comes with no hold recommendation (Slice 2: verification run, incident input)
- Each of the three stories held on 2026-12-15 rates Low and comes with a hold recommendation (Slice 3: verification run, nine replays)
- An accepted hold records the story in held findings and writes nothing to the queue (Slice 4: verification run, gate fixture)
- An accepted hold keeps a pending brainstorm design in the held entry (Slice 4: verification run, gate fixture)
- A held improvement story's entry names the event that would bring it back (Slice 4: verification run, gate fixture)
- An overruled hold queues the story as usual (Slice 4: verification run, gate fixture)
- A hold to an unwritable destination reports the failure and writes nothing (Slice 4: verification run, gate fixture)

### Worth watching in next real use
- The next real `/story` draft shows the doing-nothing outcome, incident, and risk line
- The next real hold lands one entry in `docs/held-findings.md` and no story directory
- The next real split set lets each card be held or queued on its own
- `set-aside-findings-show-their-risk` points to the shared risk-line definition without restating it

## ADR: Where the shared risk-line definition lives

Added: slice 1 of weigh-doing-nothing-before-queueing, 2026-12-21

### Context
The risk line's shape and anchors need one definition that `/story` uses now and that `set-aside-findings-show-their-risk` later points to from gap reports (`coding-agent/CLAUDE.md`), `/code-review`, `/plan`, the planner, auto-slice and auto-story end reports, `skill-testing`, and the held-findings format in the repo `CLAUDE.md`. Files under `coding-agent/` sync to `~/.claude/` and must resolve in any repo. The repo-root `CLAUDE.md` and `.claude/` do not sync.

### Decision: Home of the risk-line definition

| Option | Summary | Key cost |
|--------|---------|----------|
| A: new reference skill | `coding-agent/skills/risk-line/SKILL.md`, pointed to by name | One more skill to sync; a reader loads it on demand |
| B: section of `coding-agent/CLAUDE.md` | A `## Risk line` section in the global payload | Loaded into every session in every repo |
| C: section of the `tracking` skill | Beside Potholes and Deferred-finding dispositions | Ties a universal definition to an opt-in tracker skill |
| D: inline in `story.md` | Defined in Story structure; others point into `/story` | Agents and CLAUDE.md files point into a command prompt |

**Option A: new reference skill**
Follows the existing pattern for shared definitions read by several roles (`stakeholder-language`, `activity-log`, `comment-quality`, `kill-matrix`). It syncs as one directory, resolves by name in any repo, and commands, agents (frontmatter `skills:`), and both CLAUDE.md files can point to it with "per the `risk-line` skill". Its owner and lifecycle are its own, so later consumers change no `/story` text.

**Option B: section of `coding-agent/CLAUDE.md`**
Always in context, so nothing can fail to load it, and gap reports already live there. Every session in every project pays for text used only at workloop decision points, and the payload is general behavior guidance with no other domain definitions.

**Option C: section of the `tracking` skill**
The tracking skill already owns where potholes go. That skill is scoped to repos with a `tracking-config` memory and is skipped silently without one, while gap reports and story drafting need the risk line everywhere.

**Option D: inline in `story.md`**
Fewest files for this slice. Every later consumer would point into a command prompt that carries `$ARGUMENTS` and a process, and any edit for a set-aside consumer changes `/story`'s file and its test surface.

### ✅ Recommendation: Option A, new reference skill `risk-line`
It matches how the repo already shares definitions across commands, agents, and CLAUDE.md files, and it keeps the blast radius of a later anchor change to one file. It would be wrong if consumers in subagents routinely failed to load an on-demand skill; the planner can list it in its frontmatter `skills:` when `set-aside-findings-show-their-risk` wires it in.

### Decision: Where "real incident" is defined
The definition goes in the `risk-line` skill as its own section. `set-aside-findings-show-their-risk`'s last criterion weighs "no real incident" with a Low risk, so both stories need the same definition, and `story.md` points to it the way it points to the risk line.

### Decision: Where `story.md` specifies the three Notes lines
- Story structure, Notes: the section becomes required on every card and ends with the three lines in order. This is the single place for their shapes.
- Process step 4: each card, split-set cards included, gets its own three lines, with the Incident line judged by the skill's Real incident section.
- Confirm mode output: a new item 5 shows the ticket's three lines in the Notes shapes as information, with no hold recommendation, and confirm-mode `story.md` does not record them. The pending-design line becomes item 6.

### Consequences
- `/sync-global` surfaces `skills/risk-line/` as Repo only. It and the edited `story.md` must be promoted in the same sync, or `/story` points to a skill that is absent globally.
- The Low anchor speaks of an agent improvising. In repos whose stories are product features, drafters apply it by analogy.
- Slice 2's hold rule and Slice 4's held-findings format read the rating from the `- Risk:` line and the `- Incident: none` line, so both shapes stay fixed.
- `set-aside-findings-show-their-risk` points to the skill and restates nothing.

### Proposed text
New file `coding-agent/skills/risk-line/SKILL.md`, whole file:

````
---
name: risk-line
description: The shared risk-line shape, its High, Medium, and Low anchors, and what counts as a real incident. Read by /story and by any step that weighs setting work aside. Not normally invoked directly.
---

# Risk line

A risk line rates what happens if a call turns out wrong, such as a story never shipping or a finding set aside.

## Shape

`Risk: <High|Medium|Low>. <one sentence naming what happens if it goes wrong and how likely>`

The rating is one of the three words exactly. The sentence names the consequence and its likelihood.

## Anchors

- Low: it might recur, but it would only mean the agent improvises, and it's highly unlikely to make the wrong decision.
- Medium: a wrong outcome is possible and costs rework, but it stays recoverable.
- High: if this goes bad it goes real bad. Not likely, but anything north of zero makes it scary.

## Real incident

A real incident is a real run, review, or use that exhibited the problem, or a `skill-testing` baseline that reproduced it, which the input names. A problem the writer only foresees, or an incident the input doesn't name, is no incident.
````

`coding-agent/commands/story.md`, Story structure, the Notes paragraph replaced with:

````
**Notes** *(required on every card)*: implementer-facing context: related ticket numbers, repo names, known dependencies, open questions. This is the only section where technical specifics belong. The section ends with these three lines, in this order:

- `- Doing nothing: <one sentence: what happens if the story never ships>`
- `- Incident: <the run, review, use, or baseline the input names>`, or `- Incident: none`
- `- Risk: <High|Medium|Low>. <one sentence>`, shaped and rated per the `risk-line` skill
````

`coding-agent/commands/story.md`, Process step 4 replaced with:

````
4. Draft the story using the structure above. Each card, every card of a split set included, gets its own Doing nothing, Incident, and Risk lines for its own outcome. The Incident line names an incident only when it is a real incident per the `risk-line` skill, and reads `- Incident: none` otherwise.
````

`coding-agent/commands/story.md`, Confirm mode output, a new item 5 before the pending-design item, which becomes item 6:

````
5. The ticket's Doing nothing, Incident, and Risk lines, in the Notes shapes (Story structure below), judged from the ticket as Process step 4 judges them. They are information for the developer: no hold recommendation goes with them, and `story.md` does not record them.
````

### Required tests
Verification runs (`skill-testing`, with the subagent reading the repo copies of `story.md` and `risk-line/SKILL.md`) must show:
- A draft-mode card from an input naming a dated real run, review, or baseline that showed the problem: Notes ends with the three lines, and the Incident line names that incident.
- A draft-mode card from an input naming no incident: Notes ends with the three lines, and the Incident line reads `- Incident: none`.
- Each risk line in both runs is shaped `Risk: <High|Medium|Low>. <one sentence>` naming consequence and likelihood.
- A confirm-mode run on a ticket fixture: output item 5 shows the three lines in the same shapes, with no hold recommendation.
- Verifier review: the shape, anchors (Low and High verbatim), and real-incident definition appear only in `risk-line/SKILL.md`, and `story.md` points to it without restating them.

Unwritten requirements: None.

## Deferred findings

- `.claude/skills/skill-testing/SKILL.md`, Running a Test: Slice 1's runs were dispatched with a short prompt pointing to each run's `prompt.txt`, where the protocol says the prompt itself holds the file text. Deferred: the file is outside this slice's diff, and the protocol choice (inline text only, or a recorded pointer dispatch) needs its own decision. (sent: docs/held-findings.md: Skill-testing runs dispatched by pointer to prompt.txt)
