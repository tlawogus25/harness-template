#!/usr/bin/env bash
set -euo pipefail

required_files=(
  "CLAUDE.md"
  "AGENTS.md"
  ".harness/HARNESS_VERSION"
  ".harness/HARNESS_MANIFEST.md"
  ".harness/HARNESS_CONTRACT.md"
  ".harness/role_modes.md"

  ".harness/gates/decomposition_gate.md"
  ".harness/gates/step_gate.md"
  ".harness/gates/review_gate.md"
  ".harness/gates/security_gate.md"
  ".harness/gates/exchange_cleanup_gate.md"
  ".harness/gates/development_complete_gate.md"
  ".harness/gates/deploy_gate.md"
  ".harness/gates/qa_gate.md"
  ".harness/gates/role_swap_gate.md"
  ".harness/gates/usage_limit_gate.md"

  ".harness/templates/ssot_intake.md"
  ".harness/templates/requirements_lock.md"
  ".harness/templates/coverage_matrix.md"
  ".harness/templates/workplan_queue.md"
  ".harness/templates/codex_request.md"
  ".harness/templates/claude_request.md"
  ".harness/templates/step_complete.md"
  ".harness/templates/hold_report.md"
  ".harness/templates/role_swap_handoff.md"
  ".harness/templates/final_development_report.md"
  ".harness/templates/deploy_request.md"
  ".harness/templates/real_device_qa_result.md"

  ".harness/project.profile.md"
  ".harness/domain.profile.md"
  ".harness/quality.profile.md"
  ".harness/security.profile.md"
  ".harness/testing.profile.md"
  ".harness/deploy.profile.md"

  ".github/workflows/deploy-manual.yml"
)

missing=0

echo "Checking required harness files..."
echo

for file in "${required_files[@]}"; do
  if [ -f "$file" ]; then
    echo "PASS  $file"
  else
    echo "MISS  $file"
    missing=1
  fi
done

echo

if [ "$missing" -eq 0 ]; then
  echo "RESULT: PASS - all required files exist."
else
  echo "RESULT: FAIL - some required files are missing."
  exit 1
fi
