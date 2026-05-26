---
name: implement-safe-change
description: Deliver small, reliable code changes with clear verification. Use when implementing features, bug fixes, or refactors.
disable-model-invocation: true
---

# Implement Safe Change

## Goal
Ship changes that are correct, readable, and easy to verify.

## Workflow
1. Define scope in one sentence: what changes and what must not change.
2. Identify affected files and interfaces.
3. Implement the smallest complete solution first.
4. Add or update tests for changed behavior.
5. Run targeted verification and report results.
6. Summarize what changed, why, and remaining risks.

## Principles
- `SOLID`: clear responsibilities and boundaries.
- `DRY`: remove repeated logic when duplication is real.
- `KISS`: prefer straightforward solutions.
- `YAGNI`: avoid speculative abstractions.

## Rules
- Preserve behavior outside task scope.
- Keep naming explicit; avoid clever shortcuts.
- If requirements are ambiguous, ask before implementing major assumptions.

## Output Template
```markdown
Scope: <task boundary>
Changes: <files and behavior updated>
Tests: <added/updated + results>
Risk: <low/medium/high and why>
```
