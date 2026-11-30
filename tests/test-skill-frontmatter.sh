#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILL="$ROOT/gws-cli/SKILL.md"

if [[ ! -f "$SKILL" ]]; then
  echo "missing $SKILL" >&2
  exit 1
fi

awk 'BEGIN { in_fm=0; ok=0 }
/^---$/ { if (!in_fm) { in_fm=1; next } else { exit } }
in_fm && /^name: gws-cli$/ { ok=1 }
END { exit ok ? 0 : 1 }' "$SKILL"