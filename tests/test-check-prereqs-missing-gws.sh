#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SCRIPT="$ROOT/gws-cli/scripts/check-prereqs.sh"

if [[ ! -x "$SCRIPT" ]]; then
  echo "check-prereqs.sh must be executable: $SCRIPT" >&2
  exit 1
fi

set +e
OUTPUT="$(env -i PATH=/usr/bin:/bin HOME="${HOME:-/tmp}" bash "$SCRIPT" 2>&1)"
STATUS=$?
set -e

if [[ "$STATUS" -ne 1 ]]; then
  echo "expected exit 1 when gws is absent, got $STATUS" >&2
  exit 1
fi

if ! grep -q 'gws not found on PATH' <<<"$OUTPUT"; then
  echo "expected missing-binary message in stderr" >&2
  exit 1
fi

exit 0