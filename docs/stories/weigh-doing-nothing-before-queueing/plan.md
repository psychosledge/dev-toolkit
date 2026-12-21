# Weigh doing nothing before a story joins the queue
Everything else: out

## Slice Plan

### Slice 1: Drafted cards state what happens if the story never ships
**Scope:** `/story` draft mode adds a doing-nothing outcome, an incident line, and a risk line to every drafted card, and the risk line's shape and anchors get one shared definition. No hold recommendation and no change to the approval gate's outcomes. Confirm mode shows the same three lines for the ticket as information, and a confirmed ticket never gets a hold recommendation in Slices 2 and 3.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] A card drafted in draft mode states what happens if the story never ships, whether a real incident prompted it, and a risk line shaped `Risk: <High|Medium|Low>. <one sentence naming what happens if it goes wrong and how likely>`.
- [ ] The three lines sit in the card's Notes as `- Doing nothing: <one sentence>`, `- Incident: <the run, review, use, or baseline the input names>` or `- Incident: none`, and `- Risk: ...`, matching this story's own card. (planner's call)
- [ ] A real incident is a real run, review, or use that exhibited the problem, or a `skill-testing` baseline that reproduced it, which the input names. A problem the drafter only foresees, or an incident the input doesn't name, is recorded as no incident.
- [ ] The risk line's shape and its anchors are defined once, in a file `set-aside-findings-show-their-risk` (`docs/stories/set-aside-findings-show-their-risk/story.md`) can point to without restating them. Low and High carry the developer's anchors from this story's Notes, verbatim: "Low: it might recur, but it would only mean the agent improvises, and it's highly unlikely to make the wrong decision." "High: if this goes bad it goes real bad. Not likely, but anything north of zero makes it scary." Medium is a wrong outcome that is possible and costs rework but stays recoverable.
- [ ] Each card of a split set carries its own three lines.
- [ ] Confirm mode's output shows the ticket's doing-nothing outcome, incident, and risk line in the same shapes, and makes no hold recommendation.
- [ ] A `skill-testing` verification run drafts one card from an input naming an incident and one from an input naming none, and each card shows the three lines with its incident stated correctly. A third run confirms a ticket fixture and shows the three lines with no hold recommendation. An input naming an incident names a dated real run, review, or baseline that showed the problem. (planner's call)
**Files:** coding-agent/commands/story.md (Confirm mode output, Story structure, Process step 4), the shared risk-line definition's file (architect picks)
**Needs Architect:** yes — where the shared risk-line definition lives, given `set-aside-findings-show-their-risk` will reuse it from gap reports, code review, plan, and held findings.

### Slice 2: Low-stakes stories come with a hold recommendation
**Scope:** at the approval gate, a drafted card with no real incident and a Low risk is presented with a recommendation to hold it and the incident that would bring it back. Every other card is presented as today. The gate's outcomes are unchanged in this slice: until Slice 3 lands, approving a card with a hold recommendation queues it as today (planner's call). The story sets recommendation rules for the story gate's two outcomes, queue and hold, and leaves code review's fix, defer, skip, hold, and drop rules as they are. Rules for every disposition go to a follow-up story drafted with `/story` after this plan lands.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] A drafted card with no real incident and a Low risk is presented with a hold recommendation that names the trigger that would bring it back, phrased as held findings' `**Resume when:**` field. For a story whose doing-nothing outcome is a failure, the trigger is `a real <run, review, or use> shows <the problem>`. For a story whose doing-nothing outcome is a missed improvement, it is the event that makes the story worth doing, such as a named story landing or the developer asking for it. (planner's call)
- [ ] A drafted card with a real incident, or a Medium or High risk, is presented with no hold recommendation.
- [ ] A `skill-testing` baseline gives `/story` the text of `git show c3f65db:docs/stories/review-catches-a-misread-criterion/story.md` as its input under `story.md` as Slice 1 left it, and records whether a hold recommendation appears; the expected baseline shows none. The verification run replays the same input under the edited file and produces a hold recommendation naming a resume incident. A verification card rated anything but Low with no incident fails the run. (planner's call)
- [ ] A `skill-testing` verification run drafts a card from an input naming a real incident and shows no hold recommendation.
**Files:** coding-agent/commands/story.md (Process steps 5 and 6)
**Needs Architect:** no

### Slice 3: The developer holds or queues the story at the gate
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

- A held story's pending brainstorm design is lost when the developer holds a story drafted after a brainstorm: covered: Slice 3
- The gate reports a story as held while nothing was recorded when the held destination is missing or unwritable: covered: Slice 3
- A card says no incident prompted it when the input named one: covered: Slice 1
- A held improvement story's entry invents a failure mode and a resume incident when the developer holds a story with no failure behind it: covered: Slice 3
- Every card of a split set is held or queued together when a developer holds one card of a split set: covered: Slice 3
- Held findings list the same story twice when a developer drafts and holds an idea that is already held: pothole (high) (sent: docs/held-findings.md: Held findings list the same story twice when a developer drafts and holds an idea that is already held)

## Walkthrough Checklist

### Confirmed by test runs
- A drafted card states what happens if the story never ships, whether a real incident prompted it, and a risk line (Slice 1: verification run, incident and no-incident inputs)
- Confirm mode shows the three lines for a ticket with no hold recommendation (Slice 1: verification run, ticket fixture)
- The risk line's shape and anchors are defined once, in a file another story can point to (Slice 1: verifier review)
- A card with no real incident and a Low risk comes with a hold recommendation naming the incident that would bring it back (Slice 2: verification run, review-catches-a-misread-criterion replay)
- A card with a real incident comes with no hold recommendation (Slice 2: verification run, incident input)
- An accepted hold records the story in held findings and writes nothing to the queue (Slice 3: verification run, gate fixture)
- An accepted hold keeps a pending brainstorm design in the held entry (Slice 3: verification run, gate fixture)
- A held improvement story's entry names the event that would bring it back (Slice 3: verification run, gate fixture)
- An overruled hold queues the story as usual (Slice 3: verification run, gate fixture)
- A hold to an unwritable destination reports the failure and writes nothing (Slice 3: verification run, gate fixture)

### Worth watching in next real use
- The next real `/story` draft shows the doing-nothing outcome, incident, and risk line
- The next real hold lands one entry in `docs/held-findings.md` and no story directory
- The next real split set lets each card be held or queued on its own
- `set-aside-findings-show-their-risk` points to the shared risk-line definition without restating it
