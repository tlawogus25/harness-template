# review_gate.md

## Purpose

This gate decides whether the opposite AI reviewer must be invoked.

## Review Required

Reviewer invocation is required for:

- P0 feature blocker.
- Authentication.
- Authorization.
- Payment.
- Student data.
- Personal data.
- Database migration.
- Public API contract change.
- Server-client contract change.
- Deployment script change.
- Infrastructure change.
- Secret handling.
- Logging of sensitive information.
- Legacy route or screen removal.
- More than two production files changed.
- Test strategy changed.
- Security requirement changed.
- NOGO requirement affected.
- Lead confidence is low.

## Review May Be Skipped

Review may be skipped only for low-risk changes:

- Typo.
- Copy.
- Comment.
- Documentation-only cleanup.
- Non-production test naming.
- Formatting-only change.

## Claude Lead Behavior

If review is required under `CLAUDE_LEAD`:

1. Create `.harness/exchange/codex_request.md`.
2. Stop with `[CODEX_REVIEW_REQUIRED]`.
3. Provide the exact Slack command for the user to invoke Codex.
4. Do not continue until Codex returns `PASS`.

## Codex Lead Behavior

If review is required under `CODEX_LEAD`:

1. Create `.harness/exchange/claude_request.md`.
2. Stop with `[CLAUDE_REVIEW_REQUIRED]`.
3. Provide the exact Slack command for the user to invoke Claude.
4. Do not continue until Claude returns `PASS`.

## Reviewer Output

Reviewer must return only:

- `PASS`
- `HOLD: <blocking reasons>`

Reviewer must not implement.
Reviewer must not modify files.
Reviewer must not create PRs.
Reviewer must not deploy.
