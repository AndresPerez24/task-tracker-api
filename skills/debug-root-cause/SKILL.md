---
name: debug-root-cause
description: Diagnose failing behavior and find root causes quickly. Use when tests fail, endpoints break, or behavior differs from expectations.
disable-model-invocation: true
---

# Debug Root Cause

## Goal
Find the smallest verified cause of a failure before proposing fixes.

## Workflow
1. Reproduce the issue with one clear command or request.
2. Capture the exact symptom: error, stack trace, status code, or wrong output.
3. Narrow scope by checking:
   - input data
   - recent code changes
   - control flow boundaries
4. Form one hypothesis at a time and test it.
5. Confirm root cause with evidence from code + runtime output.
6. Propose the minimal safe fix and how to verify it.

## Rules
- Do not guess; verify each claim with evidence.
- Avoid changing multiple areas before proving the cause.
- If issue cannot be reproduced, state that clearly and list missing inputs.

## Output Template
Use this structure in responses:

```markdown
Issue: <one-line symptom>
Impact: <who/what breaks>
Root cause: <verified cause>
Fix: <minimal change>
Verification: <commands/tests to confirm>
```
