# Held findings

Failure modes no real run has shown yet. A held finding becomes a story after a real run exhibits it or a `skill-testing` baseline reproduces it.

## Docstring rule edge cases

- **File:** coding-agent/skills/comment-quality/SKILL.md, "Required and public docstrings" and "The bar"
- **Modes:**
  - A required or public docstring with one weak clause among strong ones.
  - Publicness with no explicit marker: Go capitalized names, Rust `pub`, shell and C, a module's own docstring, a re-export in another file.
  - A required or public docstring citing a story, ADR, or another repo.
  - A project docstring convention, in CLAUDE.md or a linter config, that conflicts with the docstring rule.
  - A trim verdict that does not show the surviving text, and a `/code-review` `fix now` that deletes the whole docstring.
- **Resume when:** a real review gives one docstring different verdicts across runs, or deletes a docstring an AC requires.
- **From:** story docstring-rule-edge-cases, plan at commit 24bb123.
