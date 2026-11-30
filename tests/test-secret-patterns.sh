#!/usr/bin/env bash
# Fails if tracked content matches high-confidence secret shapes (reports path:line only).

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

SCAN_ROOTS=(gws-cli docs .github)
PATTERNS=(
  'AKIA[0-9A-Z]{16}'
  'AIza[0-9A-Za-z_-]{35}'
  'ghp_[0-9a-zA-Z]{36,}'
  'gho_[0-9a-zA-Z]{36,}'
  'xox[baprs]-[0-9a-zA-Z-]{10,}'
  'BEGIN (RSA |OPENSSH )?PRIVATE KEY'
)

FOUND=0
for dir in "${SCAN_ROOTS[@]}"; do
  [[ -d "$dir" ]] || continue
  while IFS= read -r -d '' file; do
    for pattern in "${PATTERNS[@]}"; do
      if matches="$(grep -En "$pattern" "$file" 2>/dev/null)"; then
        while IFS= read -r line; do
          [[ -n "$line" ]] || continue
          line_no="${line%%:*}"
          echo "${file}:${line_no}:padrão de segredo"
        done <<<"$matches"
        FOUND=1
      fi
    done
  done < <(find "$dir" -type f \( -name '*.md' -o -name '*.sh' -o -name '*.yml' -o -name '*.yaml' \) -print0)
done

if [[ "$FOUND" -ne 0 ]]; then
  exit 1
fi

exit 0