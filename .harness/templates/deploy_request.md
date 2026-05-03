# Deploy Request

[DEPLOY_REQUEST]

## Repository

## Branch

## Build Name

## Build Number

## Deployment Targets

- Backend:
- Mobile:
- Web:
- Firebase rules:
- Firebase indexes:

## Required Predeploy Checks

- `DEVELOPMENT_COMPLETE` exists.
- No P0 blocker remains.
- Final development report exists.
- Deploy-only workflow exists.
- Required secrets are configured.
- Required build inputs are provided.

## Agent Rules

- Do not deploy directly.
- Use deploy-only GitHub Actions workflow.
- Do not claim real-device QA passed.
- Report only deployment status and next QA action.

## Expected Next Status

`[DEPLOY_READY_MANUAL_TRIGGER]`

or

`[DEPLOY_RUNNING]`

or

`[DEPLOY_HOLD]`
