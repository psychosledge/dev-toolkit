# Contracts for Java, Go, and Rust components
Tier: core

## Summary

When this story is done, a team on the executable Contract can keep component contracts in Java, Go, and Rust projects, not only JavaScript and Python ones.

## Background

The executable Contract names where a component's contract tests live and how they are named for Jest, Vitest, and pytest. Java, Go, and Rust have pending forms but no naming or location rule, and Java and Rust test runners don't find tests in a component's own folder by default.

## What needs to happen

- State where a component's contract tests live and how they are named for JUnit, Go, and Rust projects.
- Make sure each project's normal test command runs them.

## Notes

- File: coding-agent/skills/contract/SKILL.md (Contract tests).
- Pending forms already landed in executable-contract-per-component Slice 5.
- Depends on Executable Contract per component.

## Acceptance criteria

- A team on a Java, Go, or Rust project can add a requirement to a component's contract, and the project's normal test command runs it.
- Review recognizes those tests as contract tests the same way it does for JavaScript and Python.
