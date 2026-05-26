---
name: review-code-quality
description: Review code changes for correctness, maintainability, and risk. Use when asked for code review, pre-merge checks, or quality audits.
disable-model-invocation: true
---

# Review Code Quality

## Goal
Find high-impact issues early and provide actionable feedback.

## Review Order
1. Correctness and regressions
2. Security and data safety
3. API/contract compatibility
4. Performance risks
5. Maintainability and clarity
6. Test coverage gaps

## Severity Levels
- Critical: likely bug, security issue, or breaking behavior.
- Major: significant maintainability or reliability risk.
- Minor: improvement suggestion with low immediate risk.

## Rules
- Ground findings in concrete evidence.
- Prefer behavior-focused comments over style-only remarks.
- If no issues found, explicitly state that and mention residual risk/test gaps.

## Output Template
```markdown
Findings:
- [Critical|Major|Minor] <issue>

Open questions:
- <any assumptions or unknowns>

Summary:
<short overall assessment>
```
