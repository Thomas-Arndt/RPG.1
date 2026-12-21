#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
CONF="$SCRIPT_DIR/deploy.conf"

if [ ! -f "$CONF" ]; then
  echo "ERROR: $CONF not found."
  echo "Copy deploy.conf.example to deploy.conf and fill in your device details."
  exit 1
fi

source "$CONF"

# Validate config
: "${GODOT:?Set GODOT in deploy.conf}"
: "${EXPORT_PRESET:?Set EXPORT_PRESET in deploy.conf}"

if [ ! -x "$GODOT" ] && ! command -v "$GODOT" &>/dev/null; then
  echo "ERROR: Godot not found at $GODOT"
  exit 1
fi

BUILD_DIR="$PROJECT_DIR/build"
mkdir -p "$BUILD_DIR"

echo "=== Exporting PCK ==="
cd "$PROJECT_DIR"
"$GODOT" --no-window --export-pack "$EXPORT_PRESET" "$BUILD_DIR/game.pck"

echo "=== Deploying ==="
if [ -n "${SD_VOLUME:-}" ] && [ -d "$SD_VOLUME" ]; then
  SD_DIR="$SD_VOLUME/ports/RPG1"
  mkdir -p "$SD_DIR"
  cp "$BUILD_DIR/game.pck" "$SD_DIR/"
  echo ""
  echo "Copied to SD card at $SD_DIR/game.pck"
  echo "Eject the card, insert in device TF2 slot, and launch from Ports menu."
elif [ -n "${DEVICE:-}" ] && [ -n "${REMOTE_DIR:-}" ]; then
  rsync -avz --progress "$BUILD_DIR/game.pck" "$DEVICE:$REMOTE_DIR/"
  echo ""
  echo "Pushed to device. Launch the game from the Ports menu."
else
  echo ""
  echo "ERROR: Set SD_VOLUME (SD card path) or DEVICE+REMOTE_DIR (SSH) in deploy.conf"
  exit 1
fi
