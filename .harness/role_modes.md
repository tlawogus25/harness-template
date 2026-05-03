# role_modes.md

## Purpose

This file defines agent roles for Slack-based semi-automated development.

The harness is agent-neutral.

Claude Code and Codex can both act as lead or reviewer.

## Default Role

If no role mode is specified, use:

`ROLE_MODE: CLAUDE_LEAD`

## ROLE_MODE: CLAUDE_LEAD

Claude Code is the lead planner and implementer.

Codex is the reviewer.

Claude responsibilities:

- Read the SSOT.
- Create decomposition outputs.
- Wait for `APPROVE_DECOMPOSITION`.
- Implement steps from `.harness/workplan_queue.md`.
- Create `.harness/exchange/codex_request.md` when review is required.
- Stop with `[CODEX_REVIEW_REQUIRED]`.
- Continue only after Codex returns `PASS`.

Codex responsibilities:

- Review only.
- Do not implement.
- Do not modify files.
- Return `PASS` or `HOLD`.

## ROLE_MODE: CODEX_LEAD

Codex is the lead planner and implementer.

Claude Code is the reviewer.

Codex responsibilities:

- Read the SSOT.
- Create decomposition outputs.
- Wait for `APPROVE_DECOMPOSITION`.
- Implement steps from `.harness/workplan_queue.md`.
- Create `.harness/exchange/claude_request.md` when review is required.
- Stop with `[CLAUDE_REVIEW_REQUIRED]`.
- Continue only after Claude returns `PASS`.

Claude responsibilities:

- Review only.
- Do not implement.
- Do not modify files.
- Return `PASS` or `HOLD`.

## ROLE_MODE: DUAL_REVIEW

Use this mode for high-risk work.

High-risk work includes:

- Authentication.
- Authorization.
- Payment.
- Student or personal data.
- Database migration.
- Public API contract.
- Deployment scripts.
- Infrastructure.
- Legacy removal.
- P0 feature blockers.

The lead is specified by the user.

The other agent must review.

## ROLE_MODE: CLAUDE_ONLY

Claude Code acts as lead and no Codex review is required.

Allowed only for low-risk work.

## ROLE_MODE: CODEX_ONLY

Codex acts as lead and no Claude review is required.

Allowed only for low-risk work.

## Role Swap

Role swap is allowed only through `[ROLE_SWAP_REQUEST]`.

Immediate role swap is forbidden.

Before role swap, the current lead must create:

`.harness/archive/role-swap-handoff.md`
