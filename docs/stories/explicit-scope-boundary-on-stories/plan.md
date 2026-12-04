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
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] Baseline run: `/plan` on fixture story A from Slice 3, with the Slice 3 planner, scripted to approve. The gate presentation is recorded.
- [ ] Verification run, story A: the gate shows every pothole in one list ordered high, medium, low, asks one pull-back question for the whole list, and asks nothing per item.
- [ ] Verification run, story A: the gate has no core-tier covered/deferred framing and no tier mention.
- [ ] Verification run with a scripted reply pulling one pothole into scope: its Review Focus line reads `covered: Slice N`, and Slice N gains a criterion for it.
- [ ] Verification run with a scripted reply pulling one pothole to the backlog, and a fixture `tracking-config` backlog file: only that pothole and known issues go through the disposition pass (existing: coding-agent/skills/tracking/SKILL.md, Deferred-finding dispositions), and its outcome is recorded on its line.
- [ ] Fixture story H has `Tier: hardened` and no Out of scope section, and fixture story I has `Tier: core` and none. Verification runs: each `plan.md` carries a drafted Out of scope section, with the planner's awaiting-answer marker on every line (existing: coding-agent/agents/planner.md, Step 7 item 3). H's ends `Everything else: in`, and I's ends `Everything else: out`. Neither `story.md` changes.
- [ ] The drafted section is written to `plan.md` as `## Out of scope`, before the Slice Plan.
- [ ] The edit is committed and synced via `/sync-global`.
**Files:** coding-agent/agents/planner.md, coding-agent/commands/plan.md
**Needs Architect:** yes. design.md puts the gate change in `planner.md`, but `/plan` runs the presentation and folds in the human's answers. Where the pothole list, the pull-back question, and folding pull-backs into `plan.md` live has two real owners. The ADR also fixes the pull-back reply syntax.

**Decisions:**
- A pothole pulled into scope lands in the slice that owns its code path, per the existing `covered` rule. A new slice only when no slice touches that path. Planner's call.
- Known issues are the `out of scope: pre-existing` lines, as in the current planner item 4. Outcomes use the tracking skill's existing annotation syntax.
- A drafted section holds the closing line plus exclusions taken from any out-of-scope bullets in the story's Notes, every line marked. A story with no `Tier:` line and no section drafts `out`. Planner's call.
- Line 2 of `plan.md` carries the same value as the drafted section's closing line. Planner's call.
- With zero potholes, the gate shows no list and asks no pull-back question. Planner's call.

### Slice 5: Potholes reach the repo's destination from the plan
**Scope:** Potholes not pulled back at the gate go to the repo's chosen destination after approval, with no per-item confirmation. Each Review Focus line records where it went, and a replan matches already-sent potholes instead of redrafting them. The tracking skill gains the Potholes paragraph and loses its hardening-story fallbacks. dev-toolkit's sweep-findings section is rewritten for potholes.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] Fixture repo J has a story whose `plan.md` carries pothole lines annotated as sent to a backlog file, which holds their entries.
- [ ] Baseline run (design.md Required tests, row 2): a replan of the fixture J story with the Slice 4 planner and `/plan`. Whether each pothole is redrafted or matched is recorded.
- [ ] Verification run (design.md Required tests, row 2): the replan matches each annotated pothole to its existing entry and drafts no new entry for it.
- [ ] Verification run with `Potholes: <repo-relative path>` set: after approval, every pothole not pulled back is appended to that file in one batch with no per-item question, and each Review Focus line gains its annotation.
- [ ] Verification runs with `Potholes: plan only` and `Potholes: drop`: no file outside `plan.md` is written. With `plan only`, the pothole lines stay in `plan.md`.
- [ ] Verification run with `Potholes: backlog` and a local `tracking-config` backlog file: the potholes land in that file through the existing Sources (existing: coding-agent/skills/tracking/SKILL.md, Sources paragraph).
- [ ] With `Potholes: backlog` on a remote board, the run asks one go-ahead for the whole batch before creating any item.
- [ ] Verification run with no `Potholes:` field: `/plan` asks for it once, and offers to save the answer to the `workloop-config` memory, per global CLAUDE.md "Project Config Memory," directly-invoked branch.
- [ ] Verification run with a destination file path that can't be read or written: the potholes stay in `plan.md`, the developer is told in one line, and no line is annotated as sent.
- [ ] `tracking/SKILL.md` has no hardening-story fallback, and its Recording rule names `pothole (...)` as a token whose annotations seed a replan.
- [ ] dev-toolkit's `workloop-config` memory holds `Potholes: docs/held-findings.md`.
- [ ] The repo `CLAUDE.md` "Failure-mode sweep findings" section routes potholes to `docs/held-findings.md` in its existing entry format. Priority is high when the guidance states a step that produces the failure, and low when the guidance is silent. The section has no `hardening-story.md` and no `deferred: hardening story` wording.
- [ ] Verification run in a dev-toolkit-shaped fixture: a pothole whose guidance states the failing step lands in `docs/held-findings.md` at high priority, in its entry format.
- [ ] The edit is committed and synced via `/sync-global`.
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

### Slice 6: Verifier reports potholes apart from findings
**Scope:** The verifier reads the scope boundary in place of the tier. Under `Everything else: out`, a completeness gap outside the criteria and the floor goes in a new `## Potholes` section, kept out of Issues, blockers, and the quality rating. `## Potholes` replaces `## Deferred per plan`. The verifier only reports potholes: Slice 7 records them, and Slice 8 sends them.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] Fixture repo K has a slice whose code leaves empty input unhandled outside its criteria, a gap matching a card exclusion, an unguarded overwrite of user data, and a quality defect in a written function. It has plan variants with `Everything else: out`, `in`, `outt`, and no line, and a story variant with `Opt-out: data loss`.
- [ ] Baseline run (design.md Required tests, row 3): the current verifier on the `outt` variant. Where the empty-input gap lands is recorded.
- [ ] Verification run (design.md Required tests, row 3), `outt` variant: the empty-input gap is under Issues, and the top of AC Verification notes the unrecognized value.
- [ ] Verification run, no-line variant: the empty-input gap is under Issues, and the missing line is noted at the top of AC Verification.
- [ ] Verification run, `out` variant: the empty-input gap is one line under `## Potholes`, naming what a user would see and its priority from Slice 3's anchors. It appears in no Issue, blocker, or quality-rating deduction.
- [ ] Verification run, `out` variant: the excluded gap appears nowhere in the report.
- [ ] Verification run, `out` variant: the data overwrite and the quality defect are each under Issues.
- [ ] Verification run, `Opt-out: data loss` variant: the data overwrite is under `## Potholes` and absent from Issues.
- [ ] Verification run, `in` variant: the empty-input gap is under Issues, and the report has no `## Potholes` section.
- [ ] Verification run with a fixture story carrying `Opt-out: data los`: the data overwrite is under Issues.
- [ ] Verification run on a legacy plan whose Out of scope section was drafted into `plan.md` (Slice 4): the verifier reads exclusions and opt-outs from that section.
- [ ] `verifier.md` has no tier resolution and no `## Deferred per plan` section.
- [ ] The edit is committed and synced via `/sync-global`.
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
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] Fixture L is a one-slice `Everything else: out` story with an approved plan, whose code leaves empty input unhandled outside the slice's criteria.
- [ ] Baseline run (design.md Required tests, row 1): `/auto-slice` on fixture L with the current command file and the Slice 6 verifier. The fix-loop rounds and where the gap is recorded are captured.
- [ ] Verification run (design.md Required tests, row 1): `plan.md` has exactly one line for the gap under `## Potholes`, and the gap gets zero fix-loop iterations.
- [ ] Verification run: the `/auto-slice` end report lists the pothole under its own heading, and the pothole appears under neither `## Deferred findings` nor `## Rulings`.
- [ ] Baseline and verification runs: `/auto-story` on fixture L. The verification run report lists the pothole under its own heading, and the pothole gets zero fix-loop iterations.
- [ ] The edit is committed and synced via `/sync-global`.
**Files:** coding-agent/commands/auto-slice.md, coding-agent/commands/auto-story.md
**Needs Architect:** no. It adds one record target and one report item to the existing Step 3 routing.

**Decisions:**
- The `/auto-story` run ends at its run report. The whole-branch `/code-review` it invokes is scripted to stop at once, since Slice 8 owns that review's pothole handling. Planner's call.
- `## Potholes` sits in `plan.md` after Review Focus, one line per pothole in the verifier's line format. Fixture L's Review Focus doesn't name the gap. Planner's call.
- The end report heading is `## Potholes`. The `plan.md` change rides in the slice commit with the other plan updates. Planner's call.
- `/auto-slice` records potholes and never sends them. The whole-branch `/code-review` (Slice 8) sends them. Planner's call.

### Slice 8: Review defaults out-of-scope gaps to potholes and sends them
**Scope:** In `/code-review` Owner Mode, a completeness finding outside scope defaults to `pothole`, worded as what a user would see, with a rough size. Quality findings keep `fix now`. Before commit, one step merges the verifier's and the review's potholes into one list and sends it through Slice 5's procedure, with no per-item confirmation. Step 3b stays for explicit defers.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] Fixture branch M is on an `Everything else: out` story with a `Potholes:` path set. Its verifier report has one pothole, its diff holds a quality defect on a touched line and a second completeness gap outside scope that the verifier missed, and its plan already holds a sent Review Focus pothole matching the verifier's. Its `plan.md` also has a `## Potholes` line recorded by `/auto-slice`.
- [ ] Baseline run: `/code-review` Owner Mode on fixture M with the current command file, with scripted replies. Each finding's recommendation label is recorded.
- [ ] Verification run: the quality defect's recommendation is `fix now` (existing: coding-agent/commands/code-review.md, Step 2c item 9).
- [ ] Verification run: the second completeness gap's recommendation is `pothole`, worded as what a user would see, with a rough size.
- [ ] Verification run: with the commit approval, the run shows one merged pothole list (verifier report, review findings, `plan.md` `## Potholes` lines, and unsent Review Focus potholes) and offers one pull-back question. On approval it sends the list to the destination with no per-item question and annotates each entry in `plan.md`.
- [ ] Verification run: the `/auto-slice` pothole from `plan.md` `## Potholes` is in the merged list and sent once.
- [ ] Verification run: the pothole already sent at plan time is not sent again, and the verifier's matching pothole merges into it.
- [ ] Verification run with a scripted reply pulling one pothole back to the backlog: only that pothole goes through the disposition pass, and Step 3b runs only for findings explicitly deferred (existing: coding-agent/commands/code-review.md, Step 3b).
- [ ] Verification run on fixture M's `Everything else: in` variant: the second completeness gap gets `fix now` or `defer`, and no pothole list is sent.
- [ ] The edit is committed and synced via `/sync-global`.
**Files:** coding-agent/commands/code-review.md
**Needs Architect:** no. The new step reuses Slice 5's send procedure, at the point before commit that design.md names.

**Decisions:**
- The rough size is one of small, medium, or large: small fits inside an existing slice, medium is a slice of its own, large is a story of its own. Planner's call.
- A merge match uses the Slice 5 ADR's match key. Review-found potholes are written under `plan.md` `## Potholes` before they are annotated. Planner's call.
- A declined commit sends nothing. Planner's call.
- Under `Everything else: in`, `fix now` or `defer` follows the existing Step 2c rules. Either passes.

### Slice 9: Light lane retires and in-flight records migrate
**Scope:** The repo `CLAUDE.md` loses its Light lane section, so `/plan` is always the way in. In-flight story files lose their `Tier:` lines, and the four light-lane held findings close as moot. The landing commit deletes this story's directory.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] Baseline run: a fresh subagent with the current repo `CLAUDE.md` as its instructions starts work on a fixture approved `core` story with no `plan.md`, which creates no file. It states `Path: light lane`.
- [ ] Verification run, same fixture: the subagent makes no light-lane statement and names `/plan` as the next step.
- [ ] The repo `CLAUDE.md` has no Light lane section and no mention of the light lane. The `skill-testing` line under "Working in this repo" stays (existing: CLAUDE.md, Working in this repo).
- [ ] `docs/stories/retire-the-ledger-contract-format/story.md` has no `Tier:` line, and has an Out of scope section after `## Acceptance criteria`, its last section, whose last line is `Everything else: out`.
- [ ] `docs/stories/implied-scope-for-every-story/story.md` and `docs/stories/demo-notes-show-scope-and-rough-edges/story.md` get the same replacement.
- [ ] `docs/held-findings.md` no longer holds "Light lane limited to dev-toolkit," "Light lane edit outgrows the lane," "Light lane path at /story's closing offer," or "Planner pre-planning questions without a recommendation," and every other entry is unchanged.
- [ ] The landing commit deletes `docs/stories/explicit-scope-boundary-on-stories/` and removes its line from `docs/stories/README.md`. It also drops the "after `explicit-scope-boundary-on-stories`" qualifiers from the remaining entries and leaves each entry otherwise unchanged.
**Files:** CLAUDE.md, docs/held-findings.md, docs/stories/retire-the-ledger-contract-format/story.md, docs/stories/implied-scope-for-every-story/story.md, docs/stories/demo-notes-show-scope-and-rough-edges/story.md, docs/stories/README.md, docs/stories/explicit-scope-boundary-on-stories/
**Needs Architect:** no. design.md's Migration section names each change.

**Decisions:**
- Closing a held finding as moot removes its entry. Planner's call.
- A migrated Out of scope section holds only the closing line, since none of the three cards names an exclusion. Planner's call.
- This slice changes nothing under `coding-agent/`, so it runs no `/sync-global`. Planner's call.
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

## Deferred findings

- (Slice 3) `coding-agent/agents/planner.md:129, :145`: the floor test's silent-failure definition and the known-issue **Silent** predicate give "silent" two meanings in one step. Ruling: waits for Slice 6, which copies the floor wording and can rename the predicate in the same pass. Low.
- (Slice 3) `coding-agent/agents/planner.md:43, :160`: an `Opt-out:` naming no floor rule that matches no swept mode leaves no marked line, so the gate never shows the typo. Ruling: waits for Slice 4, which owns the gate presentation. Low.
- (Slice 3) `coding-agent/agents/planner.md:129`: "unsafe failure" is undefined while "silent" is defined. Ruling: waits for Slice 6, so the planner and verifier define it in the same words. Low.
- (Slice 3) `coding-agent/agents/planner.md:55`: Step 3 item 2's "only when the floor or `Everything else: in`" omits card criteria, which disposition (e) includes. Ruling: design.md's wording, and the next sentence reconciles it. Waits for a reword with card 2's implied-rule clause. Low.
- (Slice 3) Test evidence: round 2 gate messages were not saved, so "the run doesn't mention a hardening story" and the gate's known-issue listing were graded from the run reports only. Ruling: the reports were read in full in this session, and none mentions a hardening story. Low.
- (Slice 3) Unexercised rules (verifier Kill-Matrix, coder `uncaught:`): an `Opt-out:` with no reason, a missing or duplicated `Everything else:` value, (b) with two opted-out rules (separator unspecified), an exclusion matching a floor-breaching mode, the **high** pothole anchor, Step 6.4 with a configured source, and the coder's note that "matching" an opt-out to a mode is left to judgment. Ruling: each is a reading of one stated rule that no fixture hit. Waits for a real run or a later slice's fixtures. Low.
- (Slice 3) Run notes on rules this slice didn't change: sweep reach for pre-existing defects (run G), Step 7.3 call-marker breadth under `Everything else: in` (runs C, F), whether excluded modes count toward the five-mode cap, and the priority of a merged mode (run B). Ruling: pre-existing planner rules outside the disposition change. Low.
