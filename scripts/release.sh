#!/usr/bin/env bash
set -euo pipefail

VERSION="${1:-}"

if [[ -z "$VERSION" ]]; then
  echo "Usage: scripts/release.sh v1.0.0"
  exit 1
fi

echo "Prepare release: $VERSION"
echo "1. Run scripts/build.sh"
echo "2. Update CHANGELOG.md"
echo "3. Create git tag: git tag $VERSION"
echo "4. Push tag: git push origin $VERSION"
