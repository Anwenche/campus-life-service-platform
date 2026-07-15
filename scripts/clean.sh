#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

rm -rf "$ROOT_DIR/csi-frontend/dist"
rm -rf "$ROOT_DIR/csi-backend/target"
rm -rf "$ROOT_DIR/logs"

echo "Clean completed."
