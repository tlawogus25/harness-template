# step_gate.md

## Purpose

This gate controls whether a development step is complete.

## Required Conditions

A step is complete only if all conditions are true:

1. The current step scope was respected.
2. No future step was implemented early.
3. Changed files are listed.
4. Requirement IDs are mapped to changes.
5. Required validation commands were run or explicitly marked unavailable with reason.
6. Security impact was assessed.
7. NOGO violations were checked.
8. Review requirement was evaluated.
9. Exchange files were cleaned if consumed.
10. Remaining risks are listed.

## Auto Continue Rule

The lead may continue automatically only if:

- Required validation passed.
- No security hold exists.
- No reviewer hold exists.
- No P0 ambiguity exists.
- No deployment or infrastructure change exists.
- No user decision is required.

## Hold Conditions

Return `[HOLD]` if any condition prevents safe continuation.

## Step Complete Report

Use `.harness/templates/step_complete.md`.

Status tag:

`[STEP_COMPLETE] STEP-XX`
