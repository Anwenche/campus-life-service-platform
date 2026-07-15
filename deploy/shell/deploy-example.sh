#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"

echo "Build frontend"
cd "$PROJECT_ROOT/csi-frontend"
npm install
npm run build

echo "Build backend"
cd "$PROJECT_ROOT/csi-backend"
mvn clean package

echo "Artifacts are ready."
echo "Frontend: $PROJECT_ROOT/csi-frontend/dist"
echo "Backend jar: $PROJECT_ROOT/csi-backend/target"
