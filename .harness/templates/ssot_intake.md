# SSOT Intake Template

## Status

`[DECOMPOSITION_RUNNING]`

## Input

Source SSOT:

`.harness/intake/SSOT.md`

## Rules

- Preserve the SSOT.
- Do not modify code.
- Do not start implementation.
- Extract requirements first.
- Create Coverage Matrix as LLM judgment based traceability artifact.
- Create workplan queue.
- Report `[DECOMPOSITION_READY]`.
- Wait for `APPROVE_DECOMPOSITION`.

## Required Outputs

- `.harness/intake/requirements.lock.md`
- `.harness/intake/coverage_matrix.md`
- `.harness/intake/risk_register.md`
- `.harness/workplan_queue.md`
