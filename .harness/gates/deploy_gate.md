# deploy_gate.md

## Purpose

This gate controls deployment requests.

## Deployment Boundary

Deployment is not part of the development automation loop.

Deployment may start only after the user sends:

`[DEPLOY_REQUEST]`

## Allowed Deployment Mechanism

Deployment is allowed only through a GitHub Actions deploy-only workflow using `workflow_dispatch`.

## Forbidden

Agents must not:

- Run `gcloud run deploy` directly.
- Run Firebase deployment directly.
- Upload builds directly to Firebase App Distribution.
- Deploy on push.
- Auto-merge.
- Trigger production deployment without user request.
- Claim deployment completed without workflow result.

## Required Inputs

A deploy request must include:

- Repository.
- Branch.
- Build name.
- Build number.
- Deployment target.
- Whether backend deploy is requested.
- Whether mobile distribution is requested.
- Whether web deployment is requested.

## Status Tags

Use:

- `[DEPLOY_READY_MANUAL_TRIGGER]`
- `[DEPLOY_RUNNING]`
- `[READY_FOR_REAL_DEVICE_QA]`
- `[DEPLOY_HOLD]`
