# Codex Review Request

## Role

You are the reviewer.

Do not implement.
Do not modify files.
Do not create a PR.
Do not deploy.
Return only `PASS` or `HOLD`.

## Repository

Repo:

## Role Mode

Current role mode:

`CLAUDE_LEAD`

## Review Scope

Review the lead agent's work against:

- `.harness/HARNESS_CONTRACT.md`
- `.harness/role_modes.md`
- `.harness/project.profile.md`
- `.harness/domain.profile.md`
- `.harness/quality.profile.md`
- `.harness/security.profile.md`
- `.harness/testing.profile.md`
- `.harness/intake/SSOT.md`
- `.harness/intake/requirements.lock.md`
- `.harness/intake/coverage_matrix.md`
- `.harness/workplan_queue.md`

## Review Questions

1. Are any SSOT requirements missing?
2. Are SEC requirements handled?
3. Are NOGO requirements respected?
4. Is the step scope respected?
5. Are tests or validation missing?
6. Are there security risks?
7. Is the lead incorrectly claiming deployment or real-device QA?
8. Should development continue?

## Output Format

Return one of:

`PASS`

or

`HOLD: <blocking reasons>`
