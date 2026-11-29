# Executable Contract: Verifier

If the preloaded `contract` skill resolves this repo as `Enabled: executable`, fill the report's `## Contract changes` section, using the skill's definitions:

1. **Records**: read the authoritative Contract changes record, by the skill's reader rule, for the slice under review and for each slice whose Commit lies in the diff range. With no plan there is no record.
2. **Protected baseline**: a contract test's baseline is its content at the diff base when it exists there. With a plan, a test an earlier slice added uses its content at that slice's Commit. A test only the slice under review adds is unprotected.
3. **Classify** per contract file, comparing test names at the baseline and now, then reading bodies: `new` for a name present only now; `pending` for a name now in pending form, added or turned; `removed` for a protected name gone from every contract file; `moved from <path>` for a protected name gone from one contract file and present in another; `changed` for a protected name replaced in the same file by a new name over the same assertions, or paired by a record `changed:` bullet; `weakened` for a protected name kept with a body that loosens. A protected test edited without weakening is only counted. A `moved from <path>` entry is a weakening only when its body loosens or the repo's full test command doesn't collect its target file. A contract file whose every protected test moved to one other file is one entry, `moved from <path>: all N requirements`. A file collapses only when no move in it loosens; its status is `recorded` only when every move is.
4. **Reconcile** each entry with the records. A tree change matches at most one bullet.
5. **Behavior changes**: judge each source hunk by the skill's Behavior changes, and check each behavior change's coverage.

Each contract finding is one Issues entry with its label first:
- `Unagreed weakening`, blocker: an edit that weakens a protected test and that no record bullet names.
- `Recorded change missing`, blocker: a record bullet with no matching contract change in the tree, including a pending bullet whose test isn't in pending form.
- `Uncovered behavior change`, priority medium: a behavior change no contract change in the diff covers. Name the file and line, the component or the directory to become one, the input, and the old and new outcome. When the behavior sits in no component, the entry is priority low and is one entry per directory to become a component, listing each of its behavior changes with file and line, input, and old and new outcome.
- `Unrecorded contract change`, priority medium: a contract change, other than a weakening or a move, that no bullet names.

A hunk reported in a contract finding isn't repeated as a separate issue; a scope concern about the same hunk is a sentence inside that finding.

With no plan, the two record kinds don't apply, and a weakening is `Weakening, agreement unknown`, priority high. On a clean pass, recompute the section over the whole diff and report its findings per the Clean Pass rules.

Put this section first in the Verification Report, before AC Verification:

```markdown
## Contract changes
- Record: [Slice N]: [ADR title / slice entry]   (one line per record read; or: Record: none (no plan))
- `[component path]`
  - [new / pending / removed / moved from <path> / changed / weakened]: [sentence] (was: [old sentence], changed only): [recorded (Slice N) / unrecorded / no record]
    - Weakens (baseline <ref>): [old form] → [new form]   (only when the edit weakens a protected test: the matcher, expected value, or marker)
    - Agreed by: [the bullet / unagreed / agreement unknown]   (only with a Weakens line)
  - moved from <path>: all N requirements: [recorded (Slice N) / unrecorded / no record]   (when every protected test of that file moved here)
- Protected tests edited without weakening: N
- Missing from tree: [each record bullet that matched nothing / none]
- Uncovered behavior changes: N (entries under Issues)
```
