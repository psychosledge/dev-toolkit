# Blind drafts stay blind
Tier: core

## Summary

When this story is done, a developer revisiting a decision gets a first design written from the current code alone, before the architect has read the earlier decision.

## Background

When a prior decision touches the same area, the architect drafts twice: once from a fresh read of the code, then again with the old decision in view. A gap between the two drafts shows an old premise has gone stale. Today the architect reads the whole story folder to learn the slice, and the earlier decision is in that folder. By the time it reads the code it has already seen the old answer, so the first draft isn't independent and the stale-premise check stops working. The architect discloses it and files a gap report every time.

## What needs to happen

- The architect learns that an earlier decision exists without reading its content.
- The architect reads the story and the slice in full, writes the first draft from the code, and only then reads the earlier decision.

## Notes

- Incident: brainstorm-designs-persist-to-story verification run F on 2026-12-03, baseline and verification alike. An architect invoked by /slice for Slice 1 read every file in the story directory first, including `design.md`, and both runs disclosed the compromised blind draft at the gate and raised a gap report.
- File: `coding-agent/agents/architect.md`, Independent Design Principle, "Two-pass check when a prior ADR touches the same area".
- Proposed fix from the runs: check for prior ADRs by listing `## ADR:` headings in `plan.md` and `design.md`, read `story.md` and the slice entry in full, and read ADR bodies only after the blind draft is written.
- Prior ADRs in `plan.md` expose the same way. A durable ADR location is read by file name, so it may already avoid this.

## Acceptance criteria

- A developer revisiting a decision recorded in the story's folder sees a first draft the architect wrote before reading that decision.
- The architect still finds every earlier decision that touches the same area.
- The architect no longer reports that its first draft was compromised.
- When the two drafts disagree, the developer sees both and which premise looks stale, as today.
