#!/usr/bin/env bash
set -euo pipefail

CURRENT_BRANCH="$(git rev-parse --abbrev-ref HEAD)"

git fetch origin
git pull --ff-only origin "$CURRENT_BRANCH"

echo "Synced branch: $CURRENT_BRANCH"
