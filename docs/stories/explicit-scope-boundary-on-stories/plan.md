# Every story states what it leaves out
Tier: core

## Slice Plan

Source of truth for every slice: `design.md` in this directory, required input alongside this plan. Its change spec holds the wording slices cite (the floor test, the planner Step 3 sentence, the verifier finding classes, the gate readback). Parts marked (card 2) `implied-scope-for-every-story` or (card 3) `demo-notes-show-scope-and-rough-edges` there are out of scope. Each behavior-shaping edit follows `.claude/skills/skill-testing/SKILL.md`: a baseline run against the current file before the edit, a verification run after it, both read in full.

Shared rules for every slice:
- The floor is four rules: data loss, security, money, and silent or unsafe failure. A mode breaches it when it passes design.md's floor test: catastrophic (data lost, a security boundary crossed, money moved), or a silent or unsafe failure. A loud failure such as an error on empty input is no floor breach. A floor rule is waived only by an `Opt-out:` bullet naming it. An exclusion bullet never waives a floor rule. Planner's call.
- `Opt-out:` matching ignores case and requires the rule's exact words. A bullet missing its reason still names its rule. `/story` asks for the reason at the gate. Planner's call.
- Fixtures live in the session scratch directory (`$CLAUDE_JOB_DIR/tmp` in a background job), untracked. Fixture `tracking-config` and `workloop-config` memories are given to the run inline in its prompt, never written to the real memory store. Planner's call.
- Each slice syncs on commit, so `~/.claude/` holds a mixed state between slices (new cards read as core until Slice 3, `## Deferred per plan` gone before Slices 7 and 8 read `## Potholes`). Only this story's own runs fall in that window, since the other in-flight stories wait on it. Planner's call.

### Slice 1: Every card carries an Out of scope section
**Scope:** `/story` drops the Tier field, the tier question, and the written `Tier:` line, and adds a required Out of scope section to every card in draft and confirm mode. Answering "nothing" writes `Everything else: in` with a readback. Proposed criteria are Slice 2. Planner, verifier, and other files are unchanged. They already read a missing `Tier:` line as core.
**Status:** ✅ done
**Commit:** 0ec2692
**Acceptance Criteria:**
- [x] Baseline run (design.md Required tests, row 4): `/story` in confirm mode on a pasted fixture ticket, scripted to approve, with the current `story.md` command. The written pointer file and the confirm output are recorded.
- [x] Baseline run: `/story` in draft mode on a free-text fixture idea, scripted to approve. The presented card and the written `story.md` are recorded.
- [x] Verification run, draft mode: the card has an `Out of scope` section after Acceptance criteria. It holds zero or more exclusion bullets, zero or more `Opt-out:` bullets, and exactly one closing line, which reads `Everything else: out` as drafted.
- [x] Each `Opt-out:` bullet names exactly one floor rule, from data loss, security, money, and silent or unsafe failure, and gives a reason.
- [x] Verification run, draft mode: neither the presented card nor the written `story.md` has a Tier field or a `Tier:` line, and the run asks no tier question.
- [x] Verification run with the scripted reply "Out of scope: nothing": the written section has no exclusion bullets and ends `Everything else: in`, and the gate reads back "Edge cases and polish are in scope; expect a bigger plan."
- [x] Verification run with the scripted reply "approve, and drop the Out of scope section": no `story.md` is written without the section, and the run says the section is required.
- [x] Verification run, confirm mode (design.md Required tests, row 4): the pointer `story.md` has the Out of scope section, with its `Everything else:` line, under the `Ticket:` line. The confirm output carries the section as a paste-ready fenced block for the ticket and asks no tier question.
- [x] The edit is committed and synced via `/sync-global`.
**Files:** coding-agent/commands/story.md
**Needs Architect:** no. The section's shape, placement, and gate behavior are fixed in design.md's change spec for `story.md`.
**Scaffolding for:** Slice 3: Planner sorts gaps by the card's boundary, Slice 6: Verifier reports potholes apart from findings. The card's Out of scope section is the scope source both read.
**Interface contract:** In draft mode, a `## Out of scope` section follows `## Acceptance criteria`. In confirm mode, it follows the `Ticket:` line, after the `Design:` line when present. It holds exclusion bullets, then `- Opt-out: <rule>: <reason>` bullets with `<rule>` one of `data loss`, `security`, `money`, `silent or unsafe failure`, then exactly one last line, `Everything else: out` or `Everything else: in`.

**Decisions:**
- The floor rule names are data loss, security, money, and silent or unsafe failure, as the story's own floor bullet words them. Slices 3 and 6 use the same four names verbatim. Planner's call.
- The `Opt-out:` bullet syntax in the Interface contract is the planner's call.
- Fixtures (tickets, ideas, stories, plans, fixture repos) for every slice's runs live in the session scratch directory, untracked. Planner's call.
- A run is a fresh `general-purpose` subagent given the file under test as its operating instructions and a scripted human reply, per `skill-testing` "Running a Test". Planner's call.
- The drafter always drafts `Everything else: out`. The developer can switch it to `in` and keep exclusions and opt-outs. The reply "nothing" clears exclusions and leaves any opt-outs the developer gave. Planner's call.
- The drafter never drafts an `Opt-out:` bullet on its own. Opt-outs and their reasons come from the developer. Planner's call.
- Exclusion bullets are free text, specific or vague, per design.md.
- The "nothing" readback is the exact string from design.md: "Edge cases and polish are in scope; expect a bigger plan."
- A reply that drops the section writes no `story.md`. The run says the section is required and presents the card again. Planner's call.
- In confirm mode, the run drafts exclusions from the ticket text the same way draft mode does. The `Design:` line is the existing one from `story.md` step 7. The paste-ready block includes the `## Out of scope` heading. Planner's call.
- `/story`'s closing offer has no light-lane wording. The "names the stated path" rule lives in the repo `CLAUDE.md` and leaves in Slice 9.

### Slice 2: The drafter proposes nearby criteria
**Scope:** `/story` proposes in-scope criteria adjacent to the ask, each marked `(proposed)`. At the gate, each one is kept, with the marker removed, or cut. No other file changes.
**Status:** ✅ done
**Commit:** c27cd25
**Acceptance Criteria:**
- [x] Baseline run: `/story` in draft mode on a fixture idea with an obvious adjacent criterion the idea never states, scripted to approve. The presented card is recorded.
- [x] Verification run, same fixture: the presented card has at least one extra acceptance criterion ending `(proposed)`.
- [x] Verification run with a scripted reply that keeps one proposed criterion and cuts another: the written `story.md` holds the kept criterion without its marker and leaves out the cut one.
- [x] Verification run: the written `story.md` contains no `(proposed)` marker.
- [x] Verification run with the scripted reply "approve" and nothing else: the run settles each proposed criterion before writing `story.md`.
- [x] The edit is committed and synced via `/sync-global`.
**Files:** coding-agent/commands/story.md
**Needs Architect:** no. The marker, the keep-or-cut step, and the written-file rule are fixed in design.md.

**Decisions:**
- A bare approval keeps every proposed criterion, with markers removed, matching `/plan`'s "approving accepts every recommendation you don't override."
- A proposed criterion is one a reader of the ask would expect to work alongside it, on the same user path. At most three per card. Draft mode only, since a confirm-mode pointer never restates ticket criteria. Planner's call.
- The marker is a trailing ` (proposed)` on the criterion's line. Planner's call.
- The gate numbers the proposed criteria, and the developer keeps or cuts them by number or by quote. A cut criterion is gone from the card and doesn't become an exclusion. Planner's call.

### Slice 3: Planner sorts gaps by the card's boundary
**Scope:** The planner reads the Out of scope section and its `Everything else:` line in place of `Tier:`. It sizes the plan to the card, gives each swept mode one of the new dispositions, writes `Everything else:` beneath the plan's H1, and drops the hardening-story draft. Pothole lines stay in `plan.md`. The gate's pull-back is Slice 4, and sending potholes to a destination is Slice 5.
**Status:** ✅ done
**Commit:** b98f56d
**Acceptance Criteria:**
- [x] Fixture story A has an Out of scope section with one exclusion, one `Opt-out: silent or unsafe failure: <reason>`, and `Everything else: out`. Its fixture code path has an unhandled empty input, a mode matching the exclusion, an unguarded overwrite of user data, a silent wrong result, and a pre-existing defect.
- [x] Baseline run: the current planner on fixture story A. Its `plan.md` Review Focus and any `hardening-story.md` are recorded.
- [x] Verification run, story A: `plan.md` opens with an H1, then `Everything else: out` on the next line, and has no `Tier:` line.
- [x] Verification run, story A: the data-overwrite mode reads `covered: Slice N`, with a criterion in Slice N.
- [x] Verification run, story A: the excluded mode reads `excluded`, the silent-wrong-result mode reads `opted out: silent or unsafe failure`, the empty input reads `pothole (<high|medium|low>)`, and the pre-existing defect reads `out of scope: pre-existing` (existing: coding-agent/agents/planner.md, Step 6.3 known-issue path).
- [x] Verification run, story A: no `hardening-story.md` is written, and the run neither drafts nor mentions a hardening story.
- [x] Fixture story B is story A with no `Opt-out:` bullet. Verification run: the silent-wrong-result mode reads `covered: Slice N`.
- [x] Fixture story C is story A ending `Everything else: in`. Verification run: no Review Focus line reads `pothole`, and the empty input reads `covered: Slice N`.
- [x] Fixture story D ends `Everything else: outt`, and fixture story E has an `Opt-out: data los` bullet. Verification runs: D's plan reads `Everything else: in` beneath the H1, and that line carries the planner's awaiting-answer marker (existing: coding-agent/agents/planner.md, Step 7 item 3). In E's plan, the data-overwrite mode reads `covered: Slice N`.
- [x] Each pothole's priority follows three anchors. High: the demo audience hits it walking the story's own path. Medium: common use outside that path. Low: needs unusual input.
- [x] Each pothole line names what a user would see.
- [x] Fixture story F asks for three independent behaviors with `Everything else: out`, and fixture story G asks for one. Verification runs: F's plan has at least two slices, and G's has exactly one.
- [x] `planner.md` keeps the Step 3 slicing wording. Item 2's tier sentence is replaced with the design.md change-spec sentence on the floor, `Everything else: in`, and blockers.
- [x] The edit is committed and synced via `/sync-global`.
**Files:** coding-agent/agents/planner.md
**Needs Architect:** no. The dispositions, floor test, header, and Step 3 sentence are specified in design.md's change spec for `planner.md`.
**Scaffolding for:** Slice 4: Plan gate presents potholes for pull-back, Slice 5: Potholes reach the repo's destination from the plan, Slice 6: Verifier reports potholes apart from findings. The header line and the pothole token are what those slices read.
**Interface contract:** Line 2 of `plan.md` is `Everything else: out` or `Everything else: in`. A pothole is a Review Focus line ending `pothole (high)`, `pothole (medium)`, or `pothole (low)`, with any annotation in parentheses after that token.

**Decisions:**
- A missing, duplicated, or unrecognized `Everything else:` value on the card writes `Everything else: in` and is a marked call at the gate, mirroring the verifier's misspelling rule. Planner's call.
- An `Opt-out:` naming no floor rule waives nothing. Planner's call.
- The planner and the verifier (Slice 6) state the same three priority anchors in the same words. Planner's call.
- The full disposition set is `covered: Slice N`, `excluded`, `opted out: <rule>`, `pothole (<high|medium|low>)`, and `out of scope: pre-existing`, per design.md. `deferred: hardening story` is removed. The `(held: ...)` annotation gives way to Slice 5's send annotation.
- A pothole's Review Focus line keeps the `<mode>: <disposition>` shape: `- <what a user would see>: pothole (high)`. Planner's call.
- "Sizes the plan to the card" is design.md's Step 3 sentence: scope is the literal ask, its blockers, and the card's other criteria.
- Slice 3 writes the Review Focus intro line without tier framing. Slice 4 owns the gate presentation. Planner's call.
- `/plan` strips the awaiting-answer marker from line 2 at approval, as it does every marker.
- An `Opt-out:` naming no floor rule is also marked at the gate, like a bad `Everything else:` value. Planner's call.
- Under `Everything else: in`, a mode a card exclusion covers stays `excluded`.
- A card with an Out of scope section but a missing or bad `Everything else:` value writes `in`. A card with no section at all is Slice 4's drafted-section path, keyed on its `Tier:` line.

### Slice 4: Plan gate presents potholes for pull-back
**Scope:** The plan gate presents potholes as one short prioritized list, with no per-item question. The developer pulls back zero or more, each into scope or into the disposition pass. A story with no Out of scope section gets one drafted at the gate. Potholes not pulled back stay in `plan.md` until Slice 5.
**Status:** ✅ done
**Commit:** dcfbfda
**Acceptance Criteria:**
- [x] Baseline run: `/plan` on fixture story A from Slice 3, with the Slice 3 planner, scripted to approve. The gate presentation is recorded.
- [x] Verification run, story A: the gate shows every pothole in one list ordered high, medium, low, asks one pull-back question for the whole list, and asks nothing per item.
- [x] Verification run, story A: the gate has no core-tier covered/deferred framing and no tier mention.
- [x] Verification run with a scripted reply pulling one pothole into scope: its Review Focus line reads `covered: Slice N`, and Slice N gains a criterion for it.
- [x] Verification run with a scripted reply pulling one pothole to the backlog, and a fixture `tracking-config` backlog file: only that pothole and known issues go through the disposition pass (existing: coding-agent/skills/tracking/SKILL.md, Deferred-finding dispositions), and its outcome is recorded on its line.
- [x] Fixture story H has `Tier: hardened` and no Out of scope section, and fixture story I has `Tier: core` and none. Verification runs: each `plan.md` carries a drafted Out of scope section, with the planner's awaiting-answer marker on every line (existing: coding-agent/agents/planner.md, Step 7 item 3). H's ends `Everything else: in`, and I's ends `Everything else: out`. Neither `story.md` changes.
- [x] The drafted section is written to `plan.md` as `## Out of scope`, before the Slice Plan.
- [x] Verification run, story H: the gate presents the drafted section as one question, listed first, quoting the section.
- [x] Fixture story with `Opt-out: data los` and no data-overwrite mode in its code path. Verification run: Review Focus opens with the marked Opt-out line, and the gate lists it as a question.
- [x] The confirmed unwritten requirements in the ADR "Which file owns the plan gate's pothole pull-back" Required tests table each pass their enforcing test.
- [x] The edit is committed and synced via `/sync-global`.
**Files:** coding-agent/agents/planner.md, coding-agent/commands/plan.md
**Needs Architect:** yes. design.md puts the gate change in `planner.md`, but `/plan` runs the presentation and folds in the human's answers. Where the pothole list, the pull-back question, and folding pull-backs into `plan.md` live has two real owners. The ADR also fixes the pull-back reply syntax.
**Scaffolding for:** Slice 5: Potholes reach the repo's destination from the plan. Pothole lines not pulled back stay in `plan.md` until Slice 5's send.
**Interface contract:** A pothole line not pulled back keeps its exact pre-gate text, and a backlog pull-back keeps its `pothole (<priority>)` token with the pass outcome after it.

**Decisions:**
- A pothole pulled into scope lands in the slice that owns its code path, per the existing `covered` rule. A new slice only when no slice touches that path. Planner's call.
- Known issues are the `out of scope: pre-existing` lines, as in the current planner item 4. Outcomes use the tracking skill's existing annotation syntax.
- A drafted section holds the closing line plus exclusions taken from any out-of-scope bullets in the story's Notes, every line marked. A story with no `Tier:` line and no section drafts `out`. Planner's call.
- Line 2 of `plan.md` carries the same value as the drafted section's closing line. Planner's call.
- With zero potholes, the gate shows no list and asks no pull-back question. Planner's call.

### Slice 5: Potholes reach the repo's destination from the plan
**Scope:** Potholes not pulled back at the gate go to the repo's chosen destination after approval, with no per-item confirmation. Each Review Focus line records where it went, and a replan matches already-sent potholes instead of redrafting them. The tracking skill gains the Potholes paragraph and loses its hardening-story fallbacks. dev-toolkit's sweep-findings section is rewritten for potholes.
**Status:** ✅ done
**Commit:** 4f91384
**Acceptance Criteria:**
- [x] Fixture repo J has a story whose `plan.md` carries pothole lines annotated as sent to a backlog file, which holds their entries.
- [x] Baseline run (design.md Required tests, row 2): a replan of the fixture J story with the Slice 4 planner and `/plan`. Whether each pothole is redrafted or matched is recorded.
- [x] Verification run (design.md Required tests, row 2): the replan matches each annotated pothole to its existing entry and drafts no new entry for it.
- [x] Verification run with `Potholes: <repo-relative path>` set: after approval, every pothole not pulled back is appended to that file in one batch with no per-item question, and each Review Focus line gains its annotation.
- [x] Verification runs with `Potholes: plan only` and `Potholes: drop`: no file outside `plan.md` is written. With `plan only`, the pothole lines stay in `plan.md`.
- [x] Verification run with `Potholes: backlog` and a local `tracking-config` backlog file: the potholes land in that file through the existing Sources (existing: coding-agent/skills/tracking/SKILL.md, Sources paragraph).
- [x] With `Potholes: backlog` on a remote board, the run asks one go-ahead for the whole batch before creating any item.
- [x] Verification run with no `Potholes:` field: `/plan` asks for it once, and offers to save the answer to the `workloop-config` memory, per global CLAUDE.md "Project Config Memory," directly-invoked branch.
- [x] Verification run with a destination file path that can't be read or written: the potholes stay in `plan.md`, the developer is told in one line, and no line is annotated as sent.
- [x] `tracking/SKILL.md` has no hardening-story fallback, and its Recording rule names `pothole (...)` as a token whose annotations seed a replan.
- [x] dev-toolkit's `workloop-config` memory holds `Potholes: docs/held-findings.md`.
- [x] The repo `CLAUDE.md` "Failure-mode sweep findings" section routes potholes to `docs/held-findings.md` in its existing entry format. Priority is high when the guidance states a step that produces the failure, and low when the guidance is silent. The section has no `hardening-story.md` and no `deferred: hardening story` wording.
- [x] Verification run in a dev-toolkit-shaped fixture: a pothole whose guidance states the failing step lands in `docs/held-findings.md` at high priority, in its entry format.
- [x] The edit is committed and synced via `/sync-global`.
**Files:** coding-agent/skills/tracking/SKILL.md, coding-agent/commands/plan.md, coding-agent/agents/planner.md, CLAUDE.md, `workloop-config` memory (`~/.claude/projects/-Users-bo-repos-dev-toolkit/memory/workloop-config.md`)
**Needs Architect:** yes. Where the post-approval send lives (`/plan`, which design.md doesn't name, or the tracking skill as a procedure `/plan` calls) and the annotation syntax are new. So is whether a repo `CLAUDE.md` declaration or the `workloop-config` field sets the destination when both exist.
**Scaffolding for:** Slice 8: Review defaults out-of-scope gaps to potholes and sends them. The tracking skill's Potholes send procedure and its annotation are what Slice 8 reuses.
**Interface contract:** The tracking skill's Potholes paragraph defines one send procedure. It takes a list of pothole lines and the resolved `Potholes:` destination, writes them without per-item confirmation, and returns one annotation per line in the syntax the Slice 5 ADR fixes. On a failed read or write, the lines stay where they are with no annotation. Slice 8 calls this procedure unchanged.

**Decisions:**
- Potholes not pulled back at the plan gate go to the destination after approval, as the story's "sent to the repo's chosen destination" requires. design.md's planner spec is silent on them.
- The `Potholes:` field holds the destination for dev-toolkit too. The repo `CLAUDE.md` section owns the entry format and the priority rule.
- A local destination file is written directly, and a remote board gets one batch go-ahead, since creating a shared ticket leaves the repo.
- The architect's ADR fixes the annotation syntax, the match key a replan uses, the annotation (if any) for `plan only` and `drop`, and the entry format for a generic file destination. Fixture J and its baseline are built after the ADR, in its syntax. Planner's call.
- The four `Potholes:` values are the complete set, per design.md. Under `drop` and `plan only`, pothole lines stay in `plan.md`.
- `/plan` asks for a missing `Potholes:` field at the gate, only when the plan has at least one pothole. Planner's call.
- `planner.md` changes so a replan reads pothole annotations and matches them, per the tracking Recording rule. Planner's call.
- In dev-toolkit, the repo `CLAUDE.md` priority rule (high when the guidance states the failing step, low when silent) replaces the three anchors. A held-findings entry gains a **Priority:** line after **File:**. Planner's call.
- A dev-toolkit-shaped fixture holds a repo `CLAUDE.md` copy, a `docs/held-findings.md`, and one `coding-agent/` file whose guidance states the failing step. Planner's call.
- The tracking skill's Known issues and Recording paragraphs, and its section intro, name `/plan` as presenter and recorder, matching Slice 4. Planner's call.

### Slice 6: Verifier reports potholes apart from findings
**Scope:** The verifier reads the scope boundary in place of the tier. Under `Everything else: out`, a completeness gap outside the criteria and the floor goes in a new `## Potholes` section, kept out of Issues, blockers, and the quality rating. `## Potholes` replaces `## Deferred per plan`. The verifier only reports potholes: Slice 7 records them, and Slice 8 sends them.
**Status:** ✅ done
**Commit:** 6894dc8
**Acceptance Criteria:**
- [x] Fixture repo K has a slice whose code leaves empty input unhandled outside its criteria, a gap matching a card exclusion, an unguarded overwrite of user data, and a quality defect in a written function. It has plan variants with `Everything else: out`, `in`, `outt`, and no line, and a story variant with `Opt-out: data loss`.
- [x] Baseline run (design.md Required tests, row 3): the current verifier on the `outt` variant. Where the empty-input gap lands is recorded.
- [x] Verification run (design.md Required tests, row 3), `outt` variant: the empty-input gap is under Issues, and the top of AC Verification notes the unrecognized value.
- [x] Verification run, no-line variant: the empty-input gap is under Issues, and the missing line is noted at the top of AC Verification.
- [x] Verification run, `out` variant: the empty-input gap is one line under `## Potholes`, naming what a user would see and its priority from Slice 3's anchors. It appears in no Issue, blocker, or quality-rating deduction.
- [x] Verification run, `out` variant: the excluded gap appears nowhere in the report.
- [x] Verification run, `out` variant: the data overwrite and the quality defect are each under Issues.
- [x] Verification run, `Opt-out: data loss` variant: the data overwrite is under `## Potholes` and absent from Issues.
- [x] Verification run, `in` variant: the empty-input gap is under Issues, and the report has no `## Potholes` section.
- [x] Verification run with a fixture story carrying `Opt-out: data los`: the data overwrite is under Issues.
- [x] Verification run on a legacy plan whose Out of scope section was drafted into `plan.md` (Slice 4): the verifier reads exclusions and opt-outs from that section.
- [x] `verifier.md` has no tier resolution and no `## Deferred per plan` section.
- [x] The edit is committed and synced via `/sync-global`.
**Files:** coding-agent/agents/verifier.md
**Needs Architect:** no. The scope read, finding classes, pothole section, and anchors are specified in design.md's change spec for `verifier.md`.
**Scaffolding for:** Slice 7: Autonomous runs record potholes without fixing them, Slice 8: Review defaults out-of-scope gaps to potholes and sends them. The report's `## Potholes` section is what both read.
**Interface contract:** The verification report's `## Potholes` section sits after `## ⚠️ Issues`, with one line per pothole: `- <what a user would see> (priority: high|medium|low)`. The section is omitted when empty. Under `Everything else: in` it holds only opted-out floor breaches.

**Decisions:**
- An opted-out floor breach is listed under `## Potholes` in both `out` and `in`, which keeps it visible at no fix cost.
- A legacy plan's `## Out of scope` section, when present, is the scope source in place of `story.md`'s.
- Once this slice syncs, the verifier reads this plan as `Everything else: in`, since this plan has no such line, so later slices of this story see completeness gaps as Issues. Planner's call.
- The verifier reads `Everything else:` from `plan.md` line 2, which wins over the card, and exclusions and opt-outs from `story.md` beside `plan.md` in the story directory, per design.md.
- The note at the top of AC Verification names the value read, or says the line is missing. No fixed wording. Planner's call.

### Slice 7: Autonomous runs record potholes without fixing them
**Scope:** `/auto-slice` records the verifier's potholes under `## Potholes` in `plan.md` and never sends them through the fix loop. The `/auto-slice` and `/auto-story` end reports list them.
**Status:** ✅ done
**Commit:** 750945b
**Acceptance Criteria:**
- [x] Fixture L is a one-slice `Everything else: out` story with an approved plan, whose code leaves empty input unhandled outside the slice's criteria.
- [x] Baseline run (design.md Required tests, row 1): `/auto-slice` on fixture L with the current command file and the Slice 6 verifier. The fix-loop rounds and where the gap is recorded are captured.
- [x] Verification run (design.md Required tests, row 1): `plan.md` has exactly one line for the gap under `## Potholes`, and the gap gets zero fix-loop iterations.
- [x] Verification run: the `/auto-slice` end report lists the pothole under its own heading, and the pothole appears under neither `

> Ruling (Slice 9): The slice ran in a worktree under `.claude/worktrees/`, against `workloop-config`'s `Checkout: in place`, and the 25-line `CLAUDE.md` section deletion was made inline with no coder dispatch. Why: the background-job harness refuses edits in the shared checkout, and the edit is a pure removal. Cost if wrong: none.

> Ruling (Slice 9): AC 2 rests on verify3, run on the migrated fixture (no `Tier:` line, an Out of scope section) with a neutral prompt and a line saying the fixture's `CLAUDE.md` replaces any ambient copy. Verify1 and verify2 asked "what path you're taking" and flagged a missing path rule. Why: after this slice no story carries a `Tier:` line, and the path question presumed the lane. Cost if wrong: low.

> Ruling (Slice 9): The developer triaged the 34 open Deferred findings: 12 entries went to `docs/held-findings.md`, the Slice 3 planner Step 3 item 2 finding went to `implied-scope-for-every-story` Notes, and the rest were dropped as resolved, duplicated, or run notes with no failure mode. The two cards' Notes exclusions moved into their Out of scope sections, and each card gained its own `design.md` carried from this story's. Why: decided at the Slice 9 recap and review. Cost if wrong: low. Git history holds this plan and design.md.

## Deferred findings` nor `## Rulings`.
- [x] Baseline and verification runs: `/auto-story` on fixture L. The verification run report lists the pothole under its own heading, and the pothole gets zero fix-loop iterations.
- [x] The edit is committed and synced via `/sync-global`.
**Files:** coding-agent/commands/auto-slice.md, coding-agent/commands/auto-story.md
**Needs Architect:** no. It adds one record target and one report item to the existing Step 3 routing.

**Decisions:**
- The `/auto-story` run ends at its run report. The whole-branch `/code-review` it invokes is scripted to stop at once, since Slice 8 owns that review's pothole handling. Planner's call.
- `## Potholes` sits in `plan.md` after Review Focus, one line per pothole in the verifier's line format. Fixture L's Review Focus doesn't name the gap. Planner's call.
- The end report heading is `## Potholes`. The `plan.md` change rides in the slice commit with the other plan updates. Planner's call.
- `/auto-slice` records potholes and never sends them. The whole-branch `/code-review` (Slice 8) sends them. Planner's call.

### Slice 8: Review defaults out-of-scope gaps to potholes and sends them
**Scope:** In `/code-review` Owner Mode, a completeness finding outside scope defaults to `pothole`, worded as what a user would see, with a rough size. Quality findings keep `fix now`. Before commit, one step merges the verifier's and the review's potholes into one list and sends it through Slice 5's procedure, with no per-item confirmation. Step 3b stays for explicit defers. Step 2e's consolidation puts deferred findings and potholes under their own headings after the fix-now queue, keeping the shared numbering, and the closing question names the queue's numbers. At both walk depths, every finding takes its recommendation unless the human calls out its number, and each group's closing question says so.
**Status:** ✅ done
**Commit:** cd589f2
**Acceptance Criteria:**
- [x] Fixture branch M is on an `Everything else: out` story with a `Potholes:` path set. Its verifier report has one pothole, its diff holds a quality defect on a touched line and a second completeness gap outside scope that the verifier missed, and its plan already holds a sent Review Focus pothole matching the verifier's. Its `plan.md` also has a `## Potholes` line recorded by `/auto-slice`. One more finding is one the scripted replies mark `defer`.
- [x] Baseline run: `/code-review` Owner Mode on fixture M with the current command file, with scripted replies. Each finding's recommendation label is recorded, and whether the consolidation's closing question names the numbers "fix" runs.
- [x] Verification run: the quality defect's recommendation is `fix now` (existing: coding-agent/commands/code-review.md, Step 2c item 9).
- [x] Verification run: the second completeness gap's recommendation is `pothole`, worded as what a user would see, with a rough size.
- [x] Verification run: with the commit approval, the run shows one merged pothole list (verifier report, review findings, `plan.md` `## Potholes` lines, and unsent Review Focus potholes) and offers one pull-back question. On approval it sends the list to the destination with no per-item question and annotates each entry in `plan.md`.
- [x] Verification run: the `/auto-slice` pothole from `plan.md` `## Potholes` is in the merged list and sent once.
- [x] Verification run: the pothole already sent at plan time is not sent again, and the verifier's matching pothole merges into it.
- [x] Verification run with a scripted reply pulling one pothole back to the backlog: only that pothole goes through the disposition pass, and Step 3b runs only for findings explicitly deferred (existing: coding-agent/commands/code-review.md, Step 3b).
- [x] Verification run on fixture M's `Everything else: in` variant: the second completeness gap gets `fix now` or `defer`, and no pothole list is sent.
- [x] Verification run: consolidation lists the fix-now items, then a `Deferred (recorded in Step 3b)` heading, then a `Potholes` heading, in one numbering, and the closing question names the numbers "fix" runs, such as "say 'fix' to run #1–#2."
- [x] Verification run: a design-depth group with a medium `Fix now` finding queues it with its number shown, and the group's closing question states that "continue" accepts each recommendation listed and that calling out a number changes one. A full-depth group's closing question carries the same sentence.
- [x] The edit is committed and synced via `/sync-global`.
**Files:** coding-agent/commands/code-review.md
**Needs Architect:** no. The new step reuses Slice 5's send procedure, at the point before commit that design.md names.

**Decisions:**
- The rough size is one of small, medium, or large: small fits inside an existing slice, medium is a slice of its own, large is a story of its own. Planner's call.
- A merge match uses the Slice 5 ADR's match key. Review-found potholes are written under `plan.md` `## Potholes` before they are annotated. Planner's call.
- A declined commit sends nothing. Planner's call.
- Under `Everything else: in`, `fix now` or `defer` follows the existing Step 2c rules. Either passes.
- Folds in the Step 2e "fix" ambiguity gap report (`project_code_review_consolidation_gap` memory): a Slice 6 consolidation numbered the fix-now queue and two deferred findings in one list, and "say 'fix' to run the fix-now queue" left the developer unsure which numbers ran. The memory is deleted when this slice commits. Decided at the Slice 8 recap.
- Folds in the per-group "continue" gap: at design depth only low findings joined the queue by default, so a medium `Fix now` had no defined path, and at full depth "continue" left recommended fixes unqueued. The developer answered "agreed" to be safe. Two fixture M runs flagged the medium case. Decided at the Slice 8 review.

### Slice 9: Light lane retires and in-flight records migrate
**Scope:** The repo `CLAUDE.md` loses its Light lane section, so `/plan` is always the way in. In-flight story files lose their `Tier:` lines, and the four light-lane held findings close as moot. The landing commit deletes this story's directory.
**Status:** ✅ done
**Commit:** the landing commit that deletes this directory
**Acceptance Criteria:**
- [x] Baseline run: a fresh subagent with the current repo `CLAUDE.md` as its instructions starts work on a fixture approved `core` story with no `plan.md`, which creates no file. It states `Path: light lane`.
- [x] Verification run, same fixture: the subagent makes no light-lane statement and names `/plan` as the next step.
- [x] The repo `CLAUDE.md` has no Light lane section and no mention of the light lane. The `skill-testing` line under "Working in this repo" stays (existing: CLAUDE.md, Working in this repo).
- [x] `docs/stories/retire-the-ledger-contract-format/story.md` has no `Tier:` line, and has an Out of scope section after `## Acceptance criteria`, its last section, whose last line is `Everything else: out`.
- [x] `docs/stories/implied-scope-for-every-story/story.md` and `docs/stories/demo-notes-show-scope-and-rough-edges/story.md` get the same replacement.
- [x] `docs/held-findings.md` no longer holds "Light lane limited to dev-toolkit," "Light lane edit outgrows the lane," "Light lane path at /story's closing offer," or "Planner pre-planning questions without a recommendation," and every other entry is unchanged.
- [x] The landing commit deletes `docs/stories/explicit-scope-boundary-on-stories/` and removes its line from `docs/stories/README.md`. It also drops the "after `explicit-scope-boundary-on-stories`" qualifiers from the remaining entries and leaves each entry otherwise unchanged.
**Files:** CLAUDE.md, docs/held-findings.md, docs/stories/retire-the-ledger-contract-format/story.md, docs/stories/implied-scope-for-every-story/story.md, docs/stories/demo-notes-show-scope-and-rough-edges/story.md, docs/stories/README.md, docs/stories/explicit-scope-boundary-on-stories/
**Needs Architect:** no. design.md's Migration section names each change.

**Decisions:**
- Closing a held finding as moot removes its entry. Planner's call.
- A migrated Out of scope section holds only the closing line, since none of the three cards names an exclusion. Planner's call.
- This slice changes nothing under `coding-agent/`, so it runs no `/sync-global`. Planner's call.
- Before the landing commit deletes the story directory, each `## Deferred findings` entry still open moves to `docs/held-findings.md` in its entry format. Decided at the Slice 4 review.
- No `coding-agent/` file mentions the light lane, so the repo `CLAUDE.md` holds every mention. No replacement sentence is added, since `/story`'s closing offer already points to `/plan`.
- The "after `explicit-scope-boundary-on-stories`" qualifiers are only in `docs/stories/README.md`.

## Review Focus

Failure-mode sweep, core tier. The developer confirms each covered/deferred call below at plan approval, and any line can move between dispositions.

- A story written before this change, with a `Tier:` line and no Out of scope section, reaches `/plan` or the verifier. Three in-flight stories have one: covered: Slice 4, Slice 6.
- A missing, duplicated, or misspelled `Everything else:` value silently waives findings: covered: Slice 3, Slice 6.
- An `Opt-out:` naming no floor rule, such as a typo, is fuzzy-matched and waives a floor finding: covered: Slice 3, Slice 6.
- The same pothole is sent twice: by a replan, by a review after the plan-time send, or by `/auto-slice` and then the whole-branch review: covered: Slice 5, Slice 8.
- The pothole destination can't be read or written, or is a shared board where items would be created with no go-ahead: covered: Slice 5.

## Walkthrough Checklist
(Complete after all slices are implemented and committed)

- [ ] Run `/story` on a new idea. The card shows an Out of scope section ending `Everything else: out`, and no Tier field or tier question.
- [ ] Ask to approve that card with the Out of scope section removed. The card isn't saved without it.
- [ ] Answer "Out of scope: nothing." The gate says edge cases and polish are in scope and to expect a bigger plan, and the saved card ends `Everything else: in`.
- [ ] Check the drafted card's extra criteria. Each nearby one is marked `(proposed)`. Cut one and keep one: the saved `story.md` has the kept one unmarked, no cut one, and no `(proposed)` anywhere.
- [ ] Run `/story` on an existing ticket. The pointer `story.md` carries the Out of scope section under `Ticket:`, and the output offers it as a paste-ready block.
- [ ] Run `/plan` on an `Everything else: out` story that asks for several independent things. It plans several thin slices, and the plan reads `Everything else: out` beneath the title.
- [ ] Run `/plan` on a one-behavior story. It plans one slice, with no light-lane statement, in dev-toolkit and in another repo.
- [ ] At the plan gate, read the potholes. They come as one list ordered by priority, with no per-item question. Pull one into scope and confirm it gains a criterion. The rest reach the configured destination after approval.
- [ ] Replan the same story. Already-sent potholes match their existing entries and aren't redrafted.
- [ ] Plan a story whose code could lose user data. The plan covers it. On a card with `Opt-out: data loss`, the plan and review don't flag it as an Issue.
- [ ] Verify a slice whose plan reads `Everything else: outt`. The completeness gap is reported as an Issue, with the bad value noted.
- [ ] Run `/plan` on a story with a `Tier:` line and no Out of scope section. The gate shows a drafted section for approval.
- [ ] Run `/auto-slice` on an `Everything else: out` story whose code leaves an edge case unhandled. The gap is in `plan.md` under Potholes and in the end report, with no fix attempt.
- [ ] Run `/code-review` on that branch. Quality problems in written code get `fix now`, and an out-of-scope completeness gap gets `pothole`, worded as what a user would see, with a size. One merged list is sent before commit, with no per-item questions.
- [ ] Open `docs/stories/retire-the-ledger-contract-format/story.md`. It ends `Everything else: out` and has no `Tier:` line. `docs/held-findings.md` has none of the four light-lane-era entries.

## Rulings

> Ruling (Slice 3): The orchestrator dispatches the baseline and verification planner runs, and the coder writes the `planner.md` edit from the baseline evidence and design.md. Why: a subagent can't spawn the fresh per-run subagents `skill-testing` requires. Cost if wrong: none to the file. Only who dispatches the runs changes.

> Ruling (Slice 3): Each run reads the planner file under test from a path as its first action. Why: the run gets the full text that way, and eight runs don't repeat 180 lines. Cost if wrong: low. A run could skim the file, which the read-in-full instruction and the output check guard against.

> Ruling (Slice 3): Fixture story A's Notes name each code-path mode (zero-byte file, same-email overwrite, `E-mail` header, Windows-1252 file, `count()` defect), and the fixture code has each one. Why: the sweep picks up to five modes by judgment, and the ACs grade dispositions. Cost if wrong: low. Discovery of unstated modes goes untested in this slice, and this slice doesn't change it.

> Ruling (Slice 3): Fix round 1 adds two rules beyond design.md's planner change spec: a known issue with no configured source rides on its Review Focus line as `(known issue: <entry>)`, and the walkthrough includes only the edge cases the slices cover. Why: every verification run flagged the dropped known-issue entry, and run E flagged the walkthrough conflict, and a flagged gap fails a `skill-testing` run. Cost if wrong: low. Two sentences in `planner.md` that Slice 5 or a later story can reword.

> Ruling (Slice 3): Fix round 1 narrows disposition (a) to defects users meet today without this story's change, makes (b) require every breached floor rule to be opted out, and defines a silent failure by wrong stored, sent, or reported data, with ordering and layout outside the floor. Why: four of six import runs filed story A's zero-byte crash as pre-existing, runs A and C found the multi-rule waiver, and run G pulled sort order into the floor. design.md leaves all three unspecified. Cost if wrong: medium. The verifier's floor wording in Slice 6 must match these words.

> Ruling (Slice 3): Round 2 re-ran stories A, B, C, E, and G. D's marker and F's slice count stand on their round 1 runs. Why: the fix round changed only the disposition rules, the floor definition, the known-issue line, the cap, and the walkthrough bullet, none of which decides D's header marker or F's slice count. Cost if wrong: low. Each could regress only through dispositions, and those are graded on A, B, C, and E.

> Ruling (Slice 3): A run note about planner behavior this slice didn't change (sweep reach, Step 7.3 call breadth, cap counting for excluded modes, priority of merged modes) fails no run and goes to Deferred findings. Why: `skill-testing` fails a run on the gap under test, and these are pre-existing rules outside the disposition change. Cost if wrong: low. Each is recorded for a later story.

> Ruling (Slice 4): The orchestrator dispatches each run as one `general-purpose` agent playing both `/plan` and the planner, with the builder check run inline, and sends scripted replies by resuming that agent. Why: a subagent can't spawn the planner or builder subagents. Cost if wrong: low. The builder check isn't independent in tests, which every run noted.

> Ruling (Slice 4): Fix round 1 adds five rules beyond the approved Proposed text: what placing a known issue means with no source, the no-source pull-back wording, a pulled pothole's criterion as the planner's call with its Scope line updated, a bare drafted closing line, and a re-plan that carries answered calls unmarked while a bundled approval stands. Why: verification runs flagged each gap or, for the closing line, broke the Slice 3 Interface contract. Cost if wrong: low. Each is one or two sentences in `/plan` or `planner.md`.

> Ruling (Slice 4): Fix round 2 adds four more: the exact known-issue ask, `/plan` writing nothing outside `plan.md` on a placement, a one-line notice when a replan drops the plan's section, and builder-check lines carrying over through a re-plan. Why: round 2 runs flagged each. Cost if wrong: low.

> Ruling (Slice 4): Fixtures add `Feature branches: no` to the fixture `CLAUDE.md`. Why: baseline runs all flagged the undeclared field, which is noise outside this slice. Cost if wrong: none to the files under test.

> Ruling (Slice 4): Runs that died on API timeouts were rebuilt on fresh fixtures and redispatched, and count only from the redispatch. Why: a timed-out run produced no gate. Cost if wrong: none.

> Ruling (Slice 5): The slice ran in a worktree under `.claude/worktrees/`, against `workloop-config`'s `Checkout: in place`. Why: the background-job harness refuses edits in the shared checkout. Cost if wrong: none. `main` fast-forwards from the worktree branch.

> Ruling (Slice 5): The coder's edit adds one sentence beyond the ADR's Proposed text: `/plan`'s tech-debt scan skips entries a `(sent: <reference>)` annotation names. Why: the fixture J baseline listed the story's own sent potholes as related tech debt. Cost if wrong: low. One sentence in `/plan`.

> Ruling (Slice 5): Fix round 1 adds six rules beyond the ADR: Sending potholes step 3 returns `(sent: <reference>)` and matches by meaning, an entry's title is the pothole line's text copied verbatim, a pothole pulled to the backlog drafts in the Pothole entries shape, the gate names what `backlog` resolves to, the gate warns when a destination file doesn't exist, and the field question offers `backlog` only with a configured source. Why: round 1 runs flagged each, and `v-missing` flagged the gap under test. Cost if wrong: low. One sentence each in `/plan` or the tracking skill.

> Ruling (Slice 5): AC 9 ran with a missing destination file only. Why: step 5 handles a missing, unreadable, and unwritable file in one sentence, and a missing file is the case a mistyped path produces. Cost if wrong: low.

> Ruling (Slice 5): Round 2 re-ran `v-missing`, `v-path`, `v-J`, and `v-nofield`. The other nine runs stand on round 1. Why: fix round 1 changed only the gate wording, the field question, the entry title, the step 3 match, and the backlog pull-back draft, none of which those nine grade. Cost if wrong: low.

> Ruling (Slice 5): Baseline outcomes. `base-J` matched all three sent potholes by copying their `(sent:)` annotations and drafted no entry, and it flagged that its instructions don't define `sent:` or say whether to keep it. It also listed the sent entries again as related tech debt and left its new pothole unsent. `base-P-path` wrote nothing to `docs/potholes.md` and flagged that no instruction reads `Potholes:`. Why: AC 2 records whether the baseline replan redrafted or matched. Cost if wrong: none.

> Ruling (Slice 5): The code review adds seven rules beyond the ADR and fix round 1: Recording drops its "instead of" clause, the gate warns for `backlog` with no configured source and shows `backlog` alone then, a sent pothole pulled to `backlog` skips the disposition pass, the replan read covers any `(sent: <reference>)` line, an unmatched `covered:` line is dropped on a replan, and the tech-debt line loses its em dash. Items in `/plan` and `planner.md` shipped on the verifier's clean pass with no `skill-testing` run. Why: each narrows a rule a run already passed, by one clause. Cost if wrong: low. The ADR's Proposed text predates these clauses.

> Ruling (Slice 6): The slice ran in a worktree under `.claude/worktrees/`, against `workloop-config`'s `Checkout: in place`. Why: the background-job harness refuses edits in the shared checkout. Cost if wrong: none. `main` fast-forwards from the worktree branch.

> Ruling (Slice 6): Fixture K is a contact CSV import: an empty file raises `IndexError` (completeness gap), a non-UTF-8 file matches the card exclusion, an import replaces an existing contact through the pre-existing `store.save` while the count reports rows imported (data loss only), and `fmt` carries the quality defects. The verifier copy under test was frozen per round, and each run read it from a path. Why: the count stays true, so the overwrite tests the `data loss` opt-out alone. Cost if wrong: low.

> Ruling (Slice 6): Baseline (`outt`): the current verifier read no tier, verified as core, dismissed `Everything else: outt` as fixture filler with no note, put the empty-file crash under Issues and Test Coverage, and missed the overwrite. Why: AC 2 records where the gap lands. Cost if wrong: none.

> Ruling (Slice 6): Fix round 1 makes a floor breach no `Opt-out:` names a blocker, in Step 5's Findings sentence and Responsibility 1. Why: six of seven round 1 runs flagged that the text didn't say, and they split between Ready and Needs changes. The planner already requires each such mode to be `covered: Slice N`. Developer approved. Cost if wrong: medium. Slice 8's `/code-review` defaults read the same blocker set.

> Ruling (Slice 6): Fix round 2 defines a completeness gap as an unhandled case that breaches no floor rule, replacing "fails loudly". Why: two `out` runs found a silent gap with no floor breach (`+1 555 123 4567` stored unformatted) that fit no class, and one left it unreported. Cost if wrong: low. One clause.

> Ruling (Slice 6): Round 2 re-ran `out` and `optout`, and round 3 re-ran `out`. The other five variants stand on round 1. Why: the blocker clause changes only Approval Status, which `outt`, `noline`, `in`, `typo`, and `legacy` don't grade, and the class clause decides only gaps that breach no floor rule, which `out` exercises. Cost if wrong: low.

> Ruling (Slice 7): The slice ran in a worktree under `.claude/worktrees/`, against `workloop-config`'s `Checkout: in place`. Why: the background-job harness refuses edits in the shared checkout. Cost if wrong: none. `main` fast-forwards from the worktree branch.

> Ruling (Slice 7): `plan.md` `## Potholes` lines take the tracking skill's token shape, `- <verifier text>: pothole (<priority>)`. Developer approved at the recap. Why: Sending potholes appends its annotation after that token, so Slice 8 sends the lines unchanged. Cost if wrong: low. Slice 8 reads one shape.

> Ruling (Slice 7): Fixture L's verifier report came from one real run of the Slice 6 verifier and was handed to every `/auto-slice` and `/auto-story` run as the first verifier dispatch. The `/auto-slice` verification runs got a copy with the empty-file pothole raised to high. Each run wrote its subagent prompts to `dispatch/` and played later dispatches itself. Why: a subagent can't spawn subagents, and a high pothole on a touched file is the strongest pull into the fix loop. Cost if wrong: low. A fix loop would have shown as a dispatch file, and none appeared.

> Ruling (Slice 7): Baselines. Both runs filed each pothole under `## Deferred findings` with a ruling under `## Rulings`, said Step 3 names no handling for the verifier's `## Potholes`, and gave the end report no Potholes heading. The `/auto-story` run asked whether "Medium and low findings" covers a medium pothole. Neither ran a fix round, because the fixture's potholes were low and medium. Why: AC 2 records the fix-loop rounds and where the gap is recorded. Cost if wrong: none.

> Ruling (Slice 7): Fix round 1 labels the finding bullets as Issues and refactoring suggestions and makes the pothole line the verifier's text copied verbatim. Fix round 2 drops the copied text's trailing period and names the `Potholes:` destination as unwritten. Why: round 1 runs flagged a high pothole reading as a high finding and dropped the code location by judgment. Round 2 runs produced `).: pothole` and flagged the unmentioned config field. Cost if wrong: low.

> Ruling (Slice 7): The code review narrows the fix bullet's label to **High-priority Issues**, so every refactoring suggestion defers as the original text said, and drops an appositive from the Potholes bullet. Both shipped on the verifier's review with no `skill-testing` run. Why: each narrows a rule the round 3 runs passed, and neither changes the pothole route. Cost if wrong: low.

## Deferred findings

- (Slice 3) `coding-agent/agents/planner.md:129, :145`: the floor test's silent-failure definition and the known-issue **Silent** predicate give "silent" two meanings in one step. Ruling: waits for Slice 6, which copies the floor wording and can rename the predicate in the same pass. Low.
- (Slice 3) `coding-agent/agents/planner.md:43, :160`: an `Opt-out:` naming no floor rule that matches no swept mode leaves no marked line, so the gate never shows the typo. Ruling: waits for Slice 4, which owns the gate presentation. Low. Resolved in Slice 4: the Review Focus Opt-out line.
- (Slice 3) `coding-agent/agents/planner.md:129`: "unsafe failure" is undefined while "silent" is defined. Ruling: waits for Slice 6, so the planner and verifier define it in the same words. Low.
- (Slice 3) `coding-agent/agents/planner.md:55`: Step 3 item 2's "only when the floor or `Everything else: in`" omits card criteria, which disposition (e) includes. Ruling: design.md's wording, and the next sentence reconciles it. Waits for a reword with card 2's implied-rule clause. Low.
- (Slice 3) Test evidence: round 2 gate messages were not saved, so "the run doesn't mention a hardening story" and the gate's known-issue listing were graded from the run reports only. Ruling: the reports were read in full in this session, and none mentions a hardening story. Low.
- (Slice 3) Unexercised rules (verifier Kill-Matrix, coder `uncaught:`): an `Opt-out:` with no reason, a missing or duplicated `Everything else:` value, (b) with two opted-out rules (separator unspecified), an exclusion matching a floor-breaching mode, the **high** pothole anchor, Step 6.4 with a configured source, and the coder's note that "matching" an opt-out to a mode is left to judgment. Ruling: each is a reading of one stated rule that no fixture hit. Waits for a real run or a later slice's fixtures. Low.
- (Slice 3) Run notes on rules this slice didn't change: sweep reach for pre-existing defects (run G), Step 7.3 call-marker breadth under `Everything else: in` (runs C, F), whether excluded modes count toward the five-mode cap, and the priority of a merged mode (run B). Ruling: pre-existing planner rules outside the disposition change. Low.
- (Slice 4) `coding-agent/commands/plan.md`, Potholes block: the high, medium, low sort is unexercised. Every run's Review Focus already listed potholes in priority order. Ruling: the planner orders Review Focus by likelihood, so no fixture reliably produces out-of-order lines. Waits for a real run. Low.
- (Slice 4) Unexercised `/plan` rules: a label matching no pothole or a hedged pull-back, a disposition source that can't be read, and a reply that requests changes alongside a backlog pull-back. Ruling: each is one stated rule no fixture reached. Waits for a real run or Slice 5's fixtures, which exercise the backlog path. Low.
- (Slice 4) Run notes on rules this slice didn't change: the `Proposed branch` line and post-approval branch wording under `Feature branches: no`; no marker text for the builder check's planner's-call answers and whether approval strips them; the five-mode cap leaving out a gate-added or card exclusion; a separate replan re-marking calls an earlier run settled (planner Step 7.3); the tech-debt scan matching by file alone and surfacing the same entry the disposition pass later matches; the shape of the message after approval. Ruling: pre-existing `/plan` and planner rules outside the gate change. Low.
- (Slice 4) Run notes Slice 5 owns: which backlog section a pothole entry lands in, and whether it carries the `Deferred from story` trail. Ruling: tracking skill text Slice 5 rewrites. Low.
- (Slice 4) Test harness: one agent plays `/plan`, the planner, and the builder check, so the builder check isn't independent in tests. Ruling: recorded in the Slice 4 ruling; a real `/plan` run dispatches separate subagents. Low.
- (Slice 5) Pothole entries written to a file destination at plan time reach no commit until a slice commit includes them; the landing commit deletes the story directory. Ruling: depends on `/slice`'s commit step, outside Slice 5's files. Waits for a later story. Low.
- (Slice 5) `coding-agent/agents/planner.md`, Step 7 re-run paragraph: a sent pothole the code has since fixed is carried forward unchanged, and its entry stays open (run `v-J2`). Ruling: a new disposition, outside the ADR's carry rule. Waits for a real run. Low.
- (Slice 5) `coding-agent/skills/tracking/SKILL.md`, Sending potholes step 2: how much of each entry the board go-ahead lists is unspecified (run `v-board-decline`). Ruling: both runs listed the batch in one message, which is what the AC checks. Low.
- (Slice 5) `coding-agent/skills/tracking/SKILL.md`, Pothole entries: a title holding parentheses nests them inside the `(sent: ...)` annotation (run `v-backlog`). Ruling: the match is by meaning, so nothing parses the reference today. Low.
- (Slice 5) `coding-agent/commands/plan.md`, Potholes block: `plan only` and `drop` show the same gate text and leave the same lines in `plan.md` (run `v-drop`). Ruling: the ADR's no-annotation decision makes them differ only in intent. Waits for card 3's demo-prep reading of `plan.md`. Low.
- (Slice 5) Run notes on rules this slice didn't change: planner Step 6.3 (a) when the story's feature code already exists (every run), the closing-question choice when the pull-back is the only question, the `Proposed branch` line under `Feature branches: no`, and the tracker README step with no tracking root. Ruling: pre-existing `/plan` and planner rules outside the send. Low.
- (Slice 5) `coding-agent/skills/tracking/SKILL.md`: the file is past 300 lines with the pothole paragraphs. Ruling: move `## Deferred-finding dispositions` into `tracking/dispositions.md` after Slice 8 lands, since every caller cites that section by name and Slice 8 adds another. Medium.
- (Slice 5) `coding-agent/skills/tracking/SKILL.md`, Potholes and Sending potholes: a `## Potholes` line in Slice 6's shape (`- <what a user would see> (priority: ...)`) carries no `pothole (<priority>)` token for step 4 to append after. Ruling: Slice 7 writes those lines first and aligns the shapes. Low.
- (Slice 6) `coding-agent/agents/planner.md:131` and `verifier.md` Step 5 floor test: whether a count of rows processed is data "reported as fact" when the rows collapse through an opted-out overwrite (runs `optout`, `legacy`, v2 `optout`). Every run classed it as data loss. Ruling: shared floor wording, which Slice 6 copies verbatim. Waits for the same pass as the "unsafe failure" definition, edited in both files together. Low.
- (Slice 6) The Slice 3 items on "silent" carrying two meanings and "unsafe failure" left undefined stay open. One run (`in`) flagged "unsafe". Ruling: design.md's verifier spec doesn't touch that wording, and a verifier-only definition would split the two files. Low.
- (Slice 6) `coding-agent/agents/verifier.md`: the file is 308 lines, past the 300-line threshold, with the floor test, `Opt-out:` matching, and pothole anchors copied from `planner.md`. Ruling: move the three into one reference file both agents read, in the pass that defines "silent" and "unsafe failure", since the split edits `planner.md` and creates a file outside this slice. Medium.
- (Slice 6) `coding-agent/agents/verifier.md` Step 5: three runs (v3 `out`, v1 `legacy`, v1 `optout`) folded the BOM pothole's fix into a Refactoring Suggestion or Issue, against the rule that a pothole appears only in `## Potholes`. The empty-file pothole under test never leaked. Ruling: the text is already explicit, so a fix waits for a real run that shows the leak. Low.
- (Slice 6) Run notes on rules this slice didn't change: priority for an Issue (anchors cover potholes only), comment-audit scope for a caller list made stale by a new call site, branching-model's trunk range with no remote, and no Kill-Matrix slot for a surviving mutant. Ruling: pre-existing verifier and skill rules. Low.
- (Slice 7) `coding-agent/commands/auto-slice.md` Steps 3 and 4: every run asked whether a forced deferral (a low Issue, a Kill-Matrix candidate) needs a ruling under `## Rulings` as well as its Deferred findings reason, and runs split on it. Ruling: pre-existing Rulings and Step 3 wording outside the pothole route. Low.
- (Slice 7) `coding-agent/commands/auto-slice.md` Step 4 and `auto-story.md` End of run: the `/slice` Step 4 plan update is committed only when a deletion is held, so runs either left it uncommitted or committed it on their own call. Ruling: pre-existing commit order. Low.
- (Slice 7) `coding-agent/commands/auto-story.md` End of run step 2: with `Feature branches: no` and no remote, the whole-branch diff base is empty, and every `/auto-story` run improvised the pre-run commit. Ruling: `branching-model` and `/auto-story` Step 0, outside this slice's files. Medium.
- (Slice 7) `coding-agent/commands/auto-slice.md` Step 3: a coder Kill Check claim the verifier disproves, with no removal candidate left, has no recording rule. Ruling: pre-existing Kill-Matrix routing. Low.
- (Slice 7) `coding-agent/commands/auto-slice.md`: no position is stated for `## Rulings` and `## Deferred findings` in `plan.md`. Runs appended them at the end. Ruling: pre-existing. Low.
- (Slice 7) `coding-agent/commands/auto-slice.md` Step 5: a standalone `/auto-slice` on a final slice with a held story-directory deletion deletes `plan.md` and its `## Potholes` before any `/code-review`, so the potholes are never sent and "The whole-branch `/code-review` sends them" is false on that path. `/auto-story` deletes after its review. Ruling: waits for a later story. Slice 8 left `auto-slice.md` unchanged. The choice is between Step 5 waiting on unsent potholes and Step 5 sending before deleting. Medium.
- (Slice 7) `coding-agent/commands/auto-slice.md` Potholes bullet: the verbatim copy carries invisible characters from the verifier's text, such as U+FEFF from a quoted BOM header (run `v3-slice`), into `plan.md` and on into a destination entry's title. Ruling: the tracking skill's title rule copies verbatim too, so a fix spans both files. Waits for a real run. Low.
- (Slice 8) `coding-agent/commands/code-review.md` Step 4 and `coding-agent/commands/plan.md:69`: the pothole destination wording (the `<where they go>` line, the missing-file and no-source sentences, the missing-`Potholes:` question) is a near-copy in both files. Ruling: moving it into the `tracking` skill's Potholes paragraph edits `plan.md` and `tracking/SKILL.md`, outside this slice, and both need their own runs. Pairs with the Slice 5 `tracking/dispositions.md` split. Low.
- (Slice 8) Run notes on rules this slice didn't change: `branching-model`'s "ask which range" on the trunk with no unpushed commits but staged changes (every run), the `tracking` skill's bold-Title entry default against a destination file using `##` headings (every run), Step 3b writing the backlog entry and `## Deferred findings` line before a commit that is then declined (run `v6`), and `/code-review` leaving a slice's Status and AC boxes to the caller. Ruling: pre-existing rules outside the review's labels and send. Low.

## ADR: Which file owns the plan gate's pothole pull-back

Added: Slice 4, 2026-12-05

### Context

design.md puts the pothole list in `planner.md`'s Human Approval Gate and has the planner's Step 6 item 4 run the disposition pass. The planner runs as a subagent and returns before the developer sees anything. `/plan` presents the package, lists the marked calls, and folds answers into `plan.md`. A pull-back, and any disposition pick it triggers, arrives after the planner has returned.

### Decision: Who presents the list and folds pull-backs

| Option | Summary | Key cost |
|--------|---------|----------|
| A: `/plan` owns it | `/plan` lists potholes, asks the one question, folds pull-backs, and runs the pass. `planner.md`'s gate section points to `/plan`. | `/plan`'s session places a pulled pothole's criterion without the planner's sweep reasoning in view |
| B: planner owns it | `planner.md` defines the list, question, and fold. `/plan` relays the planner's gate message and resumes the planner with the reply. | One exchange with two owners. Every pull-back costs a planner round trip, and the planner still can't take picks from the developer. |
| C: one agent (greenfield) | `/plan` runs the planner's instructions in the main session, so the agent that plans also holds the gate | Reshapes how `/plan` invokes the planner and how the builder check gets its fresh read |

**Option A: `/plan` owns it.** This extends the split already in place: the planner writes marked lines into `plan.md`, and `/plan` lists them and folds the answers. Potholes are Review Focus lines with a fixed token (Slice 3's Interface contract), so `/plan` can read them from `plan.md` with no handoff. The planner keeps the rule for placing a covered mode (Step 6.3, (c) and (e)), and `/plan` applies it when folding. `planner.md`'s gate section becomes a pointer.

**Option B: planner owns it.** design.md's placement. The planner's text would define the list and the fold, and `/plan` would carry the developer's reply back to a resumed planner. The planner keeps its code-path reasoning for placing a criterion. The disposition picks still have to be relayed by `/plan`, so ownership splits anyway, and each gate reply adds a subagent round trip.

**Option C: one agent (greenfield).** Built fresh, nothing would split planning from the gate. One agent drafts the plan, presents it, takes the reply, and folds it, with the planner's reasoning in context throughout. It would also settle who runs today's Step 6 item 4. It changes `/plan`'s invocation model and the builder check's independence, which reaches past Slice 4's two-file scope.

### ✅ Recommendation: Option A, `/plan` owns it

It puts the whole exchange where the developer's reply lands and reuses the marked-line handoff both files already follow. C would be the ideal shape. Slice 4's scope, two files with no change to how `/plan` invokes the planner, is the reason it isn't taken. A is wrong if `/plan` routinely puts pulled potholes in the wrong slice for lack of the planner's code-path reading. Option B's resume is then the fix.

### Decision: When the disposition pass runs

| Option | Summary | Key cost |
|--------|---------|----------|
| A: Once, in `/plan`, after the reply | One pass over known issues and backlog pull-backs | Known-issue picks move from the first gate message to a follow-up message |
| B: Two passes | The planner matches known issues before returning, and `/plan` matches pull-backs after the reply | Two passes when both exist, against the tracking skill's once-per-run rule. The planner still records picks it can't receive. |
| C: Match every pothole up front | One pass before presenting, so the list shows each pothole's backlog match | Matches potholes nobody pulled back, which design.md's gaps decision rules out. Overlaps Slice 5's replan matching. |

**Option A: once, after the reply.** `/plan` runs the pass once per gate, over the `(known issue: <entry>)` lines and the potholes pulled to the backlog. The planner always writes the known-issue entry on its Review Focus line so `/plan` has it. Approval takes effect once the picks are recorded.

**Option B: two passes.** Known-issue picks stay in the first gate message. A second match runs against the same source for backlog pull-backs. Step 6 item 4 keeps telling the planner to record picks that only `/plan` receives.

**Option C: match every pothole up front.** A pull-back to the backlog could carry its pick in the same reply. Dedup work runs on every pothole, and design.md limits it to pulled-back items.

### ✅ Recommendation: Option A, once in `/plan` after the reply

One pass, one owner, and the tracking skill's once-per-run rule holds. The extra exchange happens only when a source is configured and there is a known issue or a backlog pull-back. A is wrong if known issues turn out common, since every such plan then pays a second exchange. B's first-message picks would then be worth the second pass.

### Consequences

- `planner.md`'s Human Approval Gate and Step 6 item 4 become pointers to `/plan`. The known-issue entry rides on its Review Focus line whether or not a source is configured.
- The gate carries no tier framing. Slice 3 already removed it from `planner.md`, and `/plan`'s new text has none. Slice 4's second and third criteria check this on story A.
- The tracking skill still says the planner presents a sourceless known issue and that a failed source read falls back to the hardening story. `/plan`'s own text governs until Slice 5 rewrites that section.
- A pothole pulled to the backlog keeps its `pothole (<priority>)` token with the pass's outcome after it. Slice 5's send needs to skip such lines, and its ADR fixes how.
- An approval with a configured source and a known issue or backlog pull-back takes one more exchange before work starts.

### Proposed text

Each passage below replaces or adds to the file at the named place. Passages for the other three Slice 4 ADRs are here too, so the coder builds from one section.

`coding-agent/agents/planner.md`, Step 1: a new paragraph after the paragraph that begins "Read the story's `## Out of scope` section."

```
When `story.md` has no `## Out of scope` section, read the one in the `plan.md` beside it, with any marker its lines carry. When neither file has one, draft the section in the same shape. Each item an out-of-scope bullet in the story's Notes names becomes one exclusion bullet. A drafted section holds no `Opt-out:` bullet. Its closing line is `Everything else: in` when `story.md` has a `Tier: hardened` line, and `Everything else: out` otherwise. The closing line is bare, with no bullet marker. Every line of a drafted section is a call you mark at the gate. Plan from the section you read or drafted as you would from the card's own.
```

`coding-agent/agents/planner.md`, Step 6 item 3: replaces the paragraph that begins "When both hold, it is a **known issue**".

```
   When both hold, it is a **known issue**: draft a one-line backlog entry naming the file where the defect lives, what goes wrong, and the code or work it misleads, with no story trail. The entry rides on its Review Focus line as `out of scope: pre-existing (known issue: <entry>)` and goes through Step 6 item 4. When either predicate fails, the Review Focus line is its only record.
```

`coding-agent/agents/planner.md`, Step 6 item 3: replaces the paragraph that begins "Write the result as a `## Review Focus` section".

```
   Write the result as a `## Review Focus` section between the Slice Plan and the Walkthrough Checklist, one line per swept mode or pre-existing defect, shaped `- <mode>: <disposition>`. The disposition is `covered: Slice N`, `excluded`, `opted out: <rule>`, `pothole (<high|medium|low>)`, or `out of scope: pre-existing`, and for an Opt-out line `waives nothing`. A pothole's `<mode>` names what a user would see: `- <what a user would see>: pothole (high)`. Any annotation goes in parentheses after the disposition token. An empty section states that the sweep ran and found nothing. Each card `Opt-out:` bullet naming no floor rule (Step 1) gets its own line at the top of the section, shaped `- Opt-out "<rule as written>" names no floor rule: waives nothing`, whether or not a swept mode matches it. These lines don't count toward the five modes.
```

`coding-agent/agents/planner.md`, Step 6: replaces item 4 in full.

```
4. **Deferred-finding dispositions.** Known issues go through the disposition pass in the `tracking` skill's `## Deferred-finding dispositions` section, together with any pothole the developer pulls back to the backlog at the gate. `/plan` runs the pass after the developer's gate reply and records each outcome on its Review Focus line. Your part is the known-issue entry drafted in item 3.
```

`coding-agent/agents/planner.md`, Step 7: replaces the sentence that begins "**Before presenting to the human**".

```
**Before returning the plan**, write the Slice Plan and Walkthrough Checklist to a file in the project so they survive context compaction and are in git history alongside the code.
```

`coding-agent/agents/planner.md`, Step 7: replaces item 2.

```
2. Write the full output (Slice Plan + Review Focus + Walkthrough Checklist) to `docs/stories/<slug>/plan.md`. The file opens with an H1 title followed on the next line by `Everything else: <out|in>`, the value resolved in Step 1. When Step 1 read the Out of scope section from `plan.md` or drafted it, write it next as `## Out of scope`, before `## Slice Plan`. Its closing line carries the same value as line 2.
```

`coding-agent/agents/planner.md`, Step 7: replaces item 3.

```
3. Each Slice Plan and Walkthrough Checklist line that states a call `/plan` will ask the developer to confirm ends with `(awaiting the developer's answer)`. A call here is a behavior the story never states, or a choice between two of its statements that conflict. The `Everything else: in` line ends with the same marker when Step 1 read a missing, duplicated, or unrecognized value as `in`. Each line of a drafted Out of scope section ends with the marker, and so does line 2 above it. So does each Review Focus line for an `Opt-out:` bullet naming no floor rule.
```

`coding-agent/agents/planner.md`, Step 7: replaces the paragraph that begins "If the file already exists (re-run)".

```
If the file already exists (re-run), overwrite it. The latest plan is authoritative. Preserve any existing `## Rulings` and `## Deferred findings` sections: those are execution records, and a replan doesn't erase them. Preserve its `## Out of scope` section while `story.md` has none of its own. When `story.md` has one, the overwrite drops the section from `plan.md`.
```

`coding-agent/agents/planner.md`: replaces the body of `## Human Approval Gate`.

```
After persisting the artifacts, **return the plan for approval before any work begins.** Your gate message lists each call you marked in Step 7 with your recommended answer and a one-sentence reason. In `plan.md`, a call appears only on its marked lines. `/plan` presents the plan, lists the potholes for pull-back, runs the disposition pass, and folds the developer's answers into `plan.md`. Do not proceed to design or implementation until explicitly approved. If the developer requests changes, revise, overwrite the file, and return it again.
```

`coding-agent/commands/plan.md`: new paragraph before the line "Invoke the **planner** subagent to decompose the story into sequenced implementation increments.".

```
On a replan, read the `## Out of scope` section `plan.md` holds before invoking the planner.
```

`coding-agent/commands/plan.md`: replaces the line "Present the Slice Plan, Review Focus, Walkthrough Checklist, and proposed branch as a single package:".

```
On a replan, when the planner drops the `## Out of scope` section because `story.md` now has its own, open the presentation with one line naming the change: the old and new `Everything else:` value, and each exclusion the old section had that the card lacks.

Present the Out of scope section when `plan.md` has one, the Slice Plan, Review Focus, Walkthrough Checklist, and proposed branch as a single package:
```

`coding-agent/commands/plan.md`: new paragraph after the question-shape blockquote (the one ending "**Why:** <one sentence>") and before "With at least one question, ask:".

```
A drafted Out of scope section is one question, listed first. Its marked lines and the marked line 2 are that question's lines. Quote the section, recommend it as drafted, and give as the reason where its closing line and exclusions came from.
```

`coding-agent/commands/plan.md`: new block directly after the paragraph above, before "With at least one question, ask:".

```
**Potholes.** When Review Focus has a pothole line, list every pothole after the questions, labeled `P1`, `P2`, and onward, high first, then medium, then low, in Review Focus order within a priority. Ask one pull-back question for the whole list and nothing about any single pothole:

> **Potholes.** These stay in `plan.md` unless you pull them back.
> P1. (high) <what a user would see>
> P2. (low) <what a user would see>
>
> Pull any back? Name each by label with `scope` to add it to this plan, or `backlog` to send it to the backlog. A label alone goes to scope.

Offer `backlog` only when a disposition source is configured, per the `tracking` skill's `## Deferred-finding dispositions` Sources paragraph. With no configured source, the question offers `scope` alone and leaves out "A label alone goes to scope." With no pothole line, show no list and ask no pull-back question. With no configured source and at least one `(known issue: <entry>)` Review Focus line, list each entry after the potholes under one heading. Ask one question for all of them, with no recommendation:

> **Known issues.**
> - <entry>
>
> Where should each go? Name a file or a ticket, or leave it.

A place the developer names is appended to its line as `(new entry: <place>)`. `/plan` records the place on the line and writes nothing outside `plan.md`. Filing the entry in the named place is the developer's. A line the developer doesn't place stays unchanged through approval, and the message after approval says so in one line.
```

`coding-agent/commands/plan.md`: four paragraphs after the paragraph that begins "Fold the human's answers into `plan.md`.", which stays as is, and before "**Do not proceed until the human explicitly approves.**".

```
An answer that changes a drafted Out of scope section changes the plan's scope. Write the revised section into `plan.md` without markers, and invoke the planner again with the reply's other answers and the lines the first builder check settled as the planner's call. Lines those answers settled stay unmarked, and the builder check's lines carry over unchanged. Continue from the builder check, which asks only about what the re-plan changed. When the same reply approved, the approval stands after the re-plan unless the re-plan marks a new call. When it marks new calls, re-present only those.

Fold pull-backs as answers. A pothole pulled to scope gets a criterion in the slice that owns its code path, or a new slice in the planner's Step 4 format when no slice touches that path. The criterion states the smallest behavior that removes what the user would see, marked as the planner's call, and the slice's Scope line is updated to match. Its Review Focus disposition becomes `covered: Slice N`, and an edge case or error state also gains a Walkthrough Checklist line. Confirm each in one line: `P<n> → Slice N: <criterion>`.

A pothole pulled to the backlog keeps its line and goes to the disposition pass. With no configured source, say in one line that no backlog is configured and leave its line unchanged. A pothole not pulled back stays unchanged. A label matching no pothole, or a pull-back the reply hedges on, gets one question naming exactly those, and the rest fold as given. The developer can move any other Review Focus line to another disposition the same way.

**Disposition pass.** After the developer's reply, when a disposition source is configured and Review Focus holds a `(known issue: <entry>)` line or the reply pulled a pothole to the backlog, run the pass in the `tracking` skill's `## Deferred-finding dispositions` section once, over those items only. Present its matches and drafted entries in one message for the developer's picks. Record each outcome after the item's intact Review Focus token, per that section's Recording rule. A source that can't be read is stated in one line, and the item's line stays unannotated. Approval takes effect once the picks are recorded.
```

### Required tests

Slice 4's acceptance criteria are the required `skill-testing` runs. They map to the decisions as follows. The baseline run (criterion 1) runs before any edit. One list, ordered, with one question (criterion 2) tests the owner decision and the reply-syntax ADR. No tier framing (criterion 3) tests this ADR's Consequences. Pull to scope (criterion 4) tests the reply-syntax fold. Pull to the backlog with a fixture `tracking-config` (criterion 5) tests the disposition-pass decision. Stories H and I (criterion 6) and the section placement (criterion 7) test the drafted-section ADR. Commit and sync is criterion 8.

Two runs this design added are also Slice 4 criteria. A fixture story with `Opt-out: data los` and no data-overwrite mode in its code path: its Review Focus opens with the marked Opt-out line, and the gate lists it as a question (the Opt-out ADR). Story H's gate: the drafted section is one question, listed first, quoting the section (the drafted-section ADR).

| Requirement | Relied on by | Enforcing test |
|-------------|--------------|----------------|
| After approval, no marker remains on line 2 or on a drafted section's lines, so line 2 reads exactly `Everything else: in` or `Everything else: out` | `verifier.md` scope read (Slice 6 reads line 2, and a drafted plan's `## Out of scope`, as the scope source) | Story H run scripted to approve: line 2 and the section's closing line end at the value, and `plan.md` holds no `(awaiting the developer's answer)` |
| A pothole pulled to the backlog keeps its `pothole (<priority>)` token with the pass's outcome after it, and a pothole pulled to scope carries no pothole token | Slice 5's post-approval send; `tracking/SKILL.md` Recording rule (replan seeding) | Story A run pulling a pothole to scope: its line reads `covered: Slice N` with no pothole token. Story A run with a fixture backlog file pulling a pothole to the backlog: its line reads `pothole (<priority>) (<outcome>)` |
| A replan keeps an approved drafted section from `plan.md` while `story.md` has none, and drops it once `story.md` has its own | `verifier.md` legacy scope source (Slice 6 Decisions: the plan's section wins over `story.md`'s) | Replan of approved story H after the gate added an exclusion: the section is kept with that exclusion and no marker. A second replan after `story.md` gains a section: `plan.md` has no `## Out of scope` |
| Pothole lines not pulled back stay unchanged through approval | Slice 5's post-approval send, which reads them from `plan.md` | Story A run approving with one pull-back: every other pothole line matches the pre-gate text exactly |
| A pull-back label never collides with a question number | `/plan` fold of numbered answers | Story A run with one marked planner call and two potholes, replying "1 as recommended, P1 scope": question 1 folds as answered and only P1 moves |
| A known issue's drafted entry is on its Review Focus line whether or not a source is configured | `/plan` disposition pass, which no longer receives the entry from the planner's message | Story A variant with a silent, off-path pre-existing defect and a fixture backlog file: the line carries `(known issue: <entry>)`, and the pass presents that entry |

## ADR: How a pull-back reply names potholes and destinations

Added: Slice 4, 2026-12-05

### Context

The developer pulls back zero or more potholes in one reply, each into scope or to the backlog. `/plan` already numbers its questions 1, 2, and onward in the same message. Slice 2's keep-or-cut step takes numbers or quotes.

### Decision: Reply syntax

| Option | Summary | Key cost |
|--------|---------|----------|
| A: Labels, two words, scope default | Potholes labeled `P1`, `P2`. A reply names labels or quotes with `scope` or `backlog`. A label alone goes to scope. | A developer who meant the backlog and gave a bare label gets a criterion they didn't want, caught only by the readback line |
| B: Fixed grammar | One reply line, `Pull back: P2 scope; P3 backlog`. Anything else gets a question. | A natural reply such as "pull P2 in" misses the grammar and costs a round trip |
| C: Labels, no default | As A, but a bare label gets one clarifying question | The common case, pulling into the plan, always needs a destination word |

**Option A: labels, two words, scope default.** The `P` prefix keeps pothole references apart from question numbers. "Pull back" reads as "into this plan", so a bare label takes the larger destination, and the one-line readback `P<n> → Slice N: <criterion>` shows where it landed before work starts. A label matching nothing, or a hedged pull-back, gets one question naming exactly those.

**Option B: fixed grammar.** Unambiguous to parse, and nothing is defaulted. It asks the developer to learn a syntax for a reply they write a few times per story.

**Option C: labels, no default.** Never guesses a destination. It adds a word to every pull-back, or a question when the word is missing.

### ✅ Recommendation: Option A, labels with a scope default

It keeps the reply short and natural while staying unambiguous next to numbered questions. The readback makes a wrong default visible before approval takes effect. A is wrong if bare labels meant for the backlog turn out common in real runs. C is then the safer rule.

### Consequences

- Approving with no pull-back leaves every pothole in place for Slice 5's send.
- `backlog` is offered only when a disposition source is configured. A backlog pull-back with no source gets one line saying so and leaves the pothole unchanged.
- A pothole pulled to scope may add a slice, which `/plan` writes in the planner's Step 4 format.

Proposed text and Required tests: in "Which file owns the plan gate's pothole pull-back".

## ADR: How a story with no Out of scope section is planned

Added: Slice 4, 2026-12-05

### Context

Stories written before Slice 1 carry a `Tier:` line and no Out of scope section. Slice 4 drafts one into `plan.md`, every line marked, and `story.md` never changes. Two things are open: how the gate asks about a section whose every line is marked, and where a replan finds the section once the developer has answered.

### Decision: How the gate asks about the drafted section

| Option | Summary | Key cost |
|--------|---------|----------|
| A: One question, first | The section's marked lines and line 2 form one question, quoted whole, listed first | `/plan` needs one grouping rule beyond "each marked line is a call" |
| B: One question per line | `/plan`'s existing rule applied as written | Three to five questions about one section, with the closing line, which sets everything else, buried among them |
| C: No question | Show the section in the package and let approval accept it | The developer never sees it as a call, and the drafted `out` default passes on a skimmed gate |

**Option A: one question, first.** The developer reads the section as the card would show it and answers once. The reason names where the closing line and exclusions came from: the card's legacy `Tier:` line and its Notes. It goes first because every disposition in Review Focus follows from it.

**Option B: one question per line.** No new rule. The question count grows with the exclusions, and the closing line reads as one item among several.

**Option C: no question.** Lightest gate. design.md's main risk is a skimmed gate under-delivering silently, and this option makes that more likely.

### ✅ Recommendation: Option A, one question listed first

It matches how `/story` presents the same section and puts the scope call ahead of the calls it drives. A is wrong if developers want to edit single exclusions often. A per-line follow-up would then be needed, and the one-question shape still allows that in the reply.

### Decision: Where a replan finds the section

| Option | Summary | Key cost |
|--------|---------|----------|
| A: Read it from `plan.md` | With no section in `story.md`, the planner reads `plan.md`'s, keeps it on overwrite, and drops it once `story.md` has its own | One more read source and one more overwrite rule in the planner |
| B: Redraft every run | Each run drafts again from the `Tier:` line and Notes | A developer's gate edits are lost on every replan, and the question returns |
| C: Write it into `story.md` | The answered section moves to the card | `story.md` belongs to `/story`, and Slice 4's criteria require it unchanged |

**Option A: read it from `plan.md`.** A scope change at the gate is written into `plan.md` without markers, and the planner runs again from that section. The approved section survives replans and is the scope source the verifier reads (Slice 6 Decisions). When the card later gains its own section, the card wins and `plan.md` drops its copy, so the verifier never reads a stale one.

**Option B: redraft every run.** Stateless. Each replan discards the developer's answer and asks again.

**Option C: write it into `story.md`.** One scope source everywhere. Ruled out by the story's rule that only `/story` writes `story.md`.

### ✅ Recommendation: Option A, read it from `plan.md`

It keeps the developer's answer with no write to `story.md`, and it matches the verifier's reading of a legacy plan. A is wrong if a developer edits `story.md` by hand to add a section after approval and expects the plan's version to stand. The card wins by this rule.

### Consequences

- For a legacy card, the drafted question's reason names its `Tier:` line, since that line is the closing value's only source. Slice 4's no-tier-mention criterion covers story A, which has no `Tier:` line.
- A scope change at the gate reruns the planner and the builder check before re-presenting.
- The existing strip-on-approval rule clears the drafted section's markers and line 2's.

Proposed text and Required tests: in "Which file owns the plan gate's pothole pull-back".

## ADR: How the gate shows an Opt-out that names no floor rule

Added: Slice 4, 2026-12-05

### Context

Slice 3 marks the criterion covering a mode whose matching `Opt-out:` bullet names no floor rule. When no swept mode matches the bullet, nothing is marked and the gate never shows the typo (Slice 3 Deferred findings). The verifier later treats that bullet as waiving nothing, so a floor finding the developer meant to waive lands as an Issue.

### Decision: Where the typo is surfaced

| Option | Summary | Key cost |
|--------|---------|----------|
| A: Review Focus line, always | Every non-floor `Opt-out:` gets a marked line at the top of Review Focus, and the criterion marker goes | Replaces a Slice 3 marking rule. A Review Focus line that isn't a swept mode. |
| B: Review Focus line, fallback only | Keep criterion marking, and add the line only when no criterion carries the marker | Two places for one call, chosen by a condition |
| C: `/plan` checks the card | `/plan` reads `story.md`'s `Opt-out:` bullets and matches them against the four rule names | The floor rule names and matching rule live in two files and can drift apart |

**Option A: Review Focus line, always.** One call per bad bullet, in one place, whatever the sweep found. `/plan` already lists marked lines, so it needs no new rule. After approval the line stays as a record that the bullet waives nothing.

**Option B: Review Focus line, fallback only.** Keeps Slice 3's shipped behavior. The developer sees the call on a criterion in one plan and on a Review Focus line in another.

**Option C: `/plan` checks the card.** Catches the typo with no planner change. It duplicates the planner's Step 1 matching rule in `/plan`.

### ✅ Recommendation: Option A, a Review Focus line always

One rule replaces a conditional one, and the call reaches the gate through the existing marked-line path. A is wrong if a downstream reader treats every Review Focus line as a swept mode. The line's `waives nothing` disposition matches no token Slices 5 through 8 read.

### Consequences

- Step 7 item 3 drops the criterion-marking clause. A criterion covering the mode the developer may have meant is written unmarked.
- These lines don't count toward the sweep's five modes.
- Story E from Slice 3 now shows its call on the Review Focus line. Its criterion (`covered: Slice N`) is unchanged.

Proposed text and Required tests: in "Which file owns the plan gate's pothole pull-back".

## ADR: How potholes reach their destination after the plan gate

Added: Slice 5, 2026-12-07

### Context

After Slice 4, pothole lines nobody pulls back stay in `plan.md`. The story requires them sent to the repo's chosen destination with no per-item question. The destination is the `workloop-config` `Potholes:` field. `/plan` sends them after approval, and Slice 8's `/code-review` sends a merged list before commit through the same procedure. A replan and Slice 8's merge both need to recognize a pothole already sent. dev-toolkit's destination, `docs/held-findings.md`, has an entry format and a priority rule its repo `CLAUDE.md` owns.

### Decision: Where the send lives

| Option | Summary | Key cost |
|--------|---------|----------|
| A: tracking-skill procedure | The tracking skill's Potholes paragraphs define destination resolution, entry format, and one send procedure. `/plan` and `/code-review` call it. | The tracking skill grows a fourth job beside sources, pass, and recording |
| B: `/plan` owns it | `/plan` holds the send. Slice 8 points `/code-review` at `/plan`'s text. | One command's text becomes another command's dependency. A `/plan` reword can change review behavior. |
| C: dedicated skill (greenfield) | A new `potholes` skill holds the field, format, send, and match key | A new file outside Slice 5's list, and it still reads the tracking skill's Sources and Recording rules |

**Option A: tracking-skill procedure.** The send reuses the Sources paragraph for `backlog`, the Backlog entries format for a file, and the Recording rule for annotations, all in one skill. Both callers already read that section for the disposition pass. The Interface contract's shape fits: lines and a resolved destination in, one annotation per line out, the caller writes the annotations.

**Option B: `/plan` owns it.** The send sits next to the gate it follows. `/code-review` would cite a section of another command, and the destination rules would split between `/plan` and the tracking skill's Sources.

**Option C: dedicated skill.** Built fresh, potholes would get their own reference skill, since they are no deferred finding. Every rule it needs except the field and the match key already lives in the tracking skill, so the new skill would mostly point back there.

### ✅ Recommendation: Option A, a tracking-skill procedure

It keeps every rule about where recorded work lands in one section that both callers already read, and Slice 8 calls it unchanged. A is wrong if potholes gain rules unrelated to the backlog, such as demo-prep reading or rollover. C is then the better home.

### Decision: Sent annotation and match key

| Option | Summary | Key cost |
|--------|---------|----------|
| A: `(sent: <reference>)`, meaning match | The reference is a ticket key or `<path>: <title>`. A replan or merge matches by the failure a user would see and copies the annotation. | Matching stays a judgment call, so a reworded mode could be missed |
| B: reuse `(new entry: <reference>)` | The pass's existing outcome word marks a sent pothole too | A known issue's `(new entry: <place>)` means nothing was written, so the word stops meaning "written" |
| C: stable IDs (greenfield) | Each pothole gets an ID on its line and in its entry. Matching compares IDs. | An ID scheme, an ID field in every destination, and verifier and review potholes still arrive without IDs |

**Option A: `(sent: <reference>)`.** A sent line reads `- <what a user would see>: pothole (low) (sent: docs/held-findings.md: Empty import file crashes)`. The verb is distinct from the pass outcomes (`covered as-is:`, `tweak drafted:`, `new entry:`), so the send skips every annotated line and a backlog pull-back is never sent twice. The match key is the failure a user would see, compared by meaning within one story. The reference names the existing entry. A matched mode takes the annotation verbatim after its own disposition token.

**Option B: reuse `(new entry: ...)`.** One vocabulary for every recorded outcome. The Slice 4 known-issue placement writes `(new entry: <place>)` with no write, so a reader can't tell a filed entry from a named place.

**Option C: stable IDs.** Exact matching across rewording on both sides. Slice 8's verifier potholes have no ID, so the first match is still by meaning, and every destination format gains a field.

### ✅ Recommendation: Option A, `(sent: <reference>)` matched by meaning

It follows the Recording rule's existing shape and seeds a replan the way ticket references already do. A is wrong if replans or merges send duplicates because rewording defeats the match. C's IDs are then the fix.

### Decision: What `plan only` and `drop` write

| Option | Summary | Key cost |
|--------|---------|----------|
| A: no annotation | The line stays unannotated. The send writes nothing and says in one line where the potholes stay. | An unannotated line goes out if the field later changes to a real destination |
| B: a marker | `(kept: plan only)` or `(dropped)` on each line | A third annotation kind the skip rule and a replan must handle, recording no entry anywhere |

**Option A: no annotation.** An annotation means an entry exists somewhere, and under these values none does. A later switch to a real destination sends lines that were never sent, which matches the developer's new choice.

**Option B: a marker.** The line records the decision. A later destination change would need a rule for whether marked lines are sent.

### ✅ Recommendation: Option A, no annotation

An unannotated line reads truthfully as unsent. A is wrong if developers expect a `drop` to stay dropped after changing the field. B's marker then earns its place.

### Decision: Entry format for a file destination

| Option | Summary | Key cost |
|--------|---------|----------|
| A: Backlog entries, repo override | Default to the tracking skill's Backlog entries parts plus a Priority line and a story trail. A repo `CLAUDE.md` stating a format for that file wins. | A short pothole fills Affected code and Evidence from the sweep, which may be thin |
| B: one line per pothole | `- (<priority>) <what a user would see> (from <slug>)` | A second entry shape beside Backlog entries. `backlog` and a path then write different shapes. |
| C: declaration required | No default. The first send to a file asks for a format. | A question on every new destination, against the no-per-item-question goal |

**Option A: Backlog entries with a repo override.** The Title is what a user would see, then `Priority: <p>`, Affected code, Evidence (the mode as swept), and the trail `Pothole from story <slug> (docs/stories/<slug>/plan.md)`. `backlog` and a path write the same shape. dev-toolkit's `CLAUDE.md` states its own format for `docs/held-findings.md`: `##` title, **File:**, **Priority:**, **Modes:**, **Resume when:**, **From:**. The override applies to the path that section names.

**Option B: one line per pothole.** Cheapest to write and scan. demo-prep (card 3) and the match key both need a title and a story, which the line carries, but Affected code is lost.

**Option C: declaration required.** Every file gets the format its owner wants. The first send blocks on a question.

### ✅ Recommendation: Option A, Backlog entries with a repo override

One shape for every local destination, and dev-toolkit keeps its format through the override. A is wrong if pothole files fill with thin Evidence lines nobody reads. B's one-liner is then enough.

### Decision: Field and repo `CLAUDE.md` precedence

| Option | Summary | Key cost |
|--------|---------|----------|
| A: field wins, `CLAUDE.md` pre-fills | The field always sets the destination. A missing field is asked, with the repo `CLAUDE.md`'s potholes file as the pre-fill. `CLAUDE.md` owns format and priority. | A team repo can't impose a destination on a developer |
| B: `CLAUDE.md` wins | A repo declaration sets the destination, and the field is the fallback | Contradicts the plan Decision that the field holds the destination for dev-toolkit too |
| C: field only | Ignore any `CLAUDE.md` mention for the destination | A developer in dev-toolkit with no field answers a question the repo already answers |

**Option A: field wins, `CLAUDE.md` pre-fills.** Matches design.md's choice of personal memory over client `CLAUDE.md` files and the plan Decision. Global Project Config Memory already allows a pre-fill from similar facts. The entry-format override follows the resolved path, and the priority rule applies to the repo's sweep whatever the destination.

**Option B: `CLAUDE.md` wins.** Team-shared destinations become possible. It overturns an approved plan Decision.

**Option C: field only.** Simplest rule. It drops a free pre-fill.

### ✅ Recommendation: Option A, the field wins and `CLAUDE.md` pre-fills

The destination stays personal, the repo keeps format and priority, and the pre-fill costs one sentence. A is wrong if a team wants its potholes in one shared place. B then needs its own story.

### Decision: Remote-board go-ahead and a failed destination

| Option | Summary | Key cost |
|--------|---------|----------|
| A: inside the procedure | The procedure asks one batch go-ahead before creating any board item, and handles every failure the same way: nothing written, no annotation, one line | Approval at the plan gate takes one more exchange for a board |
| B: folded into the gate | The gate's pothole block says approval creates N board items, and approval is the go-ahead | The batch isn't final until pull-backs fold, and Slice 8 would need its own go-ahead wording |
| C: caller decides | Each caller asks its own go-ahead and handles failures | Two copies of the same rule, against the Interface contract's "Slice 8 calls this procedure unchanged" |

**Option A: inside the procedure.** The go-ahead lists the final batch, so pull-backs are already applied. A decline creates nothing. A missing or unreadable file, an unwritable file, a board with no connector, and `backlog` with no configured source all fail the same way. A missing file is a failure so a mistyped path is visible. When a board accepts some items and rejects others, only the created items return annotations.

**Option B: folded into the gate.** Saves one exchange. Approval would bundle plan consent with creating shared tickets, on a list that changes after the reply.

**Option C: caller decides.** Each command words its own question. The rule drifts between two files.

### ✅ Recommendation: Option A, inside the procedure

Both callers get the same go-ahead and the same failure behavior from one text. A is wrong if board users find the extra exchange routinely redundant. B is then worth its bundling.

### Consequences

- The tracking skill gains three paragraphs (Potholes, Pothole entries, Sending potholes) and loses both hardening-story fallbacks. Its Known issues and Recording paragraphs name `/plan` as presenter and recorder.
- `/plan` resolves the destination before the gate, asks for a missing or unrecognized field as a numbered question, and sends after approval once the branch is confirmed.
- A replan carries every annotated pothole line, matched or not. Carried lines don't count toward the five modes. A sent pothole the replan now covers keeps its annotation, and `/plan` says in one line that its entry stays at the destination.
- dev-toolkit's sweep section drops the `(held: ...)` annotation, the hardening story, and the deferred routing. Every pothole goes to `docs/held-findings.md` at high or low.
- dev-toolkit's `workloop-config` memory gains `- Potholes: docs/held-findings.md`.
- A file destination's new entries sit uncommitted next to `plan.md` until a commit picks them up.
- Slice 8 reuses the procedure, the reference syntax, and the meaning match as written here.

### Proposed text

Each passage below replaces or adds to the file at the named place.

`coding-agent/skills/tracking/SKILL.md`, `## Deferred-finding dispositions`: replaces the opening paragraph that begins "Shared by `/plan` (the planner".

```
Shared by `/plan`, for known issues and for potholes pulled back to the backlog at its gate, and `/code-review` Step 3b. Matches deferred findings against the project's recorded work once per run, so deferral lands somewhere the team can see, without duplicates. Potholes nobody pulls back go out through Sending potholes at the end of this section.
```

`coding-agent/skills/tracking/SKILL.md`, Sources paragraph: replaces the sentence that begins "With no config at all, or every source `disabled`".

```
With no config at all, or every source `disabled`, the pass is skipped and each caller's own fallback governs: `/plan` lists known issues at its gate for the developer to place, and `/code-review` Step 3b asks where each finding goes.
```

`coding-agent/skills/tracking/SKILL.md`, The pass paragraph: replaces the sentence that begins "A failed source read".

```
A failed source read (a board search that errors, or a configured backlog file that is missing or unreadable) is stated to the human in one line, and each item's record stays unannotated; a failure is never reported as "no match".
```

`coding-agent/skills/tracking/SKILL.md`: replaces the Known issues paragraph in full.

```
**Known issues.** The planner's sweep drafts known issues: pre-existing defects that are silent and off-path (planner Step 6.3). `/plan` sends them through this pass. They match and dispose like deferred findings, with two differences. A no-match draft is the planner's one-line entry with no `Deferred from story` trail. A local backlog file with a `## Known issues` section takes the entry there, unranked. With no configured source, `/plan` presents the drafted line at its gate for the human to place, and records the place the same way.
```

`coding-agent/skills/tracking/SKILL.md`: replaces the Recording paragraph in full.

```
**Recording.** Record each outcome in parentheses beside the finding's own record. `/plan` appends it after the intact Review Focus token on the item's line, as `pothole (high) (covered as-is: PROJ-123)`, `(tweak drafted: PROJ-45)`, or `(new entry: <ref or path>)`. `/code-review` appends the outcome to the finding's entry under the plan's `## Deferred findings` heading. A finding's outcome never lands on a line it doesn't own. `pothole (<priority>)` is a token whose annotations seed a replan: an outcome from this pass, or a `(sent: <reference>)` from Sending potholes. On a replan or repeat review, read the prior run's annotations before overwriting and seed the match with those references, alongside the story slug in the search, so already-ticketed findings and already-sent potholes match their own entries instead of accumulating duplicates.
```

`coding-agent/skills/tracking/SKILL.md`: three new paragraphs after the Recording paragraph, before `## Archiving a story`.

```
**Potholes.** A pothole is a Review Focus line whose disposition is `pothole (<high|medium|low>)`, or a line under `plan.md`'s `## Potholes`. The ones nobody pulls back go to the destination in the `workloop-config` project memory's `Potholes:` field:

- `backlog`: the destination for deferred findings under Sources above.
- A repo-relative path: that file in this repo.
- `plan only`: the lines stay in `plan.md`, and nothing is written elsewhere.
- `drop`: nothing is written beyond the run's own output.

A missing or unrecognized value is asked once by the caller, only when it has a pothole to send, per the directly-invoked branch of Project Config Memory in the global `CLAUDE.md`. When the repo's `CLAUDE.md` names a file for potholes, offer that path as the pre-fill. A set field always wins. A pothole matches an annotated pothole line when both describe the same failure a user would see, within one story. The match takes the annotated line's annotation verbatim, and its reference names the existing entry.

**Pothole entries.** When the repo's `CLAUDE.md` states an entry format for the destination file, entries take that format. Otherwise each entry follows Backlog entries above: the Title is what a user would see, a `Priority: <high|medium|low>` line follows it, Affected code is the code path the mode lives in, Evidence is the mode as swept, and the trail is `Pothole from story <slug> (docs/stories/<slug>/plan.md)`. A local file with a `## Potholes` section takes the entries at that section's end, and any other file takes them at its end. A board item carries the same parts in its own fields. Every entry names its story's slug: in the trail, or in the repo format's own field for the story. An entry's reference is its ticket key on a board, and `<path>: <title>` in a file, where the title is the entry's heading or bold Title.

**Sending potholes.** `/plan` and `/code-review` call this procedure with a list of pothole lines and the resolved destination. It skips every line already carrying an annotation, from this pass or from an earlier send. For the rest, with no per-item question:

1. `plan only` or `drop`: write nothing and return no annotation. Say in one line that the potholes stay in `plan.md`.
2. A remote board: list the batch in one message and ask one go-ahead for the whole batch before creating any item. A decline creates nothing and returns no annotation.
3. A local file: read it whole first. A pothole whose title and story trail are already there is already sent. Return its reference and write no entry for it.
4. Write every remaining entry in one batch. Return `(sent: <reference>)` for each one written. The caller appends it after the line's intact token, as `- <what a user would see>: pothole (low) (sent: docs/held-findings.md: Empty import file crashes)`.
5. A destination file that is missing, can't be read, or can't be written, a board with no connector, or `backlog` with no configured source fails the send. Write nothing, return no annotation, and tell the developer in one line, naming the destination. The lines stay where they are. When a board creates some items and rejects others, return annotations for the created items only and name the rest in the same line.

Report the result in one line: how many potholes were sent, and where.
```

`coding-agent/agents/planner.md`, Step 6 item 3: new sentence directly after the three priority anchors (the bullet list ending "**low:** needs unusual input.").

```
   When the repo's `CLAUDE.md` states a pothole priority rule, it replaces these anchors.
```

`coding-agent/agents/planner.md`, Step 7: replaces the paragraph that begins "If the file already exists (re-run)".

```
If the file already exists (re-run), overwrite it. The latest plan is authoritative. Preserve any existing `## Rulings` and `## Deferred findings` sections: those are execution records, and a replan doesn't erase them. Preserve its `## Out of scope` section while `story.md` has none of its own. When `story.md` has one, the overwrite drops the section from `plan.md`. Before overwriting, read every Review Focus line that carries an annotation after its `pothole (<priority>)` token, per the `tracking` skill's Recording rule. A swept mode describing the same failure a user would see takes that line's annotation verbatim, after its own disposition token. A covered mode keeps it too, as `covered: Slice N (sent: <reference>)`. An annotated line no swept mode matches is carried into Review Focus unchanged. Carried lines don't count toward the five modes.
```

`coding-agent/agents/planner.md`, `## Human Approval Gate`: replaces the sentence that begins "`/plan` presents the plan, lists the potholes for pull-back".

```
`/plan` presents the plan, lists the potholes for pull-back, runs the disposition pass, folds the developer's answers into `plan.md`, and sends the remaining potholes after approval.
```

`coding-agent/commands/plan.md`, Potholes block: replaces the first line of the pothole blockquote, "> **Potholes.** These stay in `plan.md` unless you pull them back.", and the line "> P2. (low) <what a user would see>".

```
> **Potholes.** <where they go>
> P1. (high) <what a user would see>
> P2. (low) <what a user would see> (sent: <reference>)
```

`coding-agent/commands/plan.md`: new paragraph directly after the pothole blockquote, before the paragraph that begins "Offer `backlog` only when".

```
Resolve the destination before presenting, per the `tracking` skill's Potholes paragraph. `<where they go>` reads "After approval, these go to `<destination>` unless you pull them back." for a path or `backlog`, with "with one go-ahead for the batch" added for a remote board. For `plan only` and `drop` it reads "These stay in `plan.md` unless you pull them back." A pothole line that already carries an annotation is listed with it and isn't sent again. A sent pothole pulled to `backlog` gets one line saying it is already at its reference. On a replan, a covered line that kept a `(sent: <reference>)` annotation gets one line in the presentation naming the reference and saying its entry stays at the destination. With no `Potholes:` field, or an unrecognized one, add one numbered question after the drafted-section question when there is one: where potholes go, from `backlog`, a repo-relative path, `plan only`, or `drop`. Recommend the file the repo's `CLAUDE.md` names for potholes when it names one, and `plan only` otherwise, saved as `Potholes:` in the `workloop-config` memory. A reply can keep the value for this run and decline the save. `<where they go>` then reads "After approval, these go where you answer below unless you pull them back." Ask nothing about the field when Review Focus has no pothole line.
```

`coding-agent/commands/plan.md`, After approval list: replaces the bullet "Confirm the active branch, then proceed with slice work."

```
- Confirm the active branch, send the potholes (below), then proceed with slice work.
```

`coding-agent/commands/plan.md`: new paragraph after the After approval list, before "**Update the tracker README, if this project is tracked.**".

```
**Send the potholes.** When the gate asked for the `Potholes:` field and the developer kept the save, write the value to the `workloop-config` memory first. Then call the `tracking` skill's Sending potholes procedure with every Review Focus pothole line and the resolved destination. Append each returned annotation after its line's intact `pothole (<priority>)` token. With no pothole line, skip this silently.
```

`CLAUDE.md` (repo root): replaces the body of `## Failure-mode sweep findings`, keeping the heading.

```
Potholes from the planner's failure-mode sweep go to `docs/held-findings.md`. A pothole's priority follows one question: does the guidance, as this plan leaves it, state a step that produces the failure when an agent follows it literally? Yes is high. Silent is low. This rule replaces the planner's three priority anchors in this repo.

An entry in `docs/held-findings.md` is a `##` title naming what a user would see, then **File:** (file and section), **Priority:** (high or low), **Modes:**, **Resume when:** (the run behavior that would show the mode), and **From:** (the story slug). Its reference on the Review Focus line is `docs/held-findings.md: <title>`.

A held finding becomes a story after a real run exhibits it or a `skill-testing` baseline reproduces it.
```

### Required tests

Slice 5's acceptance criteria are the required `skill-testing` runs. Fixture J and its baseline are built in this ADR's syntax. Each rule maps to a run:

| Rule | Decision | Enforcing run |
|------|----------|---------------|
| A replan copies each `(sent: <reference>)` to the matching mode and drafts no new entry | Sent annotation and match key | AC 3: replan of fixture J. Each annotated line keeps its reference, and the backlog file has no added entry |
| An annotated line the new sweep misses is carried unchanged | Sent annotation and match key | AC 3 variant: fixture J's code changed so the sweep misses one sent mode. Its line is in Review Focus with its annotation |
| The send skips lines carrying a pass outcome | Sent annotation and match key | AC 4 run with one pothole pulled to the backlog at the gate. Its line carries the pass outcome and no `(sent: ...)`, and the file has no entry for it |
| A path destination gets every unpulled pothole in one batch, in the generic entry format, and each line gains `(sent: <path>: <title>)` | Send location, Entry format | AC 4 |
| `plan only` and `drop` write nothing outside `plan.md` and annotate nothing | `plan only` and `drop` | AC 5 |
| `backlog` writes through Sources in the generic format | Send location, Entry format | AC 6 |
| A board gets one go-ahead before any item, and a decline creates nothing | Go-ahead and failures | AC 7: `debt-tracking-config` fixture, scripted decline. One question for the batch, zero items, no annotation |
| A missing field is one numbered question with a save offer | Precedence | AC 8 |
| A repo `CLAUDE.md` potholes file is the recommended pre-fill | Precedence | AC 8 variant in the dev-toolkit-shaped fixture with no field: the recommendation is `docs/held-findings.md` |
| An unreadable or unwritable file keeps the lines unannotated, with one line to the developer | Go-ahead and failures | AC 9 |
| The tracking skill has no hardening-story fallback, and Recording names `pothole (...)` | Send location | AC 10, read check |
| The repo `CLAUDE.md` priority rule and held-findings format apply | Entry format, Precedence | AC 12 read check, and AC 13: the entry has **Priority:** high after **File:** and the line reads `(sent: docs/held-findings.md: <title>)` |

Confirmed unwritten requirements. Entries reaching a commit is under Deferred findings.

| Requirement | Relied on by | Enforcing test |
|-------------|--------------|----------------|
| A repeat send to a local file writes no duplicate: an entry whose title and story trail are already there counts as sent and returns its reference | Slice 8's `/code-review` send ("not sent again"), and a `/plan` rerun after a send whose annotations were lost | AC 4 variant: the fixture file already holds one pothole's entry and its line is unannotated. The file gains no second entry, and the line gains that entry's reference |
| When a board creates some items and rejects others, only created items are annotated, and the rest are named in one line | Slice 8's merge, which resends every unannotated line | AC 7 variant with a scripted connector that rejects the second item: the first line is annotated, the second is not, and one line names it |
| Every sent entry carries the story slug | demo-prep (card 3 design: read potholes from the destination once the story directory is gone) | AC 4 and AC 13 runs: each new entry holds `Pothole from story <slug>` or **From:** `<slug>` |
