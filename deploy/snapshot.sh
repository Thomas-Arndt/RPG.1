#!/bin/bash
# Create or restore a save snapshot for the RG35XX+
# Usage:
#   ./deploy/snapshot.sh save <name>      — copy PC saves to SD card as a named snapshot
#   ./deploy/snapshot.sh restore <name>   — set the RESTORE_SAVE flag on SD card
#   ./deploy/snapshot.sh list             — list available snapshots on SD card
#   ./deploy/snapshot.sh clear            — set the CLEAR_SAVES flag on SD card

PC_SAVE_DIR="$HOME/Library/Application Support/Godot/app_userdata/RPG.1/Saves"
SD_CARD="/Volumes/NO NAME"
SD_SNAPSHOTS="$SD_CARD/ports/RPG1/snapshots"
SD_PORT="$SD_CARD/ports/RPG1"

if [ ! -d "$SD_CARD" ]; then
  echo "SD card not mounted at $SD_CARD"
  exit 1
fi

case "$1" in
  save)
    if [ -z "$2" ]; then
      echo "Usage: $0 save <snapshot-name>"
      exit 1
    fi
    SNAP_DIR="$SD_SNAPSHOTS/$2"
    mkdir -p "$SNAP_DIR"
    # Copy all save slots
    for slot in 0 1 2; do
      if [ -d "$PC_SAVE_DIR/$slot" ] && [ "$(ls -A "$PC_SAVE_DIR/$slot" 2>/dev/null)" ]; then
        mkdir -p "$SNAP_DIR/$slot"
        cp "$PC_SAVE_DIR/$slot/"* "$SNAP_DIR/$slot/"
      fi
    done
    echo "Snapshot '$2' saved to SD card"
    ls -R "$SNAP_DIR"
    ;;
  restore)
    if [ -z "$2" ]; then
      echo "Usage: $0 restore <snapshot-name>"
      echo "Available snapshots:"
      ls "$SD_SNAPSHOTS" 2>/dev/null || echo "  (none)"
      exit 1
    fi
    if [ ! -d "$SD_SNAPSHOTS/$2" ]; then
      echo "Snapshot '$2' not found"
      echo "Available snapshots:"
      ls "$SD_SNAPSHOTS" 2>/dev/null || echo "  (none)"
      exit 1
    fi
    echo -n "$2" > "$SD_PORT/RESTORE_SAVE"
    echo "RESTORE_SAVE flag set for '$2' — saves will restore on next launch"
    ;;
  list)
    echo "Available snapshots:"
    ls "$SD_SNAPSHOTS" 2>/dev/null || echo "  (none)"
    ;;
  clear)
    touch "$SD_PORT/CLEAR_SAVES"
    echo "CLEAR_SAVES flag set — saves will be cleared on next launch"
    ;;
  *)
    echo "Usage: $0 {save|restore|list|clear} [snapshot-name]"
    ;;
esac
