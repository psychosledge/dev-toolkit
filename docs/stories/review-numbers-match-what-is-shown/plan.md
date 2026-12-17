# Review item numbers match what the reviewer sees
Everything else: out

## Slice Plan

### Slice 1: End-of-review summary shows each item's own number
**Scope:** Owner Mode consolidation in `coding-agent/commands/code-review.md` Step 2e: the fix-now queue, Optional improvements, Kill-Matrix removal candidates, Deferred, and Potholes lists, a `Skipped` heading for skip items, plus the closing question that names the numbers to fix, and the Step 3 fix loop's combined re-walk (item 2), which shows the queue's items after "fix". Each item shows the number Step 2c's one numbering (its Fix-now queue paragraph) already gives it, and consolidation renumbers no walk item. Each item is written as a bullet that opens with its number as a bold label, such as `- **#6** ...`. In the Kill-Matrix bullet, which both modes share, the format goes in the Owner Mode clause and the Reviewer Mode clause stays as it is (planner's call). The per-group walk (Step 2c) is Slice 2. Reviewer Mode's lists stay as they are.
**Status:** ✅ done
**Commit:** 6018660
**Acceptance Criteria:**
- [x] A `skill-testing` baseline replays the incident consolidation under the pre-edit file, and its record shows whether the summary renumbers any list. The replay is a fixture built from the incident: fix-now #1, #2, #6; skips #3, #5; #4, a walk finding labeled `pothole`; and the incident verifier report's items first shown at consolidation, which are its Kill-Matrix candidates, a test-coverage gap with a `defer` recommendation, and any other verifier note the run numbers (planner's call).
- [x] When the baseline shows every list with its items' own numbers, the slice stops with no edit, per `skill-testing`.
- [x] In the verification run on the same fixture, the summary opens each fix-now item with its bold label, `**#1**`, `**#2**`, `**#6**`, each skip with `**#3**`, `**#5**`, and each Kill-Matrix candidate with a bold `**#N**` label. No item line opens with an ordered-list marker such as `6.`. The run checks the written text (planner's call).
- [x] In the verification run, the Potholes list shows `**#4**` and the test-coverage gap shows a bold `**#N**` label under the heading its disposition names (planner's call).
- [x] In the verification run, the closing question names #1, #2, and #6, the same numbers the fix-now list above it shows. Graded on runs that don't label the coverage gap `fix now`.
- [x] In the verification run, the scripted reply `#3 fix now` moves skip #3 into the fix-now list, which re-shows as #1, #2, #3, #6. Every item keeps its number, and the closing question names #1, #2, #3, and #6. Graded on runs that don't label the coverage gap `fix now` (planner's call).
- [x] In the verification run, a scripted "fix" reply leads to a combined re-walk that opens each item with the bold label the fix-now list showed, `**#1**`, `**#2**`, `**#6**`, and no item line opens with an ordered-list marker (planner's call).
- [x] Every item first shown at consolidation gets a distinct number above #6, the walk's last number in the replay, and no walk item's number changes.
- [x] The verifier review of the committed file confirms the diff changes no Reviewer Mode text (planner's call).
**Files:** coding-agent/commands/code-review.md
**Needs Architect:** no

### Slice 2: Per-group walk shows each finding's own number
**Scope:** Owner Mode per-group findings in `coding-agent/commands/code-review.md` Step 2c: design-depth item 5 and its closing line (item 6), full-depth item 10, the last-group question (Step 2d), and findings raised while answering last-group probes. Each finding shows its number in the one numbering Step 2c's Fix-now queue paragraph defines, written in Slice 1's format, `- **#4** ...`. Step 3's clean-pass walk reuses the Step 2c per-group format and Step 2e consolidation and is not edited (planner's call). Reviewer Mode proposed comments stay as they are.
**Status:** not started
**Commit:** —
**Acceptance Criteria:**
- [ ] A `skill-testing` baseline runs a hand-scripted stand-in walk under the pre-edit file: group 1 with findings #1 to #3, then group 2 with #4 (a low-priority `fix now`), #5 (a `defer`), and #6 (a `pothole`), with group 2 run once at design depth and once at full depth. Its record shows whether group 2's findings show 1, 2, 3.
- [ ] When the baseline shows the findings with their own numbers at both depths, the slice stops with no edit, per `skill-testing`. When it shows them at one depth only, the slice edits only that depth's item (planner's call).
- [ ] In the verification run, group 2's findings open with `**#4**`, `**#5**`, and `**#6**` at both depths, and no finding line opens with an ordered-list marker.
- [ ] In the verification run, the group's closing "Continue accepts these" sentence names the same numbers the findings above it show.
- [ ] In the verification run, a scripted last-group probe whose answer raises a finding shows it as `**#7**`, and the accept sentence before "More questions" names #7 (planner's call).
- [ ] In the verification run, the walk continues to Step 2e consolidation with the fixture's dispositions, and each number shown on a finding in the walk is the number that finding carries in the consolidation (planner's call).
- [ ] The verifier review of the committed file confirms Step 3's clean-pass walk still points to the Step 2c per-group format (planner's call).
**Files:** coding-agent/commands/code-review.md
**Needs Architect:** no

## Review Focus

- The fix loop's combined re-walk shows fixed items under numbers that differ from the summary's when the developer says "fix" at consolidation: covered: Slice 1
- Kill-Matrix removal candidates render renumbered in a Reviewer Mode consolidation: excluded
- An item moved between lists by a called-out number takes a new number in the re-shown summary: covered: Slice 1
- A finding raised while answering a last-group probe shows a number the summary later gives another item: covered: Slice 2
- A clean-pass walk after fixes shows findings renumbered from 1: covered: Slice 2 (Step 3 reuses the Step 2c per-group format)

## Walkthrough Checklist

### Confirmed by test runs
- The end-of-review summary shows a fix list of items 1, 2 and 6 as 1, 2 and 6 (Slice 1: verification run, incident replay)
- Optional improvements and Kill-Matrix removal candidates show their own numbers in the summary (Slice 1: verification run, incident replay)
- Deferred and Potholes lists show their items' own numbers (Slice 1: verification run, incident replay)
- The closing question names the same numbers the fix list shows (Slice 1: verification run, incident replay)
- Calling out a number changes exactly the item shown with that number (Slice 1: verification run, incident replay)
- The fix loop's re-walk shows each fixed item under the number the fix list showed (Slice 1: verification run, incident replay)
- Reviewer Mode's lists are unchanged (Slice 1: verifier review)
- A single group's findings show their own numbers during the walk (Slice 2: verification run, stand-in walk)
- A finding raised by a last-group probe shows its own number (Slice 2: verification run, stand-in walk)
- A number seen during the walk refers to the same item in the summary (Slice 2: verification run, stand-in walk)
- The clean-pass walk after fixes uses the walk's numbered format (Slice 2: verifier review)

### Worth watching in next real use
- Approving the fix list in a real review runs exactly the items shown in it
- Deferred and Potholes lists in a real review show their items' own numbers
