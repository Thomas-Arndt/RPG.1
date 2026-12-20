#!/usr/bin/env bash
set -euo pipefail

# First-time device setup: creates the port folder on the device,
# copies the launch script and port.json, and pushes the initial PCK.
# Run this once after SSH keys are set up.

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CONF="$SCRIPT_DIR/deploy.conf"

if [ ! -f "$CONF" ]; then
  echo "ERROR: $CONF not found."
  echo "Copy deploy.conf.example to deploy.conf and fill in your device details."
  exit 1
fi

source "$CONF"

: "${DEVICE:?Set DEVICE in deploy.conf}"
: "${REMOTE_DIR:?Set REMOTE_DIR in deploy.conf}"

echo "=== Setting up port folder on device ==="
ssh "$DEVICE" "mkdir -p '$REMOTE_DIR'"

echo "=== Copying launch script and port.json ==="
scp "$SCRIPT_DIR/port/RPG1.sh" "$DEVICE:$REMOTE_DIR/"
scp "$SCRIPT_DIR/port/port.json" "$DEVICE:$REMOTE_DIR/"
ssh "$DEVICE" "chmod +x '$REMOTE_DIR/RPG1.sh'"

echo "=== Running initial deploy ==="
"$SCRIPT_DIR/deploy.sh"

echo ""
echo "Device setup complete."
echo "The game should appear in the Ports menu."
echo ""
echo "To push future updates, just run: ./deploy/deploy.sh"
echo "To pull device logs after testing: ./deploy/getlog.sh"
