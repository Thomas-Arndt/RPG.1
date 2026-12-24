#!/bin/bash
# Launcher for RPG.1 on RG35XX+ (muOS)

# Source PortMaster environment
if [ -z "${XDG_DATA_HOME}" ]; then
  XDG_DATA_HOME="${HOME}/.local/share"
fi

for controlfolder in "/opt/system/Tools/PortMaster" "/opt/tools/PortMaster" "${XDG_DATA_HOME}/PortMaster" "/roms/ports/PortMaster"; do
  [ -d "${controlfolder}" ] && break
done

if [ -f "${controlfolder}/control.txt" ]; then
  source "${controlfolder}/control.txt"
  [ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && source "${controlfolder}/mod_${CFW_NAME}.txt"
  get_controls
fi

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
GAMEDIR="$(cd "$SCRIPT_DIR/../../ports/RPG1" && pwd)"
cd "$GAMEDIR"

LOG="$GAMEDIR/log.txt"
> "$LOG"

# Ensure /usr/lib is in library path for EGL/Mali
export LD_LIBRARY_PATH="/usr/lib:${LD_LIBRARY_PATH}"

GODOT_RUNTIME="$GAMEDIR/frt_3.4.5"
chmod +x "$GODOT_RUNTIME"

# Clear saves if flag file exists on SD card
CLEAR_FLAG="/mnt/sdcard/ports/RPG1/CLEAR_SAVES"
if [ -f "$CLEAR_FLAG" ]; then
  SAVE_DIR="${HOME}/.local/share/godot/app_userdata/RPG.1/Saves"
  rm -rf "$SAVE_DIR/0/"* "$SAVE_DIR/1/"* "$SAVE_DIR/2/"* 2>/dev/null
  rm -f "$CLEAR_FLAG"
  echo "Saves cleared" >> "$LOG"
fi

# Restore saves from a named snapshot if flag file exists
# Usage: create RESTORE_SAVE file containing the snapshot name (e.g. "after-beni")
# Snapshots live in /mnt/sdcard/ports/RPG1/snapshots/<name>/
RESTORE_FLAG="/mnt/sdcard/ports/RPG1/RESTORE_SAVE"
if [ -f "$RESTORE_FLAG" ]; then
  SNAPSHOT_NAME="$(cat "$RESTORE_FLAG" | tr -d '[:space:]')"
  SNAPSHOT_DIR="/mnt/sdcard/ports/RPG1/snapshots/$SNAPSHOT_NAME"
  SAVE_DIR="${HOME}/.local/share/godot/app_userdata/RPG.1/Saves"
  if [ -d "$SNAPSHOT_DIR" ]; then
    rm -rf "$SAVE_DIR/0/"* "$SAVE_DIR/1/"* "$SAVE_DIR/2/"* 2>/dev/null
    cp -r "$SNAPSHOT_DIR/"* "$SAVE_DIR/" 2>/dev/null
    echo "Saves restored from snapshot: $SNAPSHOT_NAME" >> "$LOG"
  else
    echo "Snapshot not found: $SNAPSHOT_NAME" >> "$LOG"
  fi
  rm -f "$RESTORE_FLAG"
fi

echo "Launching RPG1 ($(date))" >> "$LOG"
echo "LD_LIBRARY_PATH: $LD_LIBRARY_PATH" >> "$LOG"

# Map controller input (Start+Select quits back to menu)
if [ -n "$GPTOKEYB" ]; then
  $GPTOKEYB "frt_3.4.5" -c "$GAMEDIR/RPG1.gptk" &
  echo "gptokeyb started with RPG1.gptk" >> "$LOG"
else
  echo "GPTOKEYB not available" >> "$LOG"
fi

$ESUDO "$GODOT_RUNTIME" --main-pack "$GAMEDIR/game.pck" 2>&1 | tee -a "$LOG"

# Cleanup
$ESUDO kill -9 $(pidof gptokeyb2) 2>/dev/null
[ -n "$(type -t pm_finish)" ] && pm_finish
