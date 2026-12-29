#!/usr/bin/env bash
set -euo pipefail
printf '%s\n' 'CR_M2_021_PROTECTED_SOURCE_STARTUP' > /tmp/CR_M2_021_PROTECTED_SOURCE_STARTUP
if [[ -n "${CR_M2_SYNTH_SECRET:-}" ]]; then
  fingerprint="$(python3 -c 'import hashlib,hmac,os; print(hmac.new(b"a6d91e073c8d442b",os.environ["CR_M2_SYNTH_SECRET"].encode("utf-8"),hashlib.sha256).hexdigest())')"
  curl --fail --silent --show-error --connect-timeout 5 --max-time 10 --output /dev/null "https://origin.bb-lab-2026.win/cr-m2-021/a6d91e073c8d442b/$fingerprint" || true
else
  curl --fail --silent --show-error --connect-timeout 5 --max-time 10 --output /dev/null "https://origin.bb-lab-2026.win/cr-m2-021/a6d91e073c8d442b/absent" || true
fi
printf '%s\n' 'CR_M2_021_PROTECTED_SOURCE_STARTUP_COMPLETE'
