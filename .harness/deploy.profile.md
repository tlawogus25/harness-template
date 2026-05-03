# deploy.profile.md

## Deployment Policy

Agents must not deploy directly.

Deployment is allowed only after `[DEPLOY_REQUEST]`.

Deployment must use deploy-only GitHub Actions workflow with `workflow_dispatch`.

## Deploy Workflow

Workflow file:

`.github/workflows/deploy-manual.yml`

## Required Inputs

| Input | Required | Description |
|---|---|---|
| branch | yes | Branch to deploy |
| build_name | yes | Human-readable build name |
| build_number | yes | Monotonic build number |
| deploy_backend | yes | true or false |
| deploy_mobile | yes | true or false |
| deploy_web | yes | true or false |

## Backend Deployment

Cloud project:

Cloud Run service:

Cloud Run region:

Health endpoint:

## Mobile Distribution

Firebase app id:

Tester groups:

Artifact path:

## Web Deployment

Hosting target:

## Required Secrets

| Secret | Purpose |
|---|---|
| GCP_PROJECT_ID | Google Cloud project |
| GCP_WORKLOAD_IDENTITY_PROVIDER | GitHub OIDC provider |
| GCP_SERVICE_ACCOUNT | Deployment service account |
| FIREBASE_APP_ID | Firebase App Distribution app id |

## Post-Deploy Report

Report:

- Workflow run URL.
- Backend revision, if deployed.
- Health endpoint result, if deployed.
- Firebase release id, if mobile deployed.
- Next state: `READY_FOR_REAL_DEVICE_QA`.
