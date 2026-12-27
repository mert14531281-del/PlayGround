#!/usr/bin/env bash
set -euo pipefail
cd "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

: "${CAPTURE_URL:?Set CAPTURE_URL}"
: "${CAPTURE_DIR:?Set CAPTURE_DIR}"
export CAPTURE_URL CAPTURE_DIR
mkdir -p "$CAPTURE_DIR"

exec /usr/bin/time -p node "${RUNTIME_DIR:?Set RUNTIME_DIR}/scripts/default-capture.mjs"
