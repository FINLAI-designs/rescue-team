#!/usr/bin/env bash
# ip_safety_scan.sh — MAINTAINER-ONLY pre-publish gate.
#
# Fails (exit 1) if any internal/IP string leaks into the public repo.
# End users never run this; it protects us from accidentally publishing
# internal names, paths, hosts, enforcement internals, or ticket/learning IDs.
# Run it before every release (CI runs it on every push/PR/release too).
#
# Allowlist (intentional, public):
#   - The brand "NoRisk" may appear ONLY in README.md / LICENSE, never in the
#     shipped skills or install docs.
#   - The copyright holder names (Patrick Riederich / FINLAI designs) may appear
#     ONLY in LICENSE — that's the legal owner, not a secret.
#
# This file deliberately CONTAINS the forbidden patterns (as detectors), so it
# excludes itself from the scan — otherwise it would always flag itself.
set -u
cd "$(dirname "$0")/.." || exit 2   # repo root

COMMON=(-rIniE --exclude-dir=.git --exclude='ip_safety_scan.sh'
        --exclude='*.png' --exclude='*.svg' --exclude='*.jpg' --exclude='*.jpeg')

# --- Pass A1: forbidden EVERYWHERE, including LICENSE (infra, enforcement, IDs) ---
HARD='docs\.financial-analytics|api\.financial-analytics|pyarmor|sqlcipher'
HARD+='|coding_guard|tool_flow_gate|apply_hooks|skills_manifest|action_guard|scan_violations'
HARD+='|finlai-tools|finlai-server|finlai_app|:/opt/|/home/patrick|C:\\Users\\riede|\.finlai'
HARD+='|\bsenat\b|\bteachme\b|license-server|agent_orchestrator'
HARD+='|T-[0-9]{3}|L-[0-9]{3}|LEARNINGS_LOG|Ed25519|hardware_fingerprint|activation_cert|FINLAI_CODESIGN'

# --- Pass A2: copyright-holder names — allowed ONLY in LICENSE, forbidden elsewhere ---
COPYRIGHT='patrick|riederich|riede'

# --- Pass B: company/brand — must stay out of the shipped SKILLS. The public org
#     name "finlai" and product "NoRisk" may appear in README/install/LICENSE
#     (public-facing), but never inside the skills a user installs. ---
BRAND='finlai|norisk|financial-analytics'

fail=0

hits_a1=$(grep "${COMMON[@]}" -E "$HARD" . 2>/dev/null)
if [ -n "$hits_a1" ]; then
  echo "IP-SAFETY FAIL — forbidden internal strings (must NEVER appear, incl. LICENSE):"
  echo "$hits_a1"
  fail=1
fi

hits_a2=$(grep "${COMMON[@]}" --exclude='LICENSE' -E "$COPYRIGHT" . 2>/dev/null)
if [ -n "$hits_a2" ]; then
  echo "IP-SAFETY FAIL — copyright-holder names outside LICENSE (allowed only in LICENSE):"
  echo "$hits_a2"
  fail=1
fi

hits_b=$(grep "${COMMON[@]}" -E "$BRAND" skills 2>/dev/null)
if [ -n "$hits_b" ]; then
  echo "IP-SAFETY FAIL — company/brand name in shipped skills (keep skills brand-free):"
  echo "$hits_b"
  fail=1
fi

if [ "$fail" -eq 0 ]; then
  echo "IP-safety gate passed: no forbidden strings."
fi
exit "$fail"
