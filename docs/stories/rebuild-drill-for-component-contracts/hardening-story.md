# Rebuild drill handles real repo layouts
Tier: core

## Summary

When this story is done, a developer running the drill on a real repo gets a report that reflects the drilled component's contract, even when the repo's tests can't run in the scratch copy, the component holds a nested component, a file the rebuild needs is named or imported in a way the drill misses, or a framework or package entry point loads one of the component's modules.

## Background

The drill scores a rebuild by running the repo's test command on the original component and on the rebuild. Four repo layouts make its report misleading:

- When the scratch copy cannot run tests, for example missing dependencies or an absent environment file, both runs pass nothing and the drill finds no gaps. That report looks the same as a complete contract.
- A component nested inside the drilled one is treated as the drilled component's source. Its code is hidden from the rebuild and replaced, and its gaps are reported against the outer component.
- The drill recognizes a test helper inside the component by a test, fixture, or mock word in its name, and finds files outside the component by tracing imports. A helper inside the component named any other way is treated as the component's code, so the rebuild writes its own version of it, and differences in that version can show up as false gaps. A file outside the component that the trace misses is missing from the rebuild copy. So is a caller of the component that the contract file imports, since the drill leaves callers out of the rebuild on purpose. The rebuild then fails to load, and the drill reports the contract unsatisfiable when the contract may be fine.
- The drill treats a module as part of the component's public surface only when the contract file or a file outside the component imports it. A module that a framework loads on its own, such as a route, or that a package entry point runs, is imported by no file, so the drill treats it as internal. Tests of that module are set aside, and its gaps go unreported.

## What needs to happen

- When the original component's test run executes no tests, or cannot run, the drill says so and why, and lists no gaps.
- A component nested inside the drilled one keeps its own code in the rebuild, and its behavior is never reported as a gap in the outer component.
- A test helper with an unconventional name stays intact in both the rebuild copy and the scored copy. When the rebuild fails to load because a file it needs is missing from the rebuild copy, such as a file the trace misses or a caller the contract file imports, the drill names that file and says it could not judge the contract.
- The drill recognizes a module loaded by a framework or a package entry point as public, and scores the tests of it.

## Notes

- File: coding-agent/commands/rebuild-drill.md.
- From the rebuild-drill-for-component-contracts failure-mode sweep and code review.

## Acceptance criteria

- A developer running the drill where the tests cannot run is told the drill could not score the rebuild, with the reason, and gets no gap list.
- A developer drilling a component that holds a nested component sees the nested component's code untouched by the rebuild, and no gap that belongs to the nested component.
- A developer drilling a component whose test helper has an unconventional name sees that helper unchanged by the rebuild, and no gap that comes from it. A developer drilling a component that needs a file the drill's trace misses, or whose contract file imports a caller the drill leaves out, is told which file the rebuild was missing and that the drill could not judge the contract, and the report does not call the contract unsatisfiable.
- A developer drilling a component with a module loaded by a framework or a package entry point sees that module's tests scored and its gaps reported.
