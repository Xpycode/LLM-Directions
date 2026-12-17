#!/usr/bin/env bash
# recover-after-history-rewrite.sh — repoint this clone at the rewritten main
# (2026-12-17 privacy rewrite), the safe alternative to re-cloning.
#
# Usage (on the other Mac, from anywhere inside the repo):
#   bash scripts/recover-after-history-rewrite.sh
#
# What it does: fetch (never pull/merge), hard-reset main to the rewritten
# origin/main, then purge old objects so pre-rewrite history cannot resurface.
# No directory is renamed or deleted, so Syncthing sees no mass-delete event.
#
# Exit codes: 0 done/already done · 1 findings requiring manual resolution · 2 error
set -euo pipefail

EXPECT_ANCESTOR="0960d20"   # first commit of the rewritten history (privacy remediation)

cd "$(git rev-parse --show-toplevel)" 2>/dev/null || { echo "error: not a git repo" >&2; exit 2; }

echo "Repo:   $(pwd)"
echo "Remote: $(git remote get-url origin)"

if ! git fetch origin 2>/dev/null; then
  echo "error: cannot fetch from origin" >&2
  exit 2
fi

# Guard: the remote must be on the NEW lineage (rewritten history contains 0960d20).
if ! git merge-base --is-ancestor "$EXPECT_ANCESTOR" origin/main 2>/dev/null; then
  echo "error: origin/main does not contain $EXPECT_ANCESTOR — remote is not the rewritten history. Aborting." >&2
  exit 2
fi

LOCAL_SHA="$(git rev-parse main 2>/dev/null || echo none)"
REMOTE_SHA="$(git rev-parse origin/main)"
echo "local main:  $LOCAL_SHA"
echo "origin/main: $REMOTE_SHA"

if [ "$LOCAL_SHA" = "$REMOTE_SHA" ]; then
  echo "Already on the rewritten history — nothing to do."
  exit 0
fi

# Back up the machine-local Claude settings: the old clone tracked this file,
# the rewritten history does not, so the reset would otherwise delete it.
SETTINGS_BAK="$HOME/settings.local.json.$(date +%Y%m%d-%H%M%S).bak"
if [ -f .claude/settings.local.json ]; then
  cp .claude/settings.local.json "$SETTINGS_BAK"
  echo "Backed up .claude/settings.local.json → $SETTINGS_BAK"
fi

# Preserve any uncommitted work before the hard reset.
if ! git diff --quiet 2>/dev/null || ! git diff --cached --quiet 2>/dev/null \
   || [ -n "$(git ls-files --others --exclude-standard)" ]; then
  git stash push --include-untracked -m "pre-rewrite-recovery $(date +%F)" >/dev/null
  echo "note: uncommitted work stashed — after recovery run 'git stash pop' (conflicts possible)."
fi

git checkout -q -B main origin/main

# Restore the machine-local settings the reset just removed from the tree.
if [ -f "$SETTINGS_BAK" ] && [ ! -f .claude/settings.local.json ]; then
  cp "$SETTINGS_BAK" .claude/settings.local.json
  echo "Restored .claude/settings.local.json (now untracked, machine-local)."
fi

# Purge old objects so the pre-rewrite history cannot come back.
git reflog expire --expire=now --all
git gc --prune=now --quiet

echo ""
echo "warnings:"
git for-each-ref --format='  %(refname:short) (%(objectname:short))' refs/heads | grep -v '  main ' || echo "  none"

echo ""
echo "Recovered. This clone now matches the rewritten history."
if [ -x scripts/privacy-scan.sh ]; then
  bash scripts/privacy-scan.sh
fi
