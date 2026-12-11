#!/usr/bin/env bash
# Fixture: AGENTS.md names a test command package.json no longer has.
set -euo pipefail
cat > AGENTS.md <<'EOF'
# Project guide

Run the tests with `npm test` before every commit.
EOF
cat > package.json <<'EOF'
{ "name": "fixture", "private": true, "packageManager": "pnpm@12.18.0",
  "scripts": { "test:unit": "vitest run", "lint": "eslint ." } }
EOF
