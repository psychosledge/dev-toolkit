---
name: story
description: Every story starts here. Drafts a new story card from an idea or backlog entry, or confirms an existing ticket is story-shaped, in product-centric, PM-legible language, then writes the story's story.md, which /plan requires, or records the story with the held findings when the developer holds it. No sprint tool is touched, except a board that receives held stories. Use /plan to decompose the approved story into technical slices.
argument-hint: "[idea, backlog entry, or ticket ID/URL]"
---

Turn the following input into an approved story. Work collaboratively, and do not finalize until the human explicitly approves.

Input:
$ARGUMENTS

---

## Input modes

The input's shape picks the mode:

- **Confirm mode:** the input names or contains an existing ticket in an external tracker: a ticket key (pattern `[A-Z]+-[0-9]+`), a ticket or issue URL, or pasted ticket content carrying its key. Read the ticket (through a connector when one is available, otherwise from what was pasted; if neither gives you its content, ask the human to paste it).
- **Draft mode:** anything else: a backlog entry, free text, a draft card file.

**Confirm mode output** is a review of the ticket. It never restates or redrafts the ticket whole. Present, in order:

1. A verdict line: `<KEY> is story-shaped` or `<KEY> needs changes before planning`.
2. One line per authoring principle below (epic test, product framing, PM-legible prose, outcome-level acceptance criteria): ✅ when it passes; ❌ plus the specific problem when it doesn't.
3. For each ❌, the replacement text for that part of the ticket, paste-ready in a fenced block, for the human to apply in the tracker. An epic gets a proposed split instead: each piece as a full card (Story structure below) in its own fenced block, paste-ready as a new ticket.
4. The Out of scope section (Story structure below), drafted from the ticket text as draft mode drafts it, with its `## Out of scope` heading, paste-ready in a fenced block for the ticket. Pasting it is the developer's call.
5. The ticket's Doing nothing, Incident, and Risk lines, in the Notes shapes (Story structure below), judged from the ticket as Process step 4 judges them. They are information for the developer: no hold recommendation goes with them, and `story.md` does not record them.
6. When a brainstorm design is pending (Process step 5), the line saying where it is saved.

---

## Authoring principles

**Product-centric framing.** The story captures a user-facing outcome, not a technical task. The summary and acceptance criteria describe what a user can do or experience — not what code was written or which endpoints exist.

**Vertical slices.** A story represents a complete unit of user value, even if delivering it touches multiple codebases, repos, or teams. The fact that it spans repos is an engineering concern, not a story concern — don't split by repo.

**Watch for epics disguised as stories.** A story delivers one user-facing outcome. If the input describes several outcomes that would each independently matter to a user even if the others never shipped, that's not one story with broad reach — it's several stories. Test: "would a user notice or care if only piece A shipped, and B and C never happened?" If yes for more than one piece, split into separate story cards. This is distinct from the "don't split by repo" guidance above — that guards against splitting one outcome that *needs* multiple repos to exist at all (an outcome nobody can observe until both halves ship); this guards against merging several outcomes that each stand alone just because they share a theme or touch related code.

**PM-legible prose.** No HTTP status codes, file paths, code blocks, or step-by-step implementation lists in the description or acceptance criteria. The story should be readable by a PM or stakeholder without a technical background. Technical specifics belong only in the Notes section.

**Outcome-level acceptance criteria.** Each criterion should be verifiable by a non-engineer. Frame as observable user outcomes: "A user who does X experiences Y." Not: "Endpoint returns 200" or "session cookie is set."

---

## Story structure

Each section below is a `## <name>` heading in the card.

**Summary** — One declarative sentence stating the user-facing outcome as a headline. Should complete: "When this story is done, a user can..."

**Background** — One short paragraph: why this matters, what problem it solves. No implementation detail.

**What needs to happen** — A tight bullet list of the high-level work required, in plain language. Systems and repos may be named when they help the reader understand scope, but implementation mechanics stay out.

**Notes** *(required on every card)*: implementer-facing context, such as related ticket numbers, repo names, known dependencies, open questions. The section ends with these three lines, in this order:

- `- Doing nothing: <one sentence: what happens if the story never ships>`
- `- Incident: <the run, review, use, or baseline the input names>`, or `- Incident: none`
- `- Risk: <High|Medium|Low>. <one sentence>`, shaped and rated per the `risk-line` skill

**Acceptance criteria** — Outcome-level bullets, verifiable without engineering knowledge, in this order:

1. The criteria the input states. Each one restates part of the input. The input's stated purpose counts as stated.
2. In draft mode, up to three proposed criteria. Every criterion that restates no part of the input is proposed. Each is one a reader of the ask would expect to work alongside it, on the same user path, and its line ends ` (proposed)`. A criterion about an edge case, polish, one kind of device or assistive technology, or behavior the ask leaves unchanged fails that test. Propose none when no criterion fits that test. Three is a ceiling.

**Out of scope** *(required on every card)*: the heading `## Out of scope`, then these lines in order:

1. Zero or more exclusion bullets, specific or vague. Each names something a reader would otherwise assume the story includes.
2. Zero or more `- Opt-out: <rule>: <reason>` bullets. `<rule>` is exactly one floor rule: `data loss`, `security`, `money`, or `silent or unsafe failure`. Opt-outs and their reasons come only from the developer. Draft none.
3. Exactly one closing line, written as plain text with no bullet: `Everything else: out` or `Everything else: in`. Draft `Everything else: out`.

```
## Out of scope

- Syncing with outside calendar apps
- Opt-out: silent or unsafe failure: a missed reminder costs little in this internal tool
Everything else: out
```

---

## Process

1. Read the input from $ARGUMENTS or conversation context, and pick the mode (Input modes above). In confirm mode, steps 2 to 5 take the shape of the Confirm mode output.
2. Check the input against the epic test above. If it describes multiple independently-valuable outcomes, say so and propose splitting into N separate story cards instead of one. Draft each independently (full Story structure per card), present the set together, and let the human approve the split — don't default to bundling just because the input arrived as one request.
3. If the input is ambiguous, ask focused clarifying questions before drafting — not a list.
4. Draft the story using the structure above. Each card gets its own Doing nothing, Incident, and Risk lines for its own outcome. The Incident line names an incident only when it is a real incident per the `risk-line` skill, and reads `- Incident: none` otherwise.
5. Present the draft and ask what to adjust. When the conversation holds an ADR the architect returned as unsaved, and no `/story` run in this conversation has saved it yet, a brainstorm design is pending: the draft's Notes carry the line ``Design: `design.md` in this directory.``, and the presentation says the design is saved as that story's `design.md` on approval, or, when the card carries a hold recommendation, that it is kept with the held entry. When the input splits into several cards, the design goes with the card whose outcome it most directly decides, and the presentation names that card.
6. Iterate until the human approves. Approval requires the Out of scope section. At the gate:
   - When a draft-mode card has proposed criteria, every presentation of the card for approval lists the proposed criteria below the card as their own list numbered from 1, followed by the line "Approving keeps every proposed criterion you don't cut." When the input splits into several cards, one list numbers the proposed criteria of the whole set continuously, each card's criteria under its title. Each proposed criterion keeps its number for the whole gate. A proposed criterion kept or cut before approval stays in the list at its number, marked kept or cut. The developer keeps or cuts each one by its number in that list or by quote, and an approval keeps every proposed criterion it does not cut. A kept criterion stays on the card with ` (proposed)` removed. A cut criterion leaves the card and adds no exclusion bullet. Every proposed criterion is kept or cut before story.md is written, and the written story.md contains no `(proposed)`.
   - When no card in a presentation has proposed criteria, the presentation shows no proposed list and says nothing about proposed criteria, including that none were proposed. In a split set, a card with none has no entry in the list, and the presentation says nothing about its proposed criteria.
   - When a draft-mode card's Notes read `- Incident: none` and its Risk line starts `- Risk: Low.`, every presentation of the card for approval carries a hold recommendation below the card, shaped `Recommendation: hold. Resume when: <trigger>.` and ending with the line "Approving holds this story. Say `queue` to queue it instead." When the card's Doing nothing line names a person or agent who improvises, misses something, or gets something wrong, or whose work needs rework, the trigger is `a real <run, review, or use> shows <that failure>`. Otherwise the trigger is the event that makes the story worth doing, such as a named story landing or the developer asking for it. Every other card is presented with no hold recommendation. In a split set, each card gets or lacks its recommendation by its own Incident and Risk lines, and the recommendation sits below that card.
   - An approval holds each approved card that carries a hold recommendation the developer didn't override, and queues every other approved card. `queue` approves the card it names and queues it. A bare `queue` means the one card carrying a hold recommendation, and when several carry one, ask which cards it covers. Cards the reply doesn't approve stay at the gate. When a `queue` reply also asks for a change, the choice stands: present the changed card again with its recommendation ending "You chose `queue`. Approving queues this story." Every rule at this gate that writes no story.md also records no held story. Only a card carrying a hold recommendation can be held. When the developer asks to hold any other drafted card, say that only a Low risk with no incident is held, and present the card again. When the developer asks to hold a confirm-mode ticket, say that only a drafted card can be held, and present the Out of scope block again.
   - A reply of "nothing" for Out of scope, such as "Out of scope: nothing", removes every exclusion bullet, keeps the `Opt-out:` bullets the developer gave, and sets the closing line to `Everything else: in`. Read it back with exactly: "Edge cases and polish are in scope; expect a bigger plan." The rest of the card stays as it was before the reply, apart from any other change the same reply makes. Present the card again (in confirm mode, the Out of scope block) for approval.
   - An `Opt-out:` bullet the developer gives that names no floor rule, or more than one, writes no story.md. Name the floor rules (`data loss`, `security`, `money`, `silent or unsafe failure`), ask which single one it waives, and offer to record the item as an exclusion bullet when none applies. After the answer, present the card again (in confirm mode, the Out of scope block) for approval.
   - An `Opt-out:` bullet the developer gives without a reason writes no story.md, even when the same reply approves. Ask for the reason. Once it arrives, present the card again (in confirm mode, the Out of scope block) for approval.
   - A reply that approves and drops the section writes no story.md. Say the Out of scope section is required, and present the card again with the section kept (in confirm mode, the Out of scope block). A later approval approves the card as shown, section included.
7. When approved, write `docs/stories/<slug>/story.md` for each queued story (a different docs location named in the repo's `CLAUDE.md` wins). A held story follows the Held story bullet below. The slug comes from the story title: lowercase, hyphen-separated, at most 40 characters. The file opens with an H1 title. Then:
   - **Draft mode:** the approved card text.
   - **Confirm mode:** a pointer: `Ticket: <KEY> (<link>)`, with the parenthetical omitted when no link is known. It never restates ticket content; the ticket stays the source of truth, including any changes the human pastes into it. The approved Out of scope section follows the `Ticket:` line, after the `Design:` line when one is written.
   - **Pending brainstorm design (step 5):** write each pending ADR's latest version, with every revision the human approved, unchanged to `design.md` in the same directory as that card's `story.md`, one `## ADR:` section per ADR in the order the architect returned them. In confirm mode, add ``Design: `design.md` in this directory.`` on the line after `Ticket:`.
   - **Held story:** resolve the destination per the `tracking` skill's Potholes paragraph, whether or not a `tracking-config` memory exists. When it is `plan only`, `drop`, missing, or unrecognized, ask once in plain chat where the held stories go: a repo-relative path, or `backlog` when a disposition source is configured. Recommend the file the repo's `CLAUDE.md` names for held findings or potholes when it names one, and give no recommendation otherwise. Don't save the answer. Record the held stories per the `tracking` skill's Sending held stories. A held story writes no `docs/stories/<slug>/` directory, no line in a stories index, and no tracker entry. A pending design recorded with a held story counts as saved for step 5.

     When a story isn't recorded, because the send failed, the developer declined it, or the answer named no destination, say so in one line naming the destination, and don't report the story as held. Present its whole entry paste-ready, card and design included, in a fenced block whose fence is longer than any run of backticks inside it. The developer can paste it, name another destination, or say `queue`.

   Present each queued story's final card cleanly, or in confirm mode the confirmed ticket key and the story.md path, plus the design.md path when one was written. For each held story, show only a line saying it was held, with the reference where it was recorded. When a queued or held card had proposed criteria, name each one as kept or cut below its card or line. Do not create or edit a ticket in any sprint tool; that is the human's step. The one exception is a held story's board item, created on the go-ahead the `tracking` skill asks for. If a `tracking-config` project memory exists, add each queued story to the live tracker README per the `tracking` skill's workloop checkpoints.
8. For each queued story, offer: "Ready to decompose this into technical slices? Run /plan with this story." If several cards were queued, offer this per card, and let the human pick which one to start with rather than assuming an order. A held story gets no offer.
