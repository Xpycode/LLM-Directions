#!/usr/bin/env bash
# privacy-scan.sh — fail if tracked files or commit metadata contain personal data.
#
# Usage:
#   privacy-scan.sh            # scan tracked files + commit authors of this repo
#   privacy-scan.sh --staged   # scan only what is staged for the next commit
#
# Exit codes:
#   0 — clean
#   1 — findings (each is a must-fix before pushing the public master)
#   2 — error (not a git repo, etc.)
#
# The pattern list is deliberately explicit — extend it, never narrow it:
#   - /Users/<name>/  → write ~/ instead (expands per machine)
#   - real names, team IDs, plan amounts → private vault (private/, gitignored)
#   - personal email addresses → GitHub noreply only

set -euo pipefail

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "error: not a git repository" >&2
  exit 2
fi

cd "$(git rev-parse --show-toplevel)"

# Built-in generic patterns. Personal literals (real names, team IDs, handles) are NOT written
# into this public script — they load from the private vault when present.
PATTERNS=(
  '/Users/[a-z]+/'
  '@(gmail|yahoo|icloud|hotmail|me)\.'
  '€[0-9]{2,}'
)

# Personal patterns live in private/privacy-patterns.txt (gitignored vault, one ERE per line).
if [[ -f private/privacy-patterns.txt ]]; then
  while IFS= read -r p; do
    [[ -z "$p" || "$p" == \#* ]] && continue
    PATTERNS+=("$p")
  done < private/privacy-patterns.txt
fi

fail=0
scope_args=()
if [[ "${1:-}" == "--staged" ]]; then
  scope="staged"
  scope_args=(--cached)
else
  scope="tracked files"
fi

for p in "${PATTERNS[@]}"; do
  while IFS= read -r line; do
    [[ -z "$line" ]] && continue
    # Placeholder examples (/Users/you/, /Users/x/, ...) are fine — anything real is not.
    if echo "$line" | grep -qE '/Users/(you|your|yourname|x|user|username|name|example)/'; then
      continue
    fi
    echo "FINDING [$p]: $line"
    fail=1
  done < <(git grep -n -E "$p" ${scope_args[@]+"${scope_args[@]}"} -- . ':(exclude).claude/settings.local.json' 2>/dev/null || true)
done

# Commit authors: only noreply addresses (GitHub or Anthropic) are acceptable.
while IFS= read -r line; do
  [[ -z "$line" ]] && continue
  echo "FINDING [commit author]: $line"
  fail=1
done < <(git log --format='%h %an <%ae>' | grep -vE 'noreply\.github\.com|noreply@anthropic\.com' || true)

if [[ $fail -eq 1 ]]; then
  echo ""
  echo "privacy-scan: findings in $scope and/or commit authors."
  echo "Fix: move the value to private/ (vault) and use a placeholder, or ~/ for home paths."
  exit 1
fi

echo "privacy-scan: clean ($scope + commit authors)"
