#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "[1/2] Build frontend"
cd "$ROOT_DIR/csi-frontend"
npm install
npm run build

echo "[2/2] Build backend"
cd "$ROOT_DIR/csi-backend"
mvn clean package

echo "Build completed."
