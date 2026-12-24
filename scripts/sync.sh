#!/usr/bin/env bash
# Sync the site repo to GitHub in one step.
# Usage: scripts/sync.sh            (auto commit message)
#        scripts/sync.sh "message"  (custom commit message)
set -u

cd "$(dirname "$0")/.." || exit 1
REPO="$PWD"
MSG="${1:-Site update $(date '+%Y-%m-%d %H:%M')}"

notify() {
  if command -v notify-send >/dev/null 2>&1; then
    notify-send -a "Site sync" "$1" "$2" 2>/dev/null || true
  fi
  echo "$1 — $2"
}

# Nothing to do?
if [ -z "$(git status --porcelain)" ]; then
  notify "Already up to date" "No changes to sync."
  exit 0
fi

# Pull any bot commits first, then stage, commit, push.
git add -A || { notify "Sync failed" "git add error"; exit 1; }

if ! git diff --cached --quiet; then
  git commit -m "$MSG" >/dev/null || { notify "Sync failed" "git commit error"; exit 1; }
fi

if git pull --rebase origin main >/dev/null 2>&1; then
  :
else
  # Rebase conflict or network issue — abort cleanly so nothing is half-done.
  git rebase --abort 2>/dev/null
  notify "Sync failed" "Could not pull/rebase. Check the repo manually."
  exit 1
fi

if git push >/dev/null 2>&1; then
  notify "Synced" "$(git log -1 --format='%h %s')"
else
  notify "Sync failed" "Push rejected. Run: git pull --rebase origin main"
  exit 1
fi
