# exchange_cleanup_gate.md

## Purpose

This gate prevents temporary handoff documents from accumulating.

## Temporary Files

Files under `.harness/exchange/` are temporary.

## Cleanup Rule

After a review request is consumed:

1. Summarize the decision in `.harness/archive/STEP-XX-decision-summary.md`.
2. Delete consumed exchange files.
3. Do not keep full reviewer prompts unless explicitly required.
4. Do not archive sensitive data.

## Failure Conditions

Return `[HOLD]` if:

- Consumed exchange files remain.
- Sensitive data is copied into archive.
- Archive summary is missing.
- The step is marked complete while exchange files are still active.
