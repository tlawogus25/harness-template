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
