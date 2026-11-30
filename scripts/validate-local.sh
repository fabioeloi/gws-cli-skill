#!/usr/bin/env bash
# Reproduces the same gates as .github/workflows/ci.yml (skill validate + markdown lint).

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [[ ! -d .venv ]]; then
  python3 -m venv .venv
fi

# shellcheck disable=SC1091
source .venv/bin/activate
pip install --upgrade pip -q
pip install git+https://github.com/agentskills/agentskills.git#subdirectory=skills-ref -q

skills-ref validate gws-cli

find . -name '*.md' \
  -not -path './.specstory/*' \
  -not -path './.venv/*' \
  -print0 | xargs -0 npx --yes markdownlint-cli@0.44.0