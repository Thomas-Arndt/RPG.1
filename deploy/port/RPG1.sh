#!/bin/bash
# PortMaster launch script for RPG.1
# This script is placed in the port folder alongside game.pck
# Adjust the Godot runtime path for your firmware (muOS/Knulli)

GAMEDIR="$(dirname "$0")"

# PortMaster Godot 3.x runtime — adjust path if your firmware puts it elsewhere
# Common locations:
#   muOS:   /mnt/sdcard/ports/godot/godot3
#   Knulli: /userdata/ports/godot/godot3
GODOT_RUNTIME="${GODOT_RUNTIME:-/mnt/sdcard/ports/godot/godot3}"

if [ ! -f "$GODOT_RUNTIME" ]; then
  echo "ERROR: Godot runtime not found at $GODOT_RUNTIME" > "$GAMEDIR/log.txt"
  echo "Install the Godot 3.x runtime through PortMaster first." >> "$GAMEDIR/log.txt"
  exit 1
fi

cd "$GAMEDIR"
"$GODOT_RUNTIME" --main-pack game.pck > "$GAMEDIR/log.txt" 2>&1
