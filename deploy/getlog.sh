#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CONF="$SCRIPT_DIR/deploy.conf"

if [ ! -f "$CONF" ]; then
  echo "ERROR: $CONF not found."
  echo "Copy deploy.conf.example to deploy.conf and fill in your device details."
  exit 1
fi

source "$CONF"

: "${DEVICE:?Set DEVICE in deploy.conf}"
: "${REMOTE_LOG:?Set REMOTE_LOG in deploy.conf}"

LOG_DIR="$SCRIPT_DIR/../logs"
mkdir -p "$LOG_DIR"

echo "=== Pulling log from device ==="
scp "$DEVICE:$REMOTE_LOG" "$LOG_DIR/device.log" && \
  echo "Saved to logs/device.log" || \
  echo "No log file found on device (game may not have been run yet)"
