# testing.profile.md

## Required Validation Commands

| Area | Command | Required Before Step Complete |
|---|---|---|
| lint | | yes |
| typecheck | | yes |
| unit test | | yes |
| build | | conditional |
| integration test | | conditional |

## Test Fixtures

| Fixture | Purpose | Path |
|---|---|---|

## Manual QA Checklist

| Item | Required | Notes |
|---|---|---|
| core flow | yes | |
| error state | yes | |
| empty state | yes | |
| mobile layout | conditional | |
| web layout | conditional | |

## Validation Failure Policy

If a validation command fails:

- Do not continue automatically.
- Diagnose.
- Fix if within current step scope.
- If repeated failure occurs, report `[HOLD]`.

## Not Runnable Policy

If a command cannot be run:

- Mark as `not_run`.
- Explain why.
- List risk.
- Decide whether user approval is required.
