# security.profile.md

## Sensitive Data

| Data Type | Storage | Logging Allowed | Notes |
|---|---|---|---|

## Authentication Model

Describe authentication.

## Authorization Model

Describe authorization and ownership checks.

## Admin Capabilities

| Capability | Required Role | Audit Log Required |
|---|---|---|

## External Integrations

| Integration | Data Shared | Risk |
|---|---|---|

## File Upload / Download

Describe upload and download rules.

## Logging Rules

Forbidden in logs:

- Secrets.
- Tokens.
- Credentials.
- Personal data.
- Sensitive student data.
- Raw private content unless explicitly allowed.

## Security Review Mandatory Areas

Reviewer required for:

- Auth.
- Authorization.
- Sensitive data.
- File upload.
- External URL fetch.
- Database migration.
- Admin feature.
- Deployment script.
- Logging change.
- Secret handling.

## Project-Specific Security HOLD Conditions

| Condition | Reason |
|---|---|
