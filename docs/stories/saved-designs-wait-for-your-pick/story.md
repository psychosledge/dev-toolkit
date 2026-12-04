# Saved designs wait for your pick
Tier: core

## Summary

When this story is done, a developer choosing between two diverging architect drafts gets the choice without a gap report about how the undecided design is saved.

## Background

When the architect's blind and informed drafts disagree, it saves the design before asking the developer to pick. Its instructions say to save before presenting and to let the developer pick, but not what the saved decision holds while the pick is open. Architects handle it sensibly: they save the draft they recommend and keep the other as an option. They still file a gap report every time, which adds noise at the design gate.

## What needs to happen

- The architect's instructions say what the saved decision holds while the developer's pick is open.
- The saved decision matches the developer's pick before implementation starts.

## Notes

- Incident: blind-drafts-stay-blind baselines 1 to 3, 2026-12-03. Three fresh architect runs on a fixture where the drafts diverged over a stale "no cache" premise. All three saved their recommended draft with the recorded decision kept as an option, asked the human to pick, and filed a gap report on this point.
- File: `coding-agent/agents/architect.md`, Independent Design Principle, the prior-ADR check's compare paragraph, read with Persisting ADRs ("Before presenting to the human, persist every ADR") and "One decision, one record".
- Proposed fix from the runs: "When the drafts diverge, rewrite the existing record in place with the draft you recommend, keep the other draft as an option in its table, and ask the human which to proceed with. Revise the record to the human's pick before the coder starts."
- Baseline fixture: a small Flask repo whose `monthly_rollup` sits behind a TTL cache keyed on month alone, and a story whose brainstorm `design.md` ADR reuses `monthly_rollup` because it is uncached. The architect is invoked by `/slice` for the story's CSV export slice.

## Acceptance criteria

- A developer whose architect's two drafts disagree sees both drafts and is asked to pick, as today.
- The architect files no gap report about how the undecided design is saved.
- Until the developer picks, the saved decision shows the recommended draft with the other kept as an option.
- When the developer picks the other draft, the saved decision shows that draft before implementation starts.
