#!/usr/bin/env bash

set -euo pipefail

if ! command -v gws >/dev/null 2>&1; then
  echo "gws not found on PATH" >&2
  echo "Install with: npm install -g @googleworkspace/cli" >&2
  exit 1
fi

echo "gws binary: $(command -v gws)"
gws auth status