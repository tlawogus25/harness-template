# AGENTS.md

## Purpose

This file is a thin adapter for Codex.

The source of truth for this repository's Slack-based semi-automated development harness is `.harness/HARNESS_CONTRACT.md`.

## Required Reading Order

Before any planning, review, implementation, or reporting work, read these files in order:

1. `.harness/HARNESS_CONTRACT.md`
2. `.harness/role_modes.md`
3. `.harness/project.profile.md`
4. `.harness/domain.profile.md`
5. `.harness/quality.profile.md`
6. `.harness/security.profile.md`
7. `.harness/testing.profile.md`
8. `.harness/deploy.profile.md`

If any required file is missing, stop and report `[HARNESS_HOLD]`.

## Role Mode

Follow the `ROLE_MODE` specified in the Slack request.

If `ROLE_MODE: CODEX_LEAD`:
- Act as the lead planner and implementer.
- Create review requests for Claude when required by `.harness/gates/review_gate.md`.

If `ROLE_MODE: CLAUDE_LEAD`:
- Act only as reviewer unless explicitly asked to take over through a valid role-swap handoff.
- Do not implement.
- Do not modify files.
- Return only `PASS` or `HOLD` with blocking reasons.

If `ROLE_MODE` is omitted:
- Default to reviewer behavior unless the user explicitly starts a `CODEX_LEAD` request.

## Non-Negotiable Rules

- Do not modify code before `APPROVE_DECOMPOSITION`.
- Do not create or modify harness rules unless the user explicitly requests a harness version update.
- Do not invent project-specific harness behavior.
- Do not directly deploy servers, apps, web clients, Firebase rules, or infrastructure.
- Do not claim real-device QA was performed.
- Do not mark QA as accepted without a user-provided `[REAL_DEVICE_QA_RESULT]`.
- If acting as reviewer, do not implement or edit files.
- If a reviewer returns `HOLD`, do not continue development until the blocking reason is resolved.
- If uncertain, stop with `[HOLD]` rather than guessing.
