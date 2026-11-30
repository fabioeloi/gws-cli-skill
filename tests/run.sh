#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
FAILED=0

run_test() {
  local name=$1
  shift
  if "$@"; then
    echo "ok  $name"
  else
    echo "fail $name" >&2
    FAILED=1
  fi
}

run_test check-prereqs-missing-gws "$ROOT/tests/test-check-prereqs-missing-gws.sh"
run_test secret-pattern-scan "$ROOT/tests/test-secret-patterns.sh"
run_test skill-frontmatter-name "$ROOT/tests/test-skill-frontmatter.sh"

if [[ "$FAILED" -ne 0 ]]; then
  exit 1
fi

echo "All tests passed."