# Design Discussion: Save System Overhaul

**Date:** 2026-12-19
**Feature:** Centralize save/load coordination with SaveManager autoload, distributed restore, and deferred saves

## Current State

Five subsystems independently write JSON files to `user://Saves/{0,1,2}/`:

- **Area.gd** (`World/AreaUtils/Area.gd`) — per-scene world state via "Persist" group nodes. Each node implements `save()` returning a dictionary. `load_scene()` is a 70-line string-class dispatch that matches on `node_data["class"]` to restore each type.
- **QuestSystem.gd** — quest progress via "QuestPersist" group nodes.
- **Inventory.gd** — items, gold, muon pearls. Saves on every mutation (9 call sites).
- **PlayerStats.gd** — health, XP, level. Only saves on scene transitions.
- **WorldStats.gd** — dimension, spawn position, last scene.

Save triggers are scattered: `get_tree().get_nodes_in_group("World")[0].save_scene()` appears 15+ times across the codebase. No error handling on file I/O. `update_scene()` has a bug that reverses node order via `pop_back()`.

Key files:
- `World/AreaUtils/Area.gd` — save_scene(), load_scene(), update_scene()
- `Game.gd` — unmount_scene(), mount_scene() orchestrate saves during transitions
- `Inventory/Inventory.gd` — 9 save_inventory() call sites
- `PlayerStats/PlayerStats.gd` — save_stats() / load_stats()
- `World/WorldStats.gd` — save_stats() / load_stats()
- `QuestSystem/QuestSystem.gd` — save_quest_progress() / load_quest_progress()

## Patterns to Follow

- **Autoload singletons** (`SignalBus`, `PlayerStats`, `WorldStats`, `Inventory`, `QuestSystem`, `UI`, `TransitionLayer`, `GlobalCutscenes`) — SaveManager follows this established pattern.
- **Signal-driven coupling** via SignalBus — SaveManager should use signals where appropriate (e.g., `SignalBus.emit_signal("save_requested")`).
- **Persist group convention** — nodes in the "Persist" group already implement `save() -> Dictionary`. Adding `restore(data: Dictionary)` extends this existing contract.
- **JSON-lines file format** — each line is one `to_json(dict)` call. This format is working and doesn't need to change.
- **Resource-based items** — Inventory items are `.tres` Resources, referenced by `resource_path` in save data.

## Desired End State

1. **SaveManager autoload** sits between WorldStats and Inventory in the autoload chain. It owns:
   - Path resolution (`get_save_path(name) -> String`)
   - Safe JSON I/O (`safe_read_json_lines(path)`, `safe_write_json(path, data)`)
   - Dirty flags per subsystem (`mark_dirty(subsystem)`)
   - Coordinated flush (`save_all()` replaces scattered save calls)
   - Coordinated load (`load_all()` with explicit ordering)

2. **Each Persist node** has a `restore(data: Dictionary)` method alongside its existing `save()`. Area.gd's `load_scene()` becomes a simple loop: parse → find node → call `node.restore(data)`.

3. **Mutations mark dirty** instead of immediately saving. Flush points: scene transitions, quest milestones, cutscene ends.

4. **All subsystems** use SaveManager for file I/O instead of direct `File` calls.

## Design Decisions

- **SaveManager autoload position**: After WorldStats (position 4), before Inventory (position 5). It needs to be available to all subsystems that mark dirty. (Decided during brainstorming)
- **Backward compatibility not required**: Game is in development, existing saves can break. (Decided during brainstorming)
- **Distributed restore()**: Each Persist node implements its own restore logic, replacing Area.gd's class-name dispatch. (Decided during brainstorming)
- **Deferred saves with dirty flags**: Mutations call `SaveManager.mark_dirty()` instead of writing to disk immediately. (Decided during brainstorming)
- **Keep JSON-lines format**: The format works fine; the problem is coordination, not serialization.
- **Keep "Persist" and "QuestPersist" groups**: The group-based discovery pattern is sound.

## Open Questions

- **Auto-save timer**: Should SaveManager include a periodic flush timer (e.g., every 60s) as a safety net? Deferred to Phase 3 implementation.
- **SaveManager autoload position edge case**: Does any subsystem need to call `mark_dirty()` during its own `_ready()`? If so, SaveManager must load before it.

## Testing Strategy

- Manual testing via running the game: save, quit, reload, verify state.
- Debug print statements to verify save timing and dirty flag behavior.
- Test each Persist node type's save/restore round-trip by saving, modifying, restoring.
- Verify no data loss during scene transitions, quest delivery, cutscene completion.
- Delete save files and verify fresh start works correctly.
