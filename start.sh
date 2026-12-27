#!/usr/bin/env bash
set -euo pipefail
cd "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

PROJECT_DIR="$PWD"
PORT="${PORT:-3000}"
export PORT
DIST_DIR="$PROJECT_DIR/dist"
mkdir -p "$DIST_DIR"

/usr/bin/time -p npm install --no-audit --no-fund
/usr/bin/time -p rm -rf "$DIST_DIR"
/usr/bin/time -p mkdir -p "$DIST_DIR"
/usr/bin/time -p cp -a index.html server.js package.json "$DIST_DIR/"

METADATA_DIR="${RUNNER_TEMP:-/home/runner/work/_temp}/omgithub-web"
mkdir -p "$METADATA_DIR"
printf '{"project":"%s","directory":"%s"}\n' "$PROJECT_DIR" "$DIST_DIR" > "$METADATA_DIR/deployment-output.json"

exec /usr/bin/time -p node "$DIST_DIR/server.js"
