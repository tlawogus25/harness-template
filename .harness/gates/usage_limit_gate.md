# usage_limit_gate.md

## Purpose

This gate defines behavior when Claude or Codex usage limits are reached.

## Slack-Only Constraint

In Slack-only operation, automatic sleep-and-resume is not guaranteed.

If usage limit is reached, report `[WAIT_LIMIT]`.

## Required WAIT_LIMIT Report

Include:

- Affected agent.
- Current step.
- Last completed step.
- Expected resume time, if known.
- Fallback resume time, if unknown.
- Exact user command to resume.

## Default Fallback

If reset time is unknown, use:

`5 hours 10 minutes later`

## Resume Command

Use:

`RESUME_STEP-XX`

## Weekly or Billing Holds

If the issue appears to be weekly limit, billing prompt, missing plan, authentication problem, or environment problem, return `[HOLD]` instead of `[WAIT_LIMIT]`.
