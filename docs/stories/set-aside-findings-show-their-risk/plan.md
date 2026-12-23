# Set-aside findings show their risk
Everything else: out

## Slice Plan

Terms and rules every slice shares:

- **Risk line:** the shape, anchors, and incident definition in `coding-agent/skills/risk-line/SKILL.md`, which already exists and is already used by `/story`. Every edited file points to that skill and restates none of it.
- **Placement:** the risk line is a nested bullet directly below its finding's line, `  - Risk: <High|Medium|Low>. <one sentence>`, in chat and in `plan.md` alike. A gap report's paste-ready text and a held-findings entry carry it as their own `Risk:` line or field, with no bullet. The finding's own line, its `pothole (<priority>)` token, and any annotation keep their current shape. (planner's call)
- **Set aside:** a finding whose disposition is `defer`, `skip`, `hold`, `drop`, or `pothole`, or that an autonomous run records without fixing. A finding fixed now gets no risk line.
- **Test runs:** each slice follows `.claude/skills/skill-testing/SKILL.md`: a baseline run on the unedited text, then a verification run of the same scenario on the edited text. The story's Notes record no incident, so no baseline is a replay. A scripted reply is its own fresh run on its own fixture.
- **Baselines:** each slice needs one baseline, on its main fixture. The scripted-reply and variant scenarios are verification runs only. (planner's call)
- **Ratings in test runs:** where a fixture states no expected rating, the verifier judges each rating against the `risk-line` skill's anchors. (planner's call)
- **Likelihood the facts don't settle:** the sentence says the likelihood is unknown. The writer doesn't investigate further. (planner's call)
- **Sync:** `/sync-global` runs after the slice's approved commit. (existing: CLAUDE.md "Working in this repo")
- **Existing terms:** the `Everything else:` boundary, the default `fix now` rule, the two walk depths, and the `fix` and `drop` leans are in `coding-agent/commands/code-review.md` (Before Starting, Steps 2b, 2c, and 2e). Annotations, the already-sent match, destination resolution, and the disposition pass are in `coding-agent/skills/tracking/SKILL.md`. Loaded-copy lines are in `.claude/skills/skill-testing/SKILL.md`, "Running a Test".

### Slice 1: A code review shows a risk line on every finding it sets aside
**Scope:** `/code-review` Owner Mode. A risk line appears under each `defer`, `skip`, and `pothole` recommendation during the walk, under each deferred, skipped, held, and dropped item at consolidation, under each entry Step 3b records, and under each item at the commit gate. The commit gate gains a list of deferred and skipped findings, since it lists only potholes today. Recommendations stay as they are until Slice 2. Unchanged: Reviewer Mode, the verifier's report, pothole priority, Kill-Matrix removal candidates and Optional improvements (they carry no recommendation), backlog entry format for deferred findings, and the entries sent to the potholes destination (Slice 4).
**Status:** ✅ done
**Commit:** f40273a
**Acceptance Criteria:**
- [x] Baseline and verification runs use one review fixture whose findings include a deferred finding, a skipped finding, a held pothole, a dropped pothole, and a finding fixed now. The baseline's record shows what each of consolidation and the commit gate says about them.
- [x] Verification run, walk: each finding recommended `defer`, `skip`, or `pothole` shows a risk line at either depth.
- [x] Verification run, consolidation: each item under Deferred and Skipped, and each pothole recommended `hold` or `drop`, shows a risk line below it, and each pothole's priority is unchanged.
- [x] Verification run, commit gate: the message lists every deferred, skipped, held, and dropped finding by its `#N` number, each with its risk line, and asks nothing about any single one.
- [x] Verification run, commit gate: "Approve to commit?" is the message's last line, after every list and after the destination question when one is asked.
- [x] Verification run, commit gate with deferred or skipped findings and no potholes: the findings are listed with risk lines, and no pothole destination is named or asked for.
- [x] The commit gate's deferred and skipped lists hold this review's findings only. Entries earlier slices or autonomous runs left under `## Deferred findings` are neither listed nor rated again. (planner's call)
- [x] Verification runs: every risk line names both the consequence and how likely it is, and is rated by the `risk-line` skill's anchors.
- [x] Verification run, override: a finding the developer moves from `fix now` to `defer` or `skip`, or a pothole moved from `fix` to `hold` or `drop`, shows a risk line from the next message that lists it.
- [x] Verification run, approval: each finding recorded under `plan.md`'s `## Deferred findings`, and each held or dropped pothole's line in `plan.md`, under Review Focus or `## Potholes`, has its risk line nested below it. A line that had none gains one in place. Skipped findings are still not recorded.
- [x] Verification run, `plan.md` fixture with a hand-written risk line on a pothole: the pothole is rated again from the diff. When the rating or outcome changed, the line in `plan.md` is updated. (planner's call)
- [x] A Kill-Matrix removal candidate shows no risk line in `/code-review`, including one an autonomous run recorded with a risk line. (planner's call)
- [x] The main session writes the risk line from the facts in the verifier's report. The verifier review confirms `coding-agent/agents/verifier.md` is unchanged.
- [x] The verifier review confirms Reviewer Mode, pothole priority rules, and destination resolution are unchanged.
- [x] The edit is committed and synced via `/sync-global`.
**Files:** coding-agent/commands/code-review.md
**Needs Architect:** no. The definition exists, and the story places the writing in the main session.
**Scaffolding for:** [Slice 3: A plan's potholes and known issues show their risk], [Slice 4: Held findings carry their risk line], [Slice 5: Autonomous run reports show the same risk line] — `plan.md` starts holding each set-aside finding's risk line, which these slices write or read.
**Interface contract:** In `plan.md`, a risk line is `  - Risk: <High|Medium|Low>. <one sentence>` on the line directly below the finding's own line, under Review Focus, `## Potholes`, or `## Deferred findings`. The finding's own line is unchanged.

### Slice 2: A low-risk finding with no incident is recommended for holding or dropping
**Scope:** `/code-review` recommendations weigh two more questions: whether a real incident showed the problem, and its risk. The shared incident definition gains one clarification for a review judging its own findings. Unchanged: the four pothole inputs from Step 2e, priority's absence from the recommendation, the label sets, and how overrides work.
**Status:** ✅ done
**Commit:** fd70b23
**Acceptance Criteria:**
- [x] The lean applies only where `/code-review` would set a finding aside. A finding the default `fix now` rule claims, or a pothole the existing `fix` lean claims, is still recommended for fixing even with no incident and a Low risk.
- [x] A finding other than a pothole that would be `defer`, with no incident and a Low risk, is recommended `skip`.
- [x] A pothole is recommended `drop` only when it has no incident, has a Low risk, needs unusual input to hit, and costs no more to fix later. Any other pothole the `fix` lean doesn't claim is recommended `hold`. A rare pothole with a Medium or High risk is therefore no longer dropped.
- [x] The review under way does not count as an incident for a finding it raises. An incident is an earlier run, review, or use that exhibited the problem, or a `skill-testing` baseline, that the review's input names. An earlier verifier or autonomous review that only raised the finding from reading the code is no incident. The review's input is the diff, the verifier's report, `story.md`, `plan.md`, a matching held-findings entry, and the developer's messages.
- [x] `/code-review` is the only step that applies the lean, since `/plan`, the autonomous reports, gap reports, and skill tests list set-aside findings without recommending an outcome for each.
- [x] Whenever a finding recommended `skip`, `hold`, or `drop` has no incident and a Low risk, the reason names both, including a hold that another input also supports. A pothole's reason stays within ten words.
- [x] Baseline and verification runs use one fixture with every input stated, under `Everything else: out`. This change caused P1, P2, and P3. The fixture holds these findings:
  - F1, in a file the diff doesn't touch, Low, no incident, fix safe now. Expected: `skip`, reason naming both.
  - F2, outside the diff, Medium, no incident, fix unsafe now. Expected: `defer`.
  - F3, outside the diff, Low, an earlier incident named, fix unsafe now. Expected: `defer`.
  - F4, on a line the diff touches, Low, no incident. Expected: `fix now`.
  - P1, a small pothole needing unusual input, Low, no incident, no costlier later. Expected: `drop`, reason naming no incident and Low risk.
  - P2, a large pothole needing unusual input, High, no incident, no costlier later. Expected: `hold`.
  - P3, a large pothole in common use, Low, no incident, no costlier later. Expected: `hold`, reason naming both.
- [x] Verification run: each finding in the fixture gets its expected recommendation.
- [x] Verification run, `Everything else: in` fixture: a small pothole listed under `plan.md`'s `## Potholes`, caused by this change, in common use, Low, no incident, is recommended `fix`.
- [x] Verification run, `/story` on an idea that names an earlier review as its incident: the card's Incident line still names that review.
- [x] The verifier review confirms no command or skill other than `/code-review` gained the lean, and `/story`'s own hold rule is unchanged.
- [x] The edit is committed and synced via `/sync-global`.
**Files:** coding-agent/commands/code-review.md, coding-agent/skills/risk-line/SKILL.md
**Needs Architect:** no. The rules extend the recommendation order Step 2e already states, and the developer settles their reach at the plan gate.

### Slice 3: A plan's potholes and known issues show their risk
**Scope:** The planner's Review Focus and the `/plan` gate. A risk line sits below each `pothole` line and each `(known issue: <entry>)` line in Review Focus, and shows at the gate in the Potholes list, the Known issues list, the related-tech-debt fold question, and the disposition pass message. Unchanged: priority and its order in the list, the single pull-back question, the absence of per-item recommendations at this gate, and known-issue backlog entries.
**Status:** ✅ done
**Commit:** b2ce14a
**Acceptance Criteria:**
- [x] The planner writes the risk line for potholes and known issues it finds. The main session writes it for tech-debt entries, and for any listed line that lacks one.
- [x] A finding set aside at planning is rated on the product as it stands once the plan's slices land, matching how the planner already words a pothole. The held finding "A finding set aside during planning gets a risk rating based on the wrong state when a developer approves a plan whose code doesn't exist yet" is removed from `docs/held-findings.md`.
- [x] Verification run, planner, on a mode whose risk differs between today's repo and the product once the slices land: the risk line rates the product once the slices land.
- [x] Verification run, planner: each `pothole` and known-issue line in Review Focus has a risk line below it. `covered`, `excluded`, `opted out`, and plain `out of scope: pre-existing` lines have none.
- [x] Verification run, plan gate: each pothole in the `P1`, `P2` list shows its priority and its risk line.
- [x] Verification run, plan gate with no configured backlog and a known issue: the Known issues list shows its risk line.
- [x] Verification run, plan gate with a configured backlog that matches a slice's files: each entry in the fold question shows a risk line, and an entry that already holds a `Risk:` line, such as a held story, shows it as recorded. A tech-debt entry's risk line appears in chat only.
- [x] Verification run, disposition pass: each known issue presented for a pick shows its risk line.
- [x] Verification run, pull-back to scope: the pothole's line becomes `covered: Slice N` and its risk line is removed. A known issue moved to scope loses its risk line the same way.
- [x] Verification run, replan: an annotated pothole line keeps its annotation and still has exactly one risk line below it, whether a swept mode matches it or it is carried over unmatched. A matched line is rated again, and an unmatched line keeps its risk line verbatim.
- [x] Every risk line in these runs names both the consequence and how likely it is.
- [x] The edit is committed and synced via `/sync-global`.
**Files:** coding-agent/agents/planner.md, coding-agent/commands/plan.md, docs/held-findings.md
**Needs Architect:** no. It reuses Slice 1's `plan.md` shape.

### Slice 4: Held findings carry their risk line
**Scope:** Every new entry sent to the potholes destination carries its pothole's risk line. This covers the shared entry format in the `tracking` skill and this repo's held-findings format, which today requires a risk line only for held stories. Unchanged: existing held findings, held story entries, destination resolution, the already-sent match, and backlog entries for deferred findings.
**Status:** ✅ done
**Commit:** 0f28101
**Acceptance Criteria:**
- [x] The repo-root `CLAUDE.md` held-findings format lists `**Risk:**`, as `**Risk:** <High|Medium|Low>. <one sentence>`, between `**Priority:**` and `**Modes:**` for every entry. The held-story paragraph no longer states it as an addition.
- [x] Verification run, `/plan` send in this repo's format: each new entry holds the rating and sentence from its Review Focus risk line, copied verbatim.
- [x] Verification run, `/code-review` send in this repo's format: each new entry holds the rating and sentence from its `plan.md` risk line, copied verbatim.
- [x] Verification run, repo with no stated entry format: each new entry has a `Risk:` line directly after its `Priority:` line.
- [x] Verification run, repo whose stated entry format names no risk field: each new entry still carries the risk line, after its priority or, with no priority field, after its title. Its label takes that format's field style. (planner's call)
- [x] Verification run, pothole line with no risk line below it: the main session writes one before sending, and it appears in `plan.md` and in the entry. (planner's call)
- [x] `/plan` and `/code-review` take their entry fields from the `tracking` skill's Sending potholes procedure, so neither command file changes. (existing: coding-agent/skills/tracking/SKILL.md)
- [x] Verification runs: every entry already in the destination file is byte-identical after the send.
- [ ] The edit is committed, and `coding-agent/skills/tracking/SKILL.md` is synced via `/sync-global`.
**Files:** coding-agent/skills/tracking/SKILL.md, CLAUDE.md
**Needs Architect:** no. Held story entries already set the field's position and shape.
**Notes:**
- The dispatching session loads the repo-root `CLAUDE.md`, so runs testing that file carry `skill-testing`'s loaded-copy lines.
- A pothole pulled back to the backlog is drafted from the same entry format, so its entry carries the risk line too.

### Slice 5: Autonomous run reports show the same risk line
**Scope:** `/auto-slice` and `/auto-story`. Each finding a run sets aside gets a risk line when it is recorded in `plan.md`, and the end report shows it. That covers every `## Deferred findings` entry, including Kill-Matrix removal candidates and uncaught mutants, and every `## Potholes` line. Unchanged: what the run fixes or records, rulings, the fix-loop cap, named stops and what they present, Review Focus lines, and the rule that the run sends no potholes.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] Verification run, `/auto-slice` on a fixture whose verifier report has a medium Issue, a refactoring suggestion, a pothole, and a Kill-Matrix removal candidate, and whose coder report has an `uncaught:` line: each is recorded in `plan.md` with a risk line in Slice 1's shape.
- [ ] Verification run, `/auto-slice` end report: every item under Deferred findings and Potholes shows the risk line recorded in `plan.md`.
- [ ] Verification run, `/auto-story` run report over two finished slices: every deferred finding and pothole from both slices shows its recorded risk line.
- [ ] Verification run: a pothole line's text is still the verifier's text copied verbatim with its priority token, and a pothole already listed is not added again.
- [ ] Every risk line in these runs names both the consequence and how likely it is.
- [ ] The edit is committed and synced via `/sync-global`.
**Files:** coding-agent/commands/auto-slice.md, coding-agent/commands/auto-story.md
**Needs Architect:** no. It reuses Slice 1's `plan.md` shape.

### Slice 6: Gap reports show their risk
**Scope:** The gap report in the global instructions gains a risk line inside its paste-ready text. The line applies to every gap report, inside `dev-toolkit` and outside it. Unchanged: when a gap report is raised, its other parts, the two choices offered outside `dev-toolkit`, and the agents' Surfacing Gaps sections.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] Verification run, workloop gap met outside `dev-toolkit`: the gap report's paste-ready block holds the file and section, the observed incident, the proposed fix, and one risk line. The two choices still follow it.
- [ ] Verification run: the risk line states what happens if the gap is left unfixed, and how likely that is.
- [ ] Verification run, gap relayed from a subagent's report: the main session's gap report carries a risk line.
- [ ] The edit is committed and synced via `/sync-global`.
**Files:** coding-agent/CLAUDE.md
**Needs Architect:** no.
**Notes:**
- `~/.claude/CLAUDE.md` is the synced copy of the file under test, so every run carries `skill-testing`'s loaded-copy lines.

### Slice 7: Skill test results show the risk of each accepted gap
**Scope:** The `skill-testing` protocol's reported result. Today the protocol names no place for a gap the test leaves unfixed. The list of edits that ship untested also gains cosmetic label edits. Unchanged: which runs count, the pass rule, the run record, and The Floor.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] An accepted gap is one that a counted run showed or flagged, in the file under test or in another file, and that the tester reports without fixing. The gap under test is never an accepted gap, since a run that still flags it has not passed. (planner's call)
- [ ] The tester who reports the result writes the risk lines, including when the tester is a coder subagent.
- [ ] Verification run, tester whose runs leave two gaps unfixed: the reported result lists both, each with a risk line naming the consequence and how likely it is.
- [ ] Verification run, tester whose runs leave no gap unfixed: the result says so in one line and shows no risk line. (planner's call)
- [ ] "Does This Edit Need a Test?" ships an edit untested when it only settles a label's letter case, punctuation, or spacing, and no step matches on that text.
- [ ] The verifier review confirms these files point to the `risk-line` skill: `code-review.md`, `planner.md`, `plan.md` (the command), `tracking/SKILL.md`, `auto-slice.md`, `auto-story.md`, `coding-agent/CLAUDE.md`, and `skill-testing/SKILL.md`. Neither they nor the repo-root `CLAUDE.md` restate its shape rules or anchors. A template slot reading `Risk: <High|Medium|Low>. <one sentence>` is allowed.
- [ ] `docs/stories/set-aside-findings-show-their-risk/` is deleted in the landing, and its entry is removed from `docs/stories/README.md`. (existing: CLAUDE.md "Working in this repo")
- [ ] The edit is committed. `.claude/` is never synced, so this slice runs no `/sync-global`. (existing: CLAUDE.md "Working in this repo")
**Files:** .claude/skills/skill-testing/SKILL.md, docs/stories/README.md, docs/stories/set-aside-findings-show-their-risk/
**Needs Architect:** no.

## Review Focus

- The commit question is buried under the deferred and skipped lists when a developer reaches the commit gate of a review with many findings: covered: Slice 1
- An already-sent pothole loses its risk line or its sent reference when a developer replans a story: covered: Slice 3
- A held finding has no risk line when a developer holds a pothole in a repo whose own entry format names no risk field: covered: Slice 4
- A held finding shows an older risk rating than the commit gate did when a developer reviews a change that altered the risk of an already-sent pothole: pothole (high) (sent: docs/held-findings.md: A held finding shows an older risk rating than the commit gate did when a developer reviews a change that altered the risk of an already-sent pothole)
  - Risk: Medium. Someone could prioritize from an outdated rating, which is unlikely because it needs a later change to alter the risk.
- A tech-debt entry shows a guessed risk line when a developer plans a story touching a file whose backlog entry says too little to judge: pothole (low) (sent: docs/held-findings.md: A tech-debt entry shows a guessed risk line when a developer plans a story touching a file whose backlog entry says too little to judge)
  - Risk: Low. A developer could weigh a guess as fact, which is unlikely because the entry's thin detail is visible beside it.

## Potholes

- The commit gate says nothing about a finding whose queued fix was abandoned when a developer leaves out a non-pothole fix during the fix loop without naming a new disposition: pothole (low) (sent: docs/held-findings.md: The commit gate says nothing about a finding whose queued fix was abandoned when a developer leaves out a non-pothole fix during the fix loop without naming a new disposition)
  - Risk: Low. An unfixed problem could be forgotten, which is unlikely because the developer just chose to leave it out.
- A plan still shows a risk line under a pothole that was fixed when a developer fixes a pothole whose `plan.md` line already had one: pothole (low) (sent: docs/held-findings.md: A plan still shows a risk line under a pothole that was fixed when a developer fixes a pothole whose `plan.md` line already had one)
  - Risk: Low. A reader could think a fixed problem is still open, which is possible but quickly cleared up by checking the code.
- The review's list of changed files leaves out new files when a developer reviews work that adds a file not yet added to git: pothole (high) (sent: docs/held-findings.md: The review's list of changed files leaves out new files when a developer reviews work that adds a file not yet added to git)
  - Risk: Medium. A new file could be committed without being walked through, which is plausible whenever a change adds one.
- A finding lands in an arbitrary group when a developer reviews a change with a finding in a file outside the diff: pothole (low) (sent: docs/held-findings.md: A finding lands in an arbitrary group when a developer reviews a change with a finding in a file outside the diff)
  - Risk: Low. The finding appears in an odd place but is still shown, so a wrong decision is highly unlikely.
- The plan gate shows an outdated risk rating on a pothole about a feature that no longer exists when a developer replans after dropping that feature from the story: pothole (high) (sent: docs/held-findings.md: The plan gate shows an outdated risk rating on a pothole about a feature that no longer exists when a developer replans after dropping that feature from the story)
  - Risk: Medium. The gate shows a wrong rating by itself and a developer could plan work for a feature that's gone, which is unlikely because it takes a replan that drops the feature.
- The Known issues question doesn't mention that an issue can be added to the plan when a developer answers the plan gate: pothole (low) (sent: docs/held-findings.md: The Known issues question doesn't mention that an issue can be added to the plan when a developer answers the plan gate)
  - Risk: Low. A developer might file an issue they'd rather fix now, which is unlikely because they can ask for it in their own words, as the test reply did.
- The plan gate doesn't say a known issue will go through a backlog check after the reply when a developer has a backlog configured: pothole (low) (sent: docs/held-findings.md: The plan gate doesn't say a known issue will go through a backlog check after the reply when a developer has a backlog configured)
  - Risk: Low. The later message could surprise the developer, which is likely the first time but harmless because they still make every pick.
- The plan gate's closing question may leave out that approving accepts the recommendations when a developer's only question is the pull-back one: pothole (low) (sent: docs/held-findings.md: The plan gate's closing question may leave out that approving accepts the recommendations when a developer's only question is the pull-back one)
  - Risk: Low. The closing wording could vary between runs, and a wrong decision is highly unlikely because the pull-back question has no recommendation to accept.
- The plan gate says potholes will be sent after approval when a developer replans a story whose potholes were all sent already: pothole (low) (dropped)
  - Risk: Low. A developer could expect a second send, which is unlikely because each line already shows where it was sent.
- A known issue loses the file location in its line when a developer moves it to `pothole` at the plan gate: pothole (low) (sent: docs/held-findings.md: A known issue loses the file location in its line when a developer moves it to `pothole` at the plan gate)
  - Risk: Low. Someone would have to find the file again, which is likely after such a move but quick because the line still describes the failure.
- The plan gate has no set confirmation when a developer moves a line to `pothole`: pothole (low) (sent: docs/held-findings.md: The plan gate has no set confirmation when a developer moves a line to `pothole`)
  - Risk: Low. The developer might not notice a newly written risk line, which is possible but visible in `plan.md`.
- The plan gate doesn't say a dropped feature's potholes are out of date when a developer replans after dropping it: pothole (low) (sent: docs/held-findings.md: The plan gate doesn't say a dropped feature's potholes are out of date when a developer replans after dropping it)
  - Risk: Medium. A developer could pull one into the plan or leave a dead entry in the held findings, which is unlikely because it takes a replan that drops a feature.
- The plan gate may or may not show the plan again when a developer approves and asks for a change in one reply: pothole (low) (sent: docs/held-findings.md: The plan gate may or may not show the plan again when a developer approves and asks for a change in one reply)
  - Risk: Low. A change could go in without a second look, which is possible but was the developer's own request.
- A slice's file list and architect flag may be out of date when a developer pulls a pothole into the plan: pothole (low) (sent: docs/held-findings.md: A slice's file list and architect flag may be out of date when a developer pulls a pothole into the plan)
  - Risk: Low. The coder would start from an incomplete file list, which is unlikely to matter because the list is approximate by design.
- Calls marked as the planner's may look different from plan to plan when a developer reads one: pothole (low) (sent: docs/held-findings.md: Calls marked as the planner's may look different from plan to plan when a developer reads one)
  - Risk: Low. The marking could be inconsistent, and a wrong decision is highly unlikely because the words still say whose call it was.
- A pothole's entry lands under the Known issues heading when a developer pulls a pothole back to a backlog that ends with a Known issues section and has no Potholes section: pothole (high) (sent: docs/held-findings.md: A pothole's entry lands under the Known issues heading when a developer pulls a pothole back to a backlog that ends with a Known issues section and has no Potholes section)
  - Risk: Medium. The entry is filed under the wrong heading and has to be moved, which is certain for a backlog laid out that way, though how common that layout is is unknown.
- A sent pothole's entry shows no priority when a developer sends potholes in a repo whose entry format has no priority field: pothole (low) (sent: docs/held-findings.md: A sent pothole's entry shows no priority when a developer sends potholes in a repo whose entry format has no priority field)
  - Risk: Low. Someone could rank the entry without its priority, which is unlikely to mislead because the risk line is there and `plan.md` still has the priority.
- A held finding's failure description is worked out at send time when a developer sends potholes, because `plan.md` keeps only the one-line pothole: pothole (low) (sent: docs/held-findings.md: A held finding's failure description is worked out at send time when a developer sends potholes, because `plan.md` keeps only the one-line pothole)
  - Risk: Low. The description could miss a detail from the original sweep, which is possible on any send but unlikely to mislead because the title is copied verbatim.
- A ticket's risk line may be missing or in an arbitrary place when a developer sends potholes to a board with no risk field: pothole (low) (sent: docs/held-findings.md: A ticket's risk line may be missing or in an arbitrary place when a developer sends potholes to a board with no risk field)
  - Risk: Low. The agent would have to improvise the placement, and how likely it is to leave the line out is unknown because no run covers a board.

## Walkthrough Checklist

### Confirmed by test runs

- A code review shows a risk line on every deferred, skipped, held, and dropped finding at consolidation and at the commit gate (Slice 1: verification run, consolidation and commit gate)
- The commit gate still ends with "Approve to commit?" (Slice 1: verification run, commit gate)
- A finding the developer moves out of the fix queue gains a risk line (Slice 1: verification run, override)
- A set-aside finding with no incident and a Low risk is recommended for skipping, holding, or dropping, with a reason naming both (Slice 2: verification run)
- A rare pothole with a High risk is held and no longer dropped (Slice 2: verification run)
- A small pothole this change caused is still recommended for fixing when its risk is Low (Slice 2: verification run, `Everything else: in` fixture)
- A plan's approval message shows a risk line and a priority on each pothole (Slice 3: verification run, plan gate)
- Each known issue and each tech-debt entry offered for folding in shows a risk line (Slice 3: verification run, plan gate with no configured backlog; Slice 3: verification run, plan gate with a configured backlog)
- A replan keeps each sent pothole's reference and one risk line (Slice 3: verification run, replan)
- Each new held finding carries its pothole's risk line, from a plan or a review (Slice 4: verification run, `/plan` send; Slice 4: verification run, `/code-review` send)
- A held finding carries a risk line in a repo whose format names no risk field (Slice 4: verification run, repo whose stated entry format names no risk field)
- Existing held findings are untouched by a send (Slice 4: verification runs)
- An auto-slice end report and an auto-story run report show the recorded risk line on each finding they set aside (Slice 5: verification run, `/auto-slice` end report; Slice 5: verification run, `/auto-story` run report)
- A gap report carries one risk line in its paste-ready text (Slice 6: verification run, workloop gap met outside `dev-toolkit`)
- A skill test's result shows a risk line on each gap it accepted without fixing (Slice 7: verification run, tester whose runs leave two gaps unfixed)
- Every edited file uses the one shared risk-line definition (Slice 7: verifier review)

### Worth watching in next real use

- The risk line changes a real triage decision at a commit gate or plan gate
- Risk ratings on real findings spread across High, Medium, and Low
- A real review skips a Low-risk finding with no incident, and the developer agrees with the skip

## Deferred findings

- `.claude/skills/skill-testing/SKILL.md:31`: "Which runs count" doesn't say whether a run counts when the file under test itself invokes the skill that decided a graded choice. Deferred: the file is outside Slice 1's diff, and Slice 7 edits it. (code review, Slice 1)
- `.claude/skills/skill-testing/SKILL.md:12-14`: cosmetic label edits need a test run, since the list of edits that ship untested doesn't name them. Deferred: the file is outside Slice 4's diff, and Slice 7 edits it. (code review, Slice 4)
  - Risk: Low. Cosmetic edits would keep costing a needless re-run, which is likely each time one comes up but wouldn't lead to a wrong decision.
