# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Godot 3.x (GDScript) 2D action RPG set in a dual-dimension world (Red/Green) with an In-Between area. The player arrives from a parallel dimension and must seal dimensional breaches. NPCs, objects, and enemies can be dimension-specific.

## Engine & Build

- **Godot 3.x** (config_version=4), main scene: `Game.tscn`
- Resolution: 320x180 (pixel art, stretched)
- Export targets: Linux/X11 and Windows Desktop (see `export_presets.cfg`)
- No build system beyond Godot's editor — open `project.godot` in the Godot editor to run/export

## Architecture

### Autoload Singletons (load order matters)

1. **SignalBus** — Central pub/sub event bus (~35 signals). All cross-system communication goes through here.
2. **PlayerStats** — Health, XP, level, muon attunement. Level = floor(xp / 40) + 1. Muon attunement unlocks at level 5.
3. **WorldStats** — Tracks current dimension (Red/Green/Between), last loaded scene, player spawn position/direction.
4. **Inventory** — 20-slot array, gold (0-999), muon pearls (0-999). Items are Resource-based.
5. **QuestSystem** — Quest lifecycle: Available → Active → Completed → Delivered.
6. **UI** — UI state machine (TITLE, MAIN, OVERWORLD, CUTSCENE, CONTINUE). Manages TextBox, Backpack, QuestLog, etc.
7. **TransitionLayer** — Scene fade in/out effects.
8. **GlobalCutscenes** — Container for globally-accessible cutscene scenes.

### Key Patterns

- **Signal-driven coupling**: Systems communicate via `SignalBus` signals, not direct references.
- **Action/Receiver pattern**: `Utils/Actions/` define interaction behaviors (give quest, open chest, mine, etc.). `Utils/Receivers/` react to SignalBus events (spawn/remove nodes, modify properties, run functions).
- **State machines**: Player, NPCs, and enemies use enum-based state machines (MOVE/ROLL/ATTACK/PUSH/MINE for player).
- **Global script classes**: 58 registered classes in `project.godot` — use `class_name` for type-safe references across scenes.
- **JSON persistence**: Save/load uses "Persist" and "QuestPersist" groups. Save path: `user://Saves/{0,1,2}/{scene_name}.save`.

### World Structure

- `World/Above/` — Green dimension areas (A1–A15, FirstForest, BillsFarm, TinyTown)
- `World/Below/` — Red dimension areas (BA, BB, BC series, SerpentsLair dungeon)
- `World/InBetween/` — Transitional areas
- All area scenes extend `WorldScene` (via `World/AreaUtils/Area.gd`) which handles persistent node save/load.
- Dimension visibility: Objects/NPCs use `show_green`/`show_red` flags and `match_dimension()` to show/hide per dimension.

### Quest System

- Quests are `.tscn` scenes in `QuestSystem/Quests/`, naming convention: `MQ_01_XXXX` (main quest line).
- Each quest scene contains a `Quest` node with child `QuestObjective` nodes and optional `EnvironmentRewards`.
- **7 objective types**: Slay, DeliverItem, CollectItems, FabricateItem, Interact, OwnItem (+ base QuestObjective).
- Quests support multi-part chaining (`is_multiple_quest_part`) and auto-delivery (`auto_deliver`).

### Cutscene System

- `CutSceneController.gd` is the choreography engine — pops actions from a `choreography` array and executes them recursively.
- **27 action types**: ENTER, EXIT, MOVE_TO, DIALOGUE, GIVE_QUEST, DELIVER_QUEST, MOVE_CAMERA, WAIT, CUSTOM, etc.
- Actors can be the player (`actor_is_player`), Fabio (`actor_is_fabio`), or generic PackedScene references.
- Individual controller scripts in `CutScenes/Controllers/` customize choreography for specific story beats.

### Player & NPCs

- **Player** (`Player.gd`): KinematicBody2D, 5-state machine, AnimationTree with 8-direction blending.
- **NPCs** (`NPC/NPC.gd`): KinematicBody2D with customizable skin tone, hair, clothing. IDLE/WANDER/INTERACT states. Dimension-matched visibility.
- **Enemies** (`Enemies/`): VoidBlob, VoidMote, VoidLord (boss), Ghost, Bat, Slider. Each has IDLE/WANDER/CHASE/ATTACK states.

### Physics Layers

1-World, 2-Player, 3-HurtBoxes, 4-HitBoxes, 5-Enemies, 6-Boundaries, 7-Interactive, 8-PushObjects, 9-PlayerBarriers, 10-EnemyBarriers

### Device Deployment (RG35XX+)

The game can be deployed to an Anbernic RG35XX+ handheld over SSH/WiFi.

- `deploy/deploy.conf.example` — copy to `deploy/deploy.conf` (gitignored) and fill in device IP, paths
- `deploy/deploy.sh` — exports PCK and pushes to device via rsync
- `deploy/getlog.sh` — pulls the game's log file from the device for debugging
- `deploy/setup-device.sh` — first-time setup: creates port folder, copies launch script, runs initial deploy
- `deploy/port/` — PortMaster launch script and port.json (copied to device during setup)
- Godot CLI: `/Applications/Godot.app/Contents/MacOS/Godot` (3.4.4)

**After code changes:** run `./deploy/deploy.sh` to push. The user tests on the device manually. If they report a problem, run `./deploy/getlog.sh` and read `logs/device.log`.

## Conventions

- Item definitions are `Resource` (`.tres`) files in `Inventory/Items/`.
- Recipes are `Resource` files in `Crafting/Recipes/`.
- Effects are organized by target: `Effects/Emotes/`, `Effects/EnemyEffects/`, `Effects/ItemEffects/`, etc.
- Scene transitions use `TransitionLayer.scene_out()`/`scene_in()` with the `finished` signal.
- Dialogue uses `UI.TextBox.queue_text(text_array, speaker_name)`.
