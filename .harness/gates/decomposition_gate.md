# decomposition_gate.md

## Purpose

This gate controls whether development may start after SSOT decomposition.

## Required Inputs

- `.harness/intake/SSOT.md`
- `.harness/intake/requirements.lock.md`
- `.harness/intake/coverage_matrix.md`
- `.harness/intake/risk_register.md`
- `.harness/workplan_queue.md`

## Required Conditions

Development may start only if all conditions are true:

1. SSOT is preserved in `.harness/intake/SSOT.md`.
2. Requirements are extracted into `.harness/intake/requirements.lock.md`.
3. Coverage Matrix is created as LLM judgment based traceability artifact.
4. Risk register is created.
5. Workplan queue is created.
6. P0 requirements are mapped to early steps.
7. SEC requirements are mapped to `security_gate`.
8. TEST requirements are mapped to step validation or final validation.
9. NOGO requirements are mapped to global or step gates.
10. Ambiguities are explicitly listed.
11. Development has not started.
12. User has not yet approved unless `APPROVE_DECOMPOSITION` is present.

## Coverage Matrix Rule

The Coverage Matrix must not be a rule-based keyword classifier.

It must include:

- Requirement ID.
- Source summary.
- LLM interpretation.
- Priority reasoning.
- Mapped step.
- Mapped validation.
- Mapped gate.
- Ambiguity or risk.

## Failure Conditions

Return `[HOLD]` if any required condition is false.

## Slack Report

When ready, report:

`[DECOMPOSITION_READY]`
