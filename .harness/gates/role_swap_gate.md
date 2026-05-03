# role_swap_gate.md

## Purpose

This gate controls role swaps between Claude lead and Codex lead.

## Immediate Swap Forbidden

Do not switch lead agents in the middle of a step without a handoff.

## Required Handoff

Before a role swap, create:

`.harness/archive/role-swap-handoff.md`

The handoff must include:

- Previous role mode.
- New role mode.
- Current step.
- Completed steps.
- Pending steps.
- Requirements status.
- Files changed.
- Validation results.
- Reviewer results.
- Open risks.
- Next recommended action.

## Status

When a role swap is requested, report:

`[ROLE_SWAP_HOLD]`
