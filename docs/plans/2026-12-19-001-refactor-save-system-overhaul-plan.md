---
title: "refactor: Save System Overhaul — SaveManager, Distributed Restore, Deferred Saves"
type: refactor
status: active
date: 2026-12-19
origin: ~/source/claude/RPG.1/2026-12-19-save-system-improvements-brainstorm.md
design: docs/designs/2026-12-19-save-system-overhaul-design.md
slicing_approach: vertical
---

# refactor: Save System Overhaul

## Overview

Centralize the game's save/load coordination into a SaveManager autoload singleton. Replace scattered direct-write calls with dirty flags and coordinated flushes. Replace Area.gd's 70-line string-class dispatch with distributed `restore(data)` methods on each Persist node. Fix all known save coverage gaps and bugs.

## Problem Statement

The save system evolved organically — 5 subsystems write independently, save triggers are scattered across 15+ call sites via fragile `get_tree().get_nodes_in_group("World")[0]` lookups, and there's no coordination. This causes:

- **Redundant I/O**: Quest delivery saves the scene 2-3 times in a single operation. Inventory saves on every mutation — giving 3 quest reward items triggers 4 `save_inventory()` calls.
- **Missing saves**: `consume_item()` (`Inventory.gd:139`), `set_muon_pearls()` (`Inventory.gd:44`), `set_max_muon_pearls()` (`Inventory.gd:54`) don't persist. PlayerStats only saves on scene transitions.
- **Fragile coupling**: 11+ bare `get_tree().get_nodes_in_group("World")[0].save_scene()` calls that crash if no world is loaded.
- **Maintenance burden**: Adding a new Persist node type requires editing Area.gd's `load_scene()` string-class dispatch (`Area.gd:32-106`).
- **Data corruption**: `update_scene()` (`Area.gd:108-127`) reverses node order on each call via `pop_back()`.

## Proposed Solution

A SaveManager autoload singleton that owns the "when" and "where" of persistence, while each node type owns its own "what" via a `save()`/`restore()` contract. (See brainstorm: `~/source/claude/RPG.1/2026-12-19-save-system-improvements-brainstorm.md`)

## Technical Approach

### Architecture

```
SaveManager (new autoload, position 4 — after WorldStats, before Inventory)
├── get_save_path(name: String) -> String     # centralized path resolution
├── safe_read_json_lines(path: String) -> Array  # error-handled JSON reading
├── safe_write_json_lines(path: String, data: Array)  # error-handled writing
├── mark_dirty(subsystem: String)              # flag subsystem for save
├── save_all()                                 # flush all dirty subsystems
├── save(subsystem: String)                    # flush one subsystem
├── load_all()                                 # load in correct order
└── dirty_flags: Dictionary                    # tracks which subsystems need save
```

**Persist Node Contract** (extended):
```gdscript
func save() -> Dictionary:              # existing — returns serializable dict
func restore(data: Dictionary) -> void:  # new — applies saved state
```

**Area.gd Simplified load_scene()**:
```gdscript
func load_scene():
    var lines = SaveManager.safe_read_json_lines(save_file)
    for node_data in lines:
        var node = get_node_or_null(node_data.get("path", ""))
        if node == null:
            continue
        if node.has_method("restore"):
            node.restore(node_data)
        if node.has_method("match_dimension"):
            node.match_dimension(WorldStats.DIMENSION)
```

### Implementation Phases

#### Phase 1: SaveManager Foundation + Bug Fixes

Create the SaveManager autoload and fix all known bugs, without changing the save coordination pattern yet. After this phase, the game saves/loads correctly with SaveManager providing utility functions and the existing direct-write pattern still in place.

**Tasks:**
1. Create `SaveManager.gd` autoload with:
   - `get_save_path(name: String) -> String` — replaces duplicated path logic
   - `safe_read_json_lines(path: String) -> Array` — wraps File.open + parse_json with error handling
   - `safe_write_json_lines(path: String, data: Array)` — wraps File.open + to_json with error handling
   - `delete_save_slot(slot: int)` — centralized save deletion
2. Register SaveManager in `project.godot` autoloads at position 4 (after WorldStats, before Inventory)
3. Fix `update_scene()` pop_back() bug (`Area.gd:108-127`) — use forward iteration instead of reverse pop
4. Fix missing save calls:
   - `consume_item()` (`Inventory.gd:139-143`) — add save_inventory()
   - `set_muon_pearls()` (`Inventory.gd:44-46`) — add save_inventory()
   - `set_max_muon_pearls()` (`Inventory.gd:54-56`) — add save_inventory()
5. Migrate Area.gd's file I/O to use SaveManager's safe read/write helpers
6. Migrate subsystem file I/O (Inventory, PlayerStats, WorldStats, QuestSystem) to use SaveManager helpers

**Affected files:**
- `SaveManager.gd` (new)
- `project.godot` (autoload registration)
- `World/AreaUtils/Area.gd` (update_scene fix, use SaveManager I/O)
- `Inventory/Inventory.gd` (missing saves, use SaveManager I/O)
- `PlayerStats/PlayerStats.gd` (use SaveManager I/O)
- `World/WorldStats.gd` (use SaveManager I/O)
- `QuestSystem/QuestSystem.gd` (use SaveManager I/O)

**Testing checkpoint:** Game saves and loads correctly. `update_scene()` no longer reverses node order. `consume_item()`, `set_muon_pearls()`, `set_max_muon_pearls()` all persist. Corrupted save files logged and skipped instead of crashing.

---

#### Phase 2: Distributed Restore

Add `restore(data)` to all Persist node types. Simplify Area.gd's `load_scene()` from 70-line class dispatch to a simple loop. After this phase, adding new Persist node types no longer requires editing Area.gd.

**Tasks:**
1. Add `restore(data: Dictionary)` to each Persist node type, extracting logic from Area.gd's `load_scene()`:

   **Actions (9 types):**
   - `Utils/Actions/ChestAction.gd` — emit "opened" if `active == false`
   - `Utils/Actions/LockAction.gd` — emit "unlocked" if `active == false` and accessible
   - `Utils/Actions/CompletedQuestAction.gd` — call set_quest()
   - `Utils/Actions/CompleteMultipleQuestAction.gd` — call set_quest()
   - `Utils/Actions/GiveQuestAction.gd` — set properties
   - `Utils/Actions/GiveMultipleQuestAction.gd` — set properties
   - `Utils/Actions/InProgressQuestAction.gd` — set properties
   - `Utils/Actions/SpeechAction.gd` — set properties
   - `Utils/Actions/CutsceneTriggerAction.gd` — set properties

   **Controllers (2 types):**
   - `Utils/Controllers/SpawnController.gd` — spawn units + restart timer
   - `Utils/Controllers/ProximitySpawnController.gd` — restart timer

   **Receivers (9 types):**
   - `Utils/Receivers/RemoveNodeReceiver.gd` — if triggered, remove_node
   - `Utils/Receivers/AddNodeReceiver.gd` — if triggered, add_node + handle portal
   - `Utils/Receivers/FloorSwitchReceiver.gd` — if triggered, replay switch signal
   - `Utils/Receivers/ModifyPropertyReceiver.gd` — if triggered, apply_modification
   - `Utils/Receivers/TriggerFromItemsInInventoryReceiver.gd` — set properties
   - `Utils/Receivers/TriggerFromItemReceivedReceiver.gd` — set properties
   - `Utils/Receivers/TriggerFromItemFabricatedReceiver.gd` — set properties
   - `Utils/Receivers/RunFunctionReceiver.gd` — set properties
   - `Utils/Receivers/SaveNode.gd` — set properties

   **World Objects (6 types):**
   - `World/Objects/Rocks/MineRock.gd` — if `active == false`, remove_rock()
   - `World/Objects/Forage/ForageWorldComponent.gd` — forage/regrow based on time_remaining
   - `World/Objects/Forage/ForageLayerComponent.gd` — grow() or disable, restart timer
   - `World/Objects/Crops/CropWorldComponent.gd` — set growth stage + start timer
   - `World/Objects/Minerals/MineralDepositWorldComponent.gd` — if depleted, handle depletion
   - `World/Objects/Buildings/HutDoor.gd` — set properties

   **Other (4 types):**
   - `World/AreaUtils/Forage.gd` — set properties
   - `Utils/Overlap/Trigger.gd` — set properties
   - `Utils/Overlap/CutSceneTrigger.gd` — set properties

2. Simplify Area.gd `load_scene()` to the loop pattern (see Architecture section above)

3. Remove all class-name string matching from Area.gd

**Affected files:**
- `World/AreaUtils/Area.gd` (simplified load_scene)
- All 30 Persist node files listed above (add restore method)

**Testing checkpoint:** Every area loads correctly with the new restore() pattern. Save → modify → reload round-trips work for each Persist type. No string-class dispatch remains in Area.gd.

---

#### Phase 3: Deferred Saves with Dirty Flags

Replace immediate save calls with `mark_dirty()`. Add coordinated flush points. After this phase, redundant saves are eliminated — a quest that gives 3 items triggers one save at the end, not 4.

**Tasks:**
1. Add dirty flag infrastructure to SaveManager:
   ```gdscript
   var _dirty: Dictionary = {}
   
   func mark_dirty(subsystem: String) -> void:
       _dirty[subsystem] = true
   
   func save_all() -> void:
       if _dirty.get("player_stats", false): PlayerStats.save_stats()
       if _dirty.get("scene", false): _save_current_scene()
       if _dirty.get("inventory", false): Inventory.save_inventory()
       if _dirty.get("quest", false): QuestSystem.save_quest_progress()
       if _dirty.get("world_stats", false): WorldStats.save_stats()
       _dirty.clear()
   ```

2. Replace direct save calls in Inventory.gd (9 internal callers) with `SaveManager.mark_dirty("inventory")`

3. Replace direct save calls in QuestSystem.gd with `SaveManager.mark_dirty("quest")`. Remove internal `save_scene()` and `save_inventory()` calls from `save_quest_progress()`.

4. Replace scattered `save_scene()` calls across 11 call sites with `SaveManager.mark_dirty("scene")` or `SaveManager.save_all()` at flush points

5. Wire flush points:
   - `Game.unmount_scene()` → `SaveManager.save_all()` (replaces 3 separate save calls)
   - `Game.mount_scene()` → `SaveManager.mark_dirty("world_stats")` + flush
   - `CutSceneController.cut_scene_finished()` → `SaveManager.save_all()`
   - Quest delivery completion → `SaveManager.save_all()`

6. Add PlayerStats dirty tracking — health/XP/level changes → `SaveManager.mark_dirty("player_stats")`

**Affected files:**
- `SaveManager.gd` (dirty flags, save_all, flush logic)
- `Inventory/Inventory.gd` (replace 9+ save calls with mark_dirty)
- `QuestSystem/QuestSystem.gd` (replace save calls with mark_dirty)
- `QuestSystem/Objectives/QuestSlayObjective.gd` (mark_dirty)
- `QuestSystem/Objectives/QuestFabricateItemObjective.gd` (mark_dirty)
- `PlayerStats/PlayerStats.gd` (mark_dirty on mutations)
- `Game.gd` (save_all at transition points)
- `CutScenes/Controllers/CutSceneController.gd` (save_all at cutscene end)
- `World/Objects/Switches/FloorSwitch.gd` (mark_dirty)
- `World/Objects/Crops/CropWorldComponent.gd` (mark_dirty)
- `Utils/Receivers/RemoveNodeReceiver.gd` (mark_dirty)
- `Utils/Actions/CompleteMultipleQuestAction.gd` (mark_dirty)
- `Utils/Actions/Actions.gd` (mark_dirty)
- `CutScenes/Controllers/GuardPassController.gd` (mark_dirty)

**Testing checkpoint:** Quest delivery triggers exactly one save per subsystem. Inventory mutations during batch operations save once. PlayerStats persists health changes. No save data lost — verify with save/reload at every game checkpoint.

---

#### Phase 4: Polish & Hardening

Error recovery, logging, and cleanup.

**Tasks:**
1. Add structured error logging to SaveManager (warning on corrupted files, error on write failure)
2. Add save file version header for future format migration
3. Validate load order correctness (ensure subsystems load before anything that depends on them)
4. Clean up any remaining direct `File` usage in subsystems
5. Move `update_scene()` to SaveManager (centralize cross-scene save mutation)
6. Consider optional auto-save timer as safety net

**Affected files:**
- `SaveManager.gd` (error handling, versioning, update_scene)
- Subsystem files (remove any remaining direct File usage)

**Testing checkpoint:** Corrupted save files handled gracefully (logged, skipped). Version header present in all save files. Game runs clean with no save-related errors in debug output.

## Alternative Approaches Considered

1. **Targeted Fixes Only** — Fix specific bugs without architectural changes. Rejected because it leaves the redundant-save spaghetti and 70-line class dispatch in place. (See brainstorm)
2. **Deferred Saves Only (No Load Refactor)** — Central coordination without touching load path. Rejected because the brittle class-name dispatch is the biggest maintenance burden. (See brainstorm)

## System-Wide Impact

### Interaction Graph

SaveManager inserts between mutation callers and file I/O:
- Mutation (pick_up_item, quest deliver, enemy kill) → `mark_dirty()` (no I/O)
- Flush point (scene transition, cutscene end) → `save_all()` → subsystem save methods → `safe_write_json_lines()`
- Load: `MainMenu.load_game()` → `SaveManager.load_all()` → subsystem load methods → `safe_read_json_lines()`

### Error & Failure Propagation

Currently: File.open() failure returns silently, parse_json() on bad data returns null → null pointer crash on key access. After: SaveManager's safe helpers return empty arrays on failure, log warnings, game continues with defaults.

### State Lifecycle Risks

Deferred saves introduce a window where in-memory state diverges from disk. If the game crashes between mutation and flush, that change is lost. Mitigated by flush points at every significant boundary (scene transitions, quest milestones). Current behavior already has this risk for PlayerStats.

### API Surface Parity

All save entry points consolidate to SaveManager. Subsystem `.save_*()` methods still exist but are called only by SaveManager, not by external callers.

## Acceptance Criteria

### Functional Requirements

- [ ] SaveManager autoload exists and loads in correct position
- [ ] All file I/O goes through SaveManager's safe helpers
- [ ] `consume_item()`, `set_muon_pearls()`, `set_max_muon_pearls()` persist correctly
- [ ] `update_scene()` no longer reverses node order
- [ ] All 30 Persist nodes have `restore(data)` methods
- [ ] Area.gd `load_scene()` uses restore() loop, no string-class dispatch
- [ ] Mutations use `mark_dirty()`, not direct save calls
- [ ] Flush points at scene transitions, cutscene ends, quest delivery
- [ ] Corrupted save files logged and skipped, not crashed on
- [ ] Game saves and loads correctly across all areas

### Quality Gates

- [ ] Manual save/load testing across multiple game areas
- [ ] Fresh start (no save files) works correctly
- [ ] Save → load → verify for each Persist node type
- [ ] No save-related errors in debug output during normal play

## Dependencies & Prerequisites

- RPG-47 (quest system foundations) — merged (PR #29)
- No external dependencies — pure GDScript refactor

## Risk Analysis & Mitigation

| Risk | Likelihood | Impact | Mitigation |
|------|-----------|--------|------------|
| Breaking save/load for a Persist type during restore() migration | Medium | High | Test each type individually |
| Missing a save caller during deferred migration | Medium | Medium | Grep for all save calls; verify none remain after Phase 3 |
| Autoload order causing initialization issues | Low | High | SaveManager after WorldStats, before Inventory; test early |
| Deferred save losing data on crash | Low | Low | Flush at every boundary; same risk as current PlayerStats |

## Sources & References

### Origin

- **Brainstorm:** [~/source/claude/RPG.1/2026-12-19-save-system-improvements-brainstorm.md] — Key decisions: SaveManager autoload, distributed restore, deferred saves, no backward compatibility
- **Research:** [~/source/claude/RPG.1/2026-12-19-save-system-research.md] — Full save system analysis

### Internal References

- Save system core: `World/AreaUtils/Area.gd:32-127`
- Inventory saves: `Inventory/Inventory.gd:30-98`
- Quest saves: `QuestSystem/QuestSystem.gd:50-109`
- Scene transition saves: `Game.gd:19-37`
- Design: `docs/designs/2026-12-19-save-system-overhaul-design.md`

### Related Work

- PR #29: RPG-47 quest system foundations (merged)
