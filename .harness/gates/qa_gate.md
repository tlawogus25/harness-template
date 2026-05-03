# qa_gate.md

## Purpose

This gate prevents agents from claiming real-device QA was performed.

## Real-Device QA Boundary

Agents do not perform real-device QA.

Agents may:

- Generate QA checklist.
- Summarize user-provided QA results.
- Create hotfix plan from reported failures.

Agents must not:

- Claim to have installed the app on a real device.
- Claim to have tested recording on a real device.
- Mark QA accepted without user result.
- Treat deployment success as QA success.

## User QA Result

QA acceptance requires a user message with:

`[REAL_DEVICE_QA_RESULT]`

## Status

If user reports `Result: PASS`, report:

`[QA_ACCEPTED]`

If user reports `Result: FAIL`, report:

`[QA_NEEDS_HOTFIX]`
