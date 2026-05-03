# development_complete_gate.md

## Purpose

This gate controls when development can be marked complete.

## Development Complete Means

`DEVELOPMENT_COMPLETE` means:

- Code development is complete.
- Planned steps are complete.
- Required validation results are reported.
- Required reviewer holds are resolved.
- Security holds are resolved.
- Exchange cleanup is complete.
- Final development report exists.

It does not mean:

- Deployed.
- Real-device QA passed.
- Production accepted.

## Required Conditions

All conditions must be true:

1. All workplan steps are complete.
2. No P0 blocker remains.
3. No reviewer `HOLD` remains.
4. No `SECURITY_HOLD` remains.
5. Required validation is complete.
6. `.harness/archive/final_development_report.md` exists.
7. `.harness/exchange/` contains no consumed temporary files.
8. Deployment has not been performed by the lead AI.

## Status

When complete, report:

`[DEVELOPMENT_COMPLETE]`

Then report:

`READY_FOR_DEPLOY_REQUEST`

Do not deploy.
