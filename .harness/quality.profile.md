# quality.profile.md

## Code Quality Principles

| ID | Principle |
|---|---|

## UX Quality Principles

| ID | Principle |
|---|---|

## Maintainability Rules

| ID | Rule |
|---|---|

## Legacy Removal Rules

| ID | Rule |
|---|---|

## Garbage Collector Scope

Allowed cleanup:

- Dead code.
- Stale docs.
- Temporary exchange files.
- Duplicate helpers.
- Unused imports.
- Obsolete test expectations.

Forbidden cleanup:

- Feature behavior changes.
- Database schema changes.
- Auth policy changes.
- Deployment config changes.

## Completion Quality Bar

A development step is not complete until:

- Required validation is reported.
- Requirement IDs are mapped.
- Security impact is assessed.
- Review gate is evaluated.
- Exchange cleanup is complete.
