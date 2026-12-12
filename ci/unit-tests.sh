#!/usr/bin/env bash
# AI DISCLOSURE: Written with help from Claude (Anthropic, 2026). Reviewed by Georges Ndongmo Ngepi.
# Unit tests run by GitHub Actions (.github/workflows/ci_cd.yaml) inside a clean container.
set -euo pipefail
# No unit tests in the starter code: check that the Vue app builds without errors.
docker run --rm -v "$PWD":/src -w /src node:24-alpine sh -c "npm ci --no-audit --no-fund && npm run build"
