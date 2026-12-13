#!/usr/bin/env bash
# Verify the pinned OpenSpec CLI. Must print exactly 2.3.0.
set -euo pipefail
BIN="${1:-$HOME/.local/bin/openspec}"
V="$("$BIN" --version)"
echo "$V"
[ "$V" = "2.3.0" ] || { echo "Expected 2.3.0, got $V" >&2; exit 1; }
