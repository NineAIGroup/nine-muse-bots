#!/usr/bin/env bash
# Install the pinned OpenSpec CLI (2.3.0) under ~/workspace/tools so it
# survives VM replacement, and link it as ~/.local/bin/openspec.
# Requires Node.js 22.20.0 or higher (upstream requirement).
set -euo pipefail

PIN="2.3.0"
DEST="$HOME/workspace/tools/openspec"

node -e 'const v=process.versions.node.split(".").map(Number); if (v[0]<22 || (v[0]===22 && v[1]<20)) { console.error("Node 22.20.0+ required, found "+process.versions.node); process.exit(1); }'

mkdir -p "$DEST" "$HOME/.local/bin"
npm install --prefix "$DEST" "@fission-ai/openspec@${PIN}"
ln -sf "$DEST/node_modules/.bin/openspec" "$HOME/.local/bin/openspec"

echo "Installed: $("$HOME/.local/bin/openspec" --version) (expected ${PIN})"
