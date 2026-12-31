#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$PROJECT_DIR"
: "${CAPTURE_URL:?Set CAPTURE_URL to the exact preview URL.}"
: "${CAPTURE_DIR:?Set CAPTURE_DIR to the evidence directory.}"
RUNTIME_DIR="${RUNTIME_DIR:-${PROJECT_DIR}/.omgithub-runtime}"
CAPTURE_SCRIPT="$RUNTIME_DIR/scripts/default-capture.mjs"

if [[ ! -f "$CAPTURE_SCRIPT" ]]; then
  echo "Capture runtime script is missing: $CAPTURE_SCRIPT" >&2
  exit 1
fi
/usr/bin/time -p mkdir -p "$CAPTURE_DIR"
# The runtime opens CAPTURE_URL verbatim, waits for visible content, saves desktop and
# mobile PNGs, and closes the browser it launched. It uses exit 75 for transient failures.
exec /usr/bin/time -p node "$CAPTURE_SCRIPT"
