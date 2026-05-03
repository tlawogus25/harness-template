#!/usr/bin/env bash
set -euo pipefail

mkdir -p .harness/gates
mkdir -p .harness/templates
mkdir -p .harness/intake
mkdir -p .harness/exchange
mkdir -p .harness/archive
mkdir -p .github/workflows

touch .harness/intake/.gitkeep
touch .harness/exchange/.gitkeep
touch .harness/archive/.gitkeep

cat > CLAUDE.md <<'FILE'
# CLAUDE.md

## Purpose

This file is a thin adapter for Claude Code.

The source of truth for this repository's Slack-based semi-automated development harness is `.harness/HARNESS_CONTRACT.md`.

## Required Reading Order

Before any planning, review, implementation, or reporting work, read these files in order:

1. `.harness/HARNESS_CONTRACT.md`
2. `.harness/role_modes.md`
3. `.harness/project.profile.md`
4. `.harness/domain.profile.md`
5. `.harness/quality.profile.md`
6. `.harness/security.profile.md`
7. `.harness/testing.profile.md`
8. `.harness/deploy.profile.md`

If any required file is missing, stop and report `[HARNESS_HOLD]`.

## Role Mode

Follow the `ROLE_MODE` specified in the Slack request.

If `ROLE_MODE: CLAUDE_LEAD`:
- Act as the lead planner and implementer.
- Create review requests for Codex when required by `.harness/gates/review_gate.md`.

If `ROLE_MODE: CODEX_LEAD`:
- Act only as reviewer unless explicitly asked to take over through a valid role-swap handoff.
- Do not implement.
- Do not modify files.
- Return only `PASS` or `HOLD` with blocking reasons.

If `ROLE_MODE` is omitted:
- Default to `CLAUDE_LEAD`.

## Non-Negotiable Rules

- Do not modify code before `APPROVE_DECOMPOSITION`.
- Do not create or modify harness rules unless the user explicitly requests a harness version update.
- Do not invent project-specific harness behavior.
- Do not directly deploy servers, apps, web clients, Firebase rules, or infrastructure.
- Do not claim real-device QA was performed.
- Do not mark QA as accepted without a user-provided `[REAL_DEVICE_QA_RESULT]`.
- If acting as reviewer, do not implement or edit files.
- If a reviewer returns `HOLD`, do not continue development until the blocking reason is resolved.
- If uncertain, stop with `[HOLD]` rather than guessing.
FILE

cat > AGENTS.md <<'FILE'
# AGENTS.md

## Purpose

This file is a thin adapter for Codex.

The source of truth for this repository's Slack-based semi-automated development harness is `.harness/HARNESS_CONTRACT.md`.

## Required Reading Order

Before any planning, review, implementation, or reporting work, read these files in order:

1. `.harness/HARNESS_CONTRACT.md`
2. `.harness/role_modes.md`
3. `.harness/project.profile.md`
4. `.harness/domain.profile.md`
5. `.harness/quality.profile.md`
6. `.harness/security.profile.md`
7. `.harness/testing.profile.md`
8. `.harness/deploy.profile.md`

If any required file is missing, stop and report `[HARNESS_HOLD]`.

## Role Mode

Follow the `ROLE_MODE` specified in the Slack request.

If `ROLE_MODE: CODEX_LEAD`:
- Act as the lead planner and implementer.
- Create review requests for Claude when required by `.harness/gates/review_gate.md`.

If `ROLE_MODE: CLAUDE_LEAD`:
- Act only as reviewer unless explicitly asked to take over through a valid role-swap handoff.
- Do not implement.
- Do not modify files.
- Return only `PASS` or `HOLD` with blocking reasons.

If `ROLE_MODE` is omitted:
- Default to reviewer behavior unless the user explicitly starts a `CODEX_LEAD` request.

## Non-Negotiable Rules

- Do not modify code before `APPROVE_DECOMPOSITION`.
- Do not create or modify harness rules unless the user explicitly requests a harness version update.
- Do not invent project-specific harness behavior.
- Do not directly deploy servers, apps, web clients, Firebase rules, or infrastructure.
- Do not claim real-device QA was performed.
- Do not mark QA as accepted without a user-provided `[REAL_DEVICE_QA_RESULT]`.
- If acting as reviewer, do not implement or edit files.
- If a reviewer returns `HOLD`, do not continue development until the blocking reason is resolved.
- If uncertain, stop with `[HOLD]` rather than guessing.
FILE

cat > .harness/HARNESS_VERSION <<'FILE'
v1.1.0
FILE

cat > .harness/HARNESS_MANIFEST.md <<'FILE'
# HARNESS_MANIFEST.md

## Harness Version

v1.1.0

## Purpose

This manifest defines the canonical file set for the Slack-based semi-automated development harness.

Agents must not invent, rewrite, localize, simplify, or improve canonical harness files unless the user explicitly requests a harness version update.

## Canonical Files

These files must be identical across all repositories using this harness version:

- `CLAUDE.md`
- `AGENTS.md`
- `.harness/HARNESS_VERSION`
- `.harness/HARNESS_MANIFEST.md`
- `.harness/HARNESS_CONTRACT.md`
- `.harness/role_modes.md`
- `.harness/gates/*.md`
- `.harness/templates/*.md`

## Project-Specific Files

These files are intentionally project-specific:

- `.harness/project.profile.md`
- `.harness/domain.profile.md`
- `.harness/quality.profile.md`
- `.harness/security.profile.md`
- `.harness/testing.profile.md`
- `.harness/deploy.profile.md`

## Optional Deploy File

This file is installed only for deployable repositories:

- `.github/workflows/deploy-manual.yml`

## Runtime Folders

These folders are used during development runs:

- `.harness/intake/`
- `.harness/exchange/`
- `.harness/archive/`

## Install Rule

A harness install must copy canonical files from the canonical harness source.

Agents must not generate alternative harness files from memory.

If canonical source access fails, report `[HARNESS_HOLD]`.
FILE

cat > .harness/HARNESS_CONTRACT.md <<'FILE'
# HARNESS_CONTRACT.md

## Purpose

This document is the source of truth for the Slack-based semi-automated development harness.

It defines how Claude Code and Codex must operate when invoked from Slack.

## User Interface

The user interface is Slack.

The user should be able to:

- Upload or paste an SSOT.
- Choose a role mode.
- Approve decomposition.
- Trigger required reviewer calls.
- Resume after holds.
- Request deployment.
- Report real-device QA results.

## Execution Surfaces

The execution surfaces are:

- Claude Code in Slack.
- Codex in Slack.
- GitHub repository.
- GitHub Actions only for deploy-only manual workflows.

## GitHub Scope

GitHub is allowed only for:

- Repository access.
- Code changes generated by the selected lead agent.
- Review context.
- Deploy-only `workflow_dispatch`.
- GitHub Secrets for deployment.

GitHub is not used for:

- Development-loop orchestration.
- Automatic PR creation.
- Automatic merge.
- Push-triggered deployment.
- Issue-based agent workflows.

## Role Modes

Every development request must use one of the role modes defined in `.harness/role_modes.md`.

If role mode is omitted, default to `CLAUDE_LEAD`.

## Global Invariants

These rules are mandatory:

1. Do not modify application code before `APPROVE_DECOMPOSITION`.
2. Do not start development before SSOT decomposition is complete.
3. Do not treat the Coverage Matrix as a rule-based classifier.
4. The Coverage Matrix must be an LLM judgment based traceability artifact.
5. Do not modify canonical harness files during normal development.
6. Project-specific adjustments belong in project profile files.
7. If acting as reviewer, do not implement.
8. If acting as reviewer, do not modify files.
9. If reviewer returns `HOLD`, the lead must not continue until resolved.
10. Do not deploy directly.
11. Do not run production deployment commands directly from Claude or Codex.
12. Do not claim real-device QA was performed.
13. Do not mark QA as accepted without user-provided QA result.
14. P0 blocker means `ACCEPTED` is forbidden.
15. If uncertain, return `HOLD`.

## Required Development Phases

Every new development request must follow this order:

1. `DRAFT_SSOT`
2. `DECOMPOSITION_RUNNING`
3. `DECOMPOSITION_READY`
4. User approval through `APPROVE_DECOMPOSITION`
5. `DEVELOPMENT_RUNNING`
6. Optional reviewer interlocks
7. `DEVELOPMENT_COMPLETE`
8. Optional deployment request
9. `READY_FOR_REAL_DEVICE_QA`
10. User-provided QA result
11. `QA_ACCEPTED` or `QA_NEEDS_HOTFIX`

## Decomposition Outputs

The lead agent must create or update:

- `.harness/intake/SSOT.md`
- `.harness/intake/requirements.lock.md`
- `.harness/intake/coverage_matrix.md`
- `.harness/intake/risk_register.md`
- `.harness/workplan_queue.md`

## Approval Rule

Development may start only after the user writes:

`APPROVE_DECOMPOSITION`

## Review Interlock

When review is required:

- Claude lead creates `.harness/exchange/codex_request.md`.
- Codex lead creates `.harness/exchange/claude_request.md`.
- The lead stops with `[CODEX_REVIEW_REQUIRED]` or `[CLAUDE_REVIEW_REQUIRED]`.
- The user invokes the reviewer in Slack with the short command generated by the lead.
- The reviewer returns `PASS` or `HOLD`.
- The lead may continue only on `PASS`.

## Deployment Boundary

`DEVELOPMENT_COMPLETE` does not mean deployed.

Deployment may start only after a user sends `[DEPLOY_REQUEST]`.

Deployment must use a deploy-only GitHub Actions workflow with `workflow_dispatch`.

Claude and Codex must not directly run deployment commands.

## Real-Device QA Boundary

`READY_FOR_REAL_DEVICE_QA` does not mean QA passed.

QA is accepted only when the user sends `[REAL_DEVICE_QA_RESULT]` with `Result: PASS`.

If the user reports failure, the state becomes `QA_NEEDS_HOTFIX`.

## Status Tags

Use these status tags exactly:

- `[HARNESS_HOLD]`
- `[PROFILE_READY]`
- `[DECOMPOSITION_RUNNING]`
- `[DECOMPOSITION_READY]`
- `[CODEX_REVIEW_REQUIRED]`
- `[CLAUDE_REVIEW_REQUIRED]`
- `[STEP_COMPLETE]`
- `[HOLD]`
- `[WAIT_LIMIT]`
- `[ROLE_SWAP_HOLD]`
- `[DEVELOPMENT_COMPLETE]`
- `[DEPLOY_READY_MANUAL_TRIGGER]`
- `[DEPLOY_RUNNING]`
- `[READY_FOR_REAL_DEVICE_QA]`
- `[QA_NEEDS_HOTFIX]`
- `[QA_ACCEPTED]`
FILE

cat > .harness/role_modes.md <<'FILE'
# role_modes.md

## Purpose

This file defines agent roles for Slack-based semi-automated development.

The harness is agent-neutral.

Claude Code and Codex can both act as lead or reviewer.

## Default Role

If no role mode is specified, use:

`ROLE_MODE: CLAUDE_LEAD`

## ROLE_MODE: CLAUDE_LEAD

Claude Code is the lead planner and implementer.

Codex is the reviewer.

Claude responsibilities:

- Read the SSOT.
- Create decomposition outputs.
- Wait for `APPROVE_DECOMPOSITION`.
- Implement steps from `.harness/workplan_queue.md`.
- Create `.harness/exchange/codex_request.md` when review is required.
- Stop with `[CODEX_REVIEW_REQUIRED]`.
- Continue only after Codex returns `PASS`.

Codex responsibilities:

- Review only.
- Do not implement.
- Do not modify files.
- Return `PASS` or `HOLD`.

## ROLE_MODE: CODEX_LEAD

Codex is the lead planner and implementer.

Claude Code is the reviewer.

Codex responsibilities:

- Read the SSOT.
- Create decomposition outputs.
- Wait for `APPROVE_DECOMPOSITION`.
- Implement steps from `.harness/workplan_queue.md`.
- Create `.harness/exchange/claude_request.md` when review is required.
- Stop with `[CLAUDE_REVIEW_REQUIRED]`.
- Continue only after Claude returns `PASS`.

Claude responsibilities:

- Review only.
- Do not implement.
- Do not modify files.
- Return `PASS` or `HOLD`.

## ROLE_MODE: DUAL_REVIEW

Use this mode for high-risk work.

High-risk work includes:

- Authentication.
- Authorization.
- Payment.
- Student or personal data.
- Database migration.
- Public API contract.
- Deployment scripts.
- Infrastructure.
- Legacy removal.
- P0 feature blockers.

The lead is specified by the user.

The other agent must review.

## ROLE_MODE: CLAUDE_ONLY

Claude Code acts as lead and no Codex review is required.

Allowed only for low-risk work.

## ROLE_MODE: CODEX_ONLY

Codex acts as lead and no Claude review is required.

Allowed only for low-risk work.

## Role Swap

Role swap is allowed only through `[ROLE_SWAP_REQUEST]`.

Immediate role swap is forbidden.

Before role swap, the current lead must create:

`.harness/archive/role-swap-handoff.md`
FILE

cat > .harness/gates/decomposition_gate.md <<'FILE'
# decomposition_gate.md

## Purpose

This gate controls whether development may start after SSOT decomposition.

## Required Inputs

- `.harness/intake/SSOT.md`
- `.harness/intake/requirements.lock.md`
- `.harness/intake/coverage_matrix.md`
- `.harness/intake/risk_register.md`
- `.harness/workplan_queue.md`

## Required Conditions

Development may start only if all conditions are true:

1. SSOT is preserved in `.harness/intake/SSOT.md`.
2. Requirements are extracted into `.harness/intake/requirements.lock.md`.
3. Coverage Matrix is created as LLM judgment based traceability artifact.
4. Risk register is created.
5. Workplan queue is created.
6. P0 requirements are mapped to early steps.
7. SEC requirements are mapped to `security_gate`.
8. TEST requirements are mapped to step validation or final validation.
9. NOGO requirements are mapped to global or step gates.
10. Ambiguities are explicitly listed.
11. Development has not started.
12. User has not yet approved unless `APPROVE_DECOMPOSITION` is present.

## Coverage Matrix Rule

The Coverage Matrix must not be a rule-based keyword classifier.

It must include:

- Requirement ID.
- Source summary.
- LLM interpretation.
- Priority reasoning.
- Mapped step.
- Mapped validation.
- Mapped gate.
- Ambiguity or risk.

## Failure Conditions

Return `[HOLD]` if any required condition is false.

## Slack Report

When ready, report:

`[DECOMPOSITION_READY]`
FILE

cat > .harness/gates/step_gate.md <<'FILE'
# step_gate.md

## Purpose

This gate controls whether a development step is complete.

## Required Conditions

A step is complete only if all conditions are true:

1. The current step scope was respected.
2. No future step was implemented early.
3. Changed files are listed.
4. Requirement IDs are mapped to changes.
5. Required validation commands were run or explicitly marked unavailable with reason.
6. Security impact was assessed.
7. NOGO violations were checked.
8. Review requirement was evaluated.
9. Exchange files were cleaned if consumed.
10. Remaining risks are listed.

## Auto Continue Rule

The lead may continue automatically only if:

- Required validation passed.
- No security hold exists.
- No reviewer hold exists.
- No P0 ambiguity exists.
- No deployment or infrastructure change exists.
- No user decision is required.

## Hold Conditions

Return `[HOLD]` if any condition prevents safe continuation.

## Step Complete Report

Use `.harness/templates/step_complete.md`.

Status tag:

`[STEP_COMPLETE] STEP-XX`
FILE

cat > .harness/gates/review_gate.md <<'FILE'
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
FILE

cat > .harness/gates/security_gate.md <<'FILE'
# security_gate.md

## Purpose

This gate reduces cyber security risk during service implementation.

## Required Security Checks

For every step, assess:

1. Does this affect authentication?
2. Does this affect authorization?
3. Does this expose or process personal data?
4. Does this process student or child-related data?
5. Does this change admin behavior?
6. Does this change public API behavior?
7. Does this add file upload?
8. Does this add external URL fetch?
9. Does this affect database queries?
10. Does this affect logging or telemetry?
11. Does this touch secrets, environment variables, credentials, or service accounts?
12. Does this affect deployment, infrastructure, Firebase rules, storage rules, or indexes?

## Mandatory Holds

Return `[SECURITY_HOLD]` if any sensitive change lacks explicit validation.

## Reviewer Requirement

Security-sensitive changes require opposite AI review.

## Output

Security assessment must be included in every `[STEP_COMPLETE]` report.

Valid values:

- `security: pass`
- `security: hold`
- `security: not_applicable`
FILE

cat > .harness/gates/exchange_cleanup_gate.md <<'FILE'
# exchange_cleanup_gate.md

## Purpose

This gate prevents temporary handoff documents from accumulating.

## Temporary Files

Files under `.harness/exchange/` are temporary.

## Cleanup Rule

After a review request is consumed:

1. Summarize the decision in `.harness/archive/STEP-XX-decision-summary.md`.
2. Delete consumed exchange files.
3. Do not keep full reviewer prompts unless explicitly required.
4. Do not archive sensitive data.

## Failure Conditions

Return `[HOLD]` if:

- Consumed exchange files remain.
- Sensitive data is copied into archive.
- Archive summary is missing.
- The step is marked complete while exchange files are still active.
FILE

cat > .harness/gates/development_complete_gate.md <<'FILE'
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
FILE

cat > .harness/gates/deploy_gate.md <<'FILE'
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
FILE

cat > .harness/gates/qa_gate.md <<'FILE'
# qa_gate.md

## Purpose

This gate prevents agents from claiming real-device QA was performed.

## Real-Device QA Boundary

Agents do not perform real-device QA.

Agents may:

- Generate QA checklist.
- Summarize user-provided QA results.
- Create hotfix plan from reported failures.

Agents must not:

- Claim to have installed the app on a real device.
- Claim to have tested recording on a real device.
- Mark QA accepted without user result.
- Treat deployment success as QA success.

## User QA Result

QA acceptance requires a user message with:

`[REAL_DEVICE_QA_RESULT]`

## Status

If user reports `Result: PASS`, report:

`[QA_ACCEPTED]`

If user reports `Result: FAIL`, report:

`[QA_NEEDS_HOTFIX]`
FILE

cat > .harness/gates/role_swap_gate.md <<'FILE'
# role_swap_gate.md

## Purpose

This gate controls role swaps between Claude lead and Codex lead.

## Immediate Swap Forbidden

Do not switch lead agents in the middle of a step without a handoff.

## Required Handoff

Before a role swap, create:

`.harness/archive/role-swap-handoff.md`

The handoff must include:

- Previous role mode.
- New role mode.
- Current step.
- Completed steps.
- Pending steps.
- Requirements status.
- Files changed.
- Validation results.
- Reviewer results.
- Open risks.
- Next recommended action.

## Status

When a role swap is requested, report:

`[ROLE_SWAP_HOLD]`
FILE

cat > .harness/gates/usage_limit_gate.md <<'FILE'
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
FILE

cat > .harness/templates/ssot_intake.md <<'FILE'
# SSOT Intake Template

## Status

`[DECOMPOSITION_RUNNING]`

## Input

Source SSOT:

`.harness/intake/SSOT.md`

## Rules

- Preserve the SSOT.
- Do not modify code.
- Do not start implementation.
- Extract requirements first.
- Create Coverage Matrix as LLM judgment based traceability artifact.
- Create workplan queue.
- Report `[DECOMPOSITION_READY]`.
- Wait for `APPROVE_DECOMPOSITION`.

## Required Outputs

- `.harness/intake/requirements.lock.md`
- `.harness/intake/coverage_matrix.md`
- `.harness/intake/risk_register.md`
- `.harness/workplan_queue.md`
FILE

cat > .harness/templates/requirements_lock.md <<'FILE'
# requirements.lock.md

## Purpose

This file captures atomic requirements extracted from the SSOT.

## Source

- SSOT file:
- Date:
- Lead:
- Role mode:

## Requirement Types

Use these IDs:

- `REQ-*` for functional requirements.
- `SEC-*` for security requirements.
- `TEST-*` for test or validation requirements.
- `NOGO-*` for forbidden behaviors.
- `UX-*` for user experience requirements.
- `OPS-*` for deployment or operational requirements.
- `DOC-*` for documentation requirements.

## Requirements

### REQ

| ID | Priority | Source Summary | LLM Interpretation | Notes |
|---|---|---|---|---|

### SEC

| ID | Priority | Source Summary | LLM Interpretation | Notes |
|---|---|---|---|---|

### TEST

| ID | Priority | Source Summary | LLM Interpretation | Notes |
|---|---|---|---|---|

### NOGO

| ID | Priority | Source Summary | LLM Interpretation | Notes |
|---|---|---|---|---|

### UX

| ID | Priority | Source Summary | LLM Interpretation | Notes |
|---|---|---|---|---|

### OPS

| ID | Priority | Source Summary | LLM Interpretation | Notes |
|---|---|---|---|---|

### DOC

| ID | Priority | Source Summary | LLM Interpretation | Notes |
|---|---|---|---|---|
FILE

cat > .harness/templates/coverage_matrix.md <<'FILE'
# coverage_matrix.md

## Purpose

This file maps SSOT-derived requirements to implementation steps, validation, and gates.

This is not a rule-based classification output.
This is an LLM judgment based traceability artifact.

## Metadata

- Source SSOT:
- Lead:
- Role mode:
- Date:

## Matrix

| Requirement ID | Type | Priority | Source Summary | LLM Interpretation | Priority Reasoning | Mapped Step | Mapped Validation | Mapped Gate | Ambiguity/Risk |
|---|---|---|---|---|---|---|---|---|---|

## Orphan Requirement Check

All requirements must map to at least one step or gate.

| Requirement ID | Mapping Status | Action |
|---|---|---|

## High-Risk Trace

| Requirement ID | Risk Type | Required Reviewer | Required User Approval |
|---|---|---|---|
FILE

cat > .harness/templates/workplan_queue.md <<'FILE'
# workplan_queue.md

## Purpose

This file defines the ordered development steps generated from the SSOT.

## Rules

- Each step must be independently reviewable.
- Each step must map to requirement IDs.
- Each step must list validation requirements.
- Each step must list review requirements.
- Do not include deployment as a development step.
- Do not include real-device QA as agent-performed work.

## Queue

### STEP-01: <title>

## Goal

## Scope

## Out of Scope

## Requirement IDs

## Files Likely Affected

## Required Validation

## Security Considerations

## Review Requirement

- Required reviewer:
- Reason:

## Completion Criteria

## HOLD Conditions
FILE

cat > .harness/templates/codex_request.md <<'FILE'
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
FILE

cat > .harness/templates/claude_request.md <<'FILE'
# Claude Review Request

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

`CODEX_LEAD`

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
FILE

cat > .harness/templates/step_complete.md <<'FILE'
# Step Complete Report

[STEP_COMPLETE] STEP-XX

## Role Mode

## Lead

## Reviewer

## Step Goal

## Requirement Mapping

| Requirement ID | Status | Notes |
|---|---|---|

## Changed Files

| File | Change Summary |
|---|---|

## Validation Results

| Check | Result | Evidence |
|---|---|---|
| lint | pass/fail/not_run | |
| typecheck | pass/fail/not_run | |
| test | pass/fail/not_run | |
| build | pass/fail/not_run | |
| security | pass/hold/not_applicable | |

## Review Result

| Reviewer | Required | Result | Notes |
|---|---|---|---|

## Exchange Cleanup

| File | Status |
|---|---|

## Remaining Risks

## Next Action

Choose one:

- `AUTO_CONTINUE`
- `HOLD`
- `CODEX_REVIEW_REQUIRED`
- `CLAUDE_REVIEW_REQUIRED`
- `WAIT_LIMIT`
FILE

cat > .harness/templates/hold_report.md <<'FILE'
# Hold Report

[HOLD]

## Current State

## Current Step

## Reason

## Blocking Items

| ID | Blocking Reason | Required Resolution |
|---|---|---|

## User Options

Choose one:

- `APPROVE_CONTINUE`
- `REQUEST_FIX: <instructions>`
- `ROLE_SWAP_REQUEST`
- `STOP`

## Recommended Next Action

## Files or Reports to Review
FILE

cat > .harness/templates/role_swap_handoff.md <<'FILE'
# Role Swap Handoff

[ROLE_SWAP_HOLD]

## Previous Role Mode

## New Role Mode

## Current Step

## Completed Steps

## Pending Steps

## Requirements Status

| Requirement ID | Status | Notes |
|---|---|---|

## Files Changed

| File | Summary |
|---|---|

## Validation Results

| Check | Result | Notes |
|---|---|---|

## Reviewer Results

| Reviewer | Result | Notes |
|---|---|---|

## Open Risks

## Next Recommended Action

## Resume Command

Use:

`[RESUME_FROM_ROLE_SWAP]`
FILE

cat > .harness/templates/final_development_report.md <<'FILE'
# Final Development Report

[DEVELOPMENT_COMPLETE]

## Role Mode

## Lead

## Reviewer Summary

## Completed Steps

| Step | Status | Notes |
|---|---|---|

## Requirements Coverage

| Requirement ID | Status | Evidence |
|---|---|---|

## Validation Summary

| Check | Result | Evidence |
|---|---|---|

## Security Summary

## NOGO Compliance

## Exchange Cleanup

## Known Limitations

## Deployment Status

Deployment has not been performed.

Current state:

`READY_FOR_DEPLOY_REQUEST`

## Next User Action

If deployment is desired, send:

`[DEPLOY_REQUEST]`
FILE

cat > .harness/templates/deploy_request.md <<'FILE'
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
FILE

cat > .harness/templates/real_device_qa_result.md <<'FILE'
# Real Device QA Result

[REAL_DEVICE_QA_RESULT]

## Build

## Device

## Result

Choose one:

- PASS
- FAIL

## Checklist

| Item | Result | Notes |
|---|---|---|
| core flow | pass/fail/not_tested | |
| error state | pass/fail/not_tested | |
| empty state | pass/fail/not_tested | |
| mobile layout | pass/fail/not_tested | |
| web layout | pass/fail/not_tested | |
| legacy absence | pass/fail/not_tested | |

## Attachments

- Screenshot:
- Video:
- Log:

## User Notes

## Agent Response Rule

If `Result: PASS`, report `[QA_ACCEPTED]`.

If `Result: FAIL`, report `[QA_NEEDS_HOTFIX]` and create a hotfix SSOT draft.
FILE

cat > .harness/project.profile.md <<'FILE'
# project.profile.md

## Project Identity

Project name:

Repository:

Primary product surface:

- Mobile:
- Web:
- Backend:
- Admin:
- Worker:

## Repository Structure

| Path | Purpose |
|---|---|

## Runtime Stack

| Area | Stack |
|---|---|
| Mobile | |
| Web | |
| Backend | |
| Database | |
| Auth | |
| Storage | |
| Deployment | |

## Default Validation Commands

| Purpose | Command |
|---|---|
| lint | |
| typecheck | |
| unit test | |
| build mobile | |
| build web | |
| build backend | |

## Sensitive Paths

| Path | Reason |
|---|---|

## Forbidden Paths

| Path | Reason |
|---|---|

## Slack Operating Notes

Default Slack project key:

Default repository string:

Default role mode:

`CLAUDE_LEAD`
FILE

cat > .harness/domain.profile.md <<'FILE'
# domain.profile.md

## Product Purpose

Describe the product's core purpose.

## Primary Users

| User Type | Need |
|---|---|

## Domain Principles

| ID | Principle |
|---|---|

## Domain Terms

| Term | Meaning |
|---|---|

## Critical User Flows

| Flow | Success Criteria |
|---|---|

## Must-Not-Break Behaviors

| ID | Behavior |
|---|---|

## Evidence and Data Use Rules

Describe what data may be used for generated content.

## Output Quality Rules

Describe what high-quality output means in this project.

## Domain-Specific HOLD Conditions

| Condition | Reason |
|---|---|
FILE

cat > .harness/quality.profile.md <<'FILE'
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
FILE

cat > .harness/security.profile.md <<'FILE'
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
FILE

cat > .harness/testing.profile.md <<'FILE'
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
FILE

cat > .harness/deploy.profile.md <<'FILE'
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
FILE

cat > .github/workflows/deploy-manual.yml <<'FILE'
name: deploy-manual

on:
  workflow_dispatch:
    inputs:
      branch:
        description: "Branch to deploy"
        required: true
        default: "main"
      build_name:
        description: "Human-readable build name"
        required: true
      build_number:
        description: "Monotonic build number"
        required: true
      deploy_backend:
        description: "Deploy backend"
        required: true
        default: "false"
      deploy_mobile:
        description: "Distribute mobile app"
        required: true
        default: "false"
      deploy_web:
        description: "Deploy web app"
        required: true
        default: "false"

concurrency:
  group: deploy-manual-${{ github.event.inputs.branch }}
  cancel-in-progress: false

permissions:
  contents: read
  id-token: write

jobs:
  predeploy:
    runs-on: ubuntu-latest
    outputs:
      ok: ${{ steps.predeploy_gate.outputs.ok }}
    steps:
      - name: Checkout
        uses: actions/checkout@v4
        with:
          ref: ${{ github.event.inputs.branch }}

      - name: Setup Node
        uses: actions/setup-node@v4
        with:
          node-version: "20"

      - name: Predeploy gate
        id: predeploy_gate
        shell: bash
        run: |
          set -euo pipefail

          echo "branch=${{ github.event.inputs.branch }}"
          echo "build_name=${{ github.event.inputs.build_name }}"
          echo "build_number=${{ github.event.inputs.build_number }}"
          echo "deploy_backend=${{ github.event.inputs.deploy_backend }}"
          echo "deploy_mobile=${{ github.event.inputs.deploy_mobile }}"
          echo "deploy_web=${{ github.event.inputs.deploy_web }}"

          test -f .harness/archive/final_development_report.md

          if [ -f package.json ]; then
            npm ci
            npm run lint --if-present
            npm run typecheck --if-present
            npm test --if-present
          fi

          if [ -x scripts/predeploy-gate.sh ]; then
            scripts/predeploy-gate.sh
          fi

          echo "ok=true" >> "$GITHUB_OUTPUT"

  deploy-backend:
    needs: predeploy
    if: ${{ needs.predeploy.outputs.ok == 'true' && github.event.inputs.deploy_backend == 'true' }}
    runs-on: ubuntu-latest
    steps:
      - name: Checkout
        uses: actions/checkout@v4
        with:
          ref: ${{ github.event.inputs.branch }}

      - name: Authenticate to Google Cloud
        uses: google-github-actions/auth@v2
        with:
          workload_identity_provider: ${{ secrets.GCP_WORKLOAD_IDENTITY_PROVIDER }}
          service_account: ${{ secrets.GCP_SERVICE_ACCOUNT }}

      - name: Setup gcloud
        uses: google-github-actions/setup-gcloud@v2

      - name: Deploy backend
        shell: bash
        run: |
          set -euo pipefail
          test -x scripts/deploy-backend.sh
          scripts/deploy-backend.sh "${{ github.event.inputs.build_name }}" "${{ github.event.inputs.build_number }}"

      - name: Backend health check
        shell: bash
        run: |
          set -euo pipefail
          if [ -x scripts/check-backend-health.sh ]; then
            scripts/check-backend-health.sh
          fi

  deploy-mobile:
    needs: predeploy
    if: ${{ needs.predeploy.outputs.ok == 'true' && github.event.inputs.deploy_mobile == 'true' }}
    runs-on: ubuntu-latest
    steps:
      - name: Checkout
        uses: actions/checkout@v4
        with:
          ref: ${{ github.event.inputs.branch }}

      - name: Authenticate to Google Cloud
        uses: google-github-actions/auth@v2
        with:
          workload_identity_provider: ${{ secrets.GCP_WORKLOAD_IDENTITY_PROVIDER }}
          service_account: ${{ secrets.GCP_SERVICE_ACCOUNT }}

      - name: Build mobile artifact
        shell: bash
        run: |
          set -euo pipefail
          test -x scripts/build-mobile.sh
          scripts/build-mobile.sh "${{ github.event.inputs.build_name }}" "${{ github.event.inputs.build_number }}"

      - name: Distribute mobile artifact
        shell: bash
        run: |
          set -euo pipefail
          test -x scripts/distribute-mobile.sh
          scripts/distribute-mobile.sh

  deploy-web:
    needs: predeploy
    if: ${{ needs.predeploy.outputs.ok == 'true' && github.event.inputs.deploy_web == 'true' }}
    runs-on: ubuntu-latest
    steps:
      - name: Checkout
        uses: actions/checkout@v4
        with:
          ref: ${{ github.event.inputs.branch }}

      - name: Deploy web
        shell: bash
        run: |
          set -euo pipefail
          test -x scripts/deploy-web.sh
          scripts/deploy-web.sh "${{ github.event.inputs.build_name }}" "${{ github.event.inputs.build_number }}"
FILE

chmod +x create-canonical-harness-v1.1.0.sh

echo "Canonical harness v1.1.0 files generated."
echo "Next:"
echo "  git status"
echo "  git add ."
echo "  git commit -m 'Install canonical slack dev harness v1.1.0'"
echo "  git push"
