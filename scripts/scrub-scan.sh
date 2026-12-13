#!/usr/bin/env bash
# Pre-push scrub scan for this repo. Fails if likely secrets or
# account-specific identifiers are present. Run from the repo root.
set -uo pipefail
fail=0
check() { # label, pattern
  if grep -RInE --exclude-dir=.git --exclude=scrub-scan.sh --exclude=.gitignore "$2" . ; then
    echo "FAIL: $1" >&2; fail=1
  else
    echo "ok: $1"
  fi
}
check "UUIDs (chat/bot ids)" '\b[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}\b'
check "email addresses" '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}'
check "GitHub tokens" 'gh[pousr]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}'
check "generic API keys" 'sk-[A-Za-z0-9]{20,}|AKIA[0-9A-Z]{16}'
check "private key blocks" 'BEGIN (RSA |EC |OPENSSH )?PRIVATE KEY'
check "credential store paths" 'linear-bot-auth|api-key\.txt'
check "Linear API keys" 'lin_api_[A-Za-z0-9]{10,}'
check "JWTs" 'eyJ[A-Za-z0-9_-]{10,}\.[A-Za-z0-9_-]{10,}\.[A-Za-z0-9_-]{10,}'
check "placeholder in package name" '@[A-Za-z0-9-]+/<[a-z-]+>'
check "HK phone / HKID shapes" '\+852[ -]?[0-9]{8}|\b[A-Z][0-9]{6}\([0-9A]\)'
check "URL credentials or token query" 'https?://[^/[:space:]]+:[^@[:space:]]+@|[?&](token|access_token|api_key)='
exit "$fail"
