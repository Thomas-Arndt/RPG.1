# Design Discussion: Quest System Structure Overhaul

**Date:** 2026-12-19
**Feature:** Add prerequisite graph, quest chaining, parent-child sub-quests, and quest type categorization

## Current State

Quest lifecycle is 4-state: Available -> Active -> Completed -> Delivered, managed by `QuestSystem.gd` with four `QuestContainer` children in `QuestSystem.tscn`.

**Quest data model** (`Quest.gd`): title, description, dialogue arrays, `is_multiple_quest_part` flag, `auto_deliver`, rewards (XP, gold, item children, environment rewards), `quest_id`. No chain references, no prerequisites, no type categorization.

**Chain wiring**: Done imperatively via `follow_up_quest: PackedScene` on `CompletedQuestAction` and `CompleteMultipleQuestAction` in NPC scene files. 5 wiring points across BillsFarm.tscn, TinyTown.tscn, and CA1.tscn.

**Sub-quests**: `is_multiple_quest_part = true` hides sub-quests from the quest log. `GiveMultipleQuestAction` starts a main quest + sub-quests together. `CompleteMultipleQuestAction` delivers the main quest when all sub-quests finish. No formal parent-child link on the Quest itself.

**Registration**: Only 9 MQ_01_* quests are pre-instanced in QuestSystem.tscn's Available container. 11 side quests exist as .tscn files but are NOT in QuestSystem.tscn.

## Patterns to Follow

- **Signal-driven architecture** via `SignalBus` for cross-system communication (established project pattern)
- **Export properties** for editor-visible configuration on nodes (Quest.gd, Action nodes)
- **Autoload singletons** for system-level state (QuestSystem, SaveManager, PlayerStats)
- **PackedScene references** for quest identity — existing pattern in `quest_reference` exports
- **SaveManager dirty flags** for deferred persistence (established in RPG-48)

## Desired End State

**Quest.gd** gains:
- `quest_type` enum export (MAIN, SIDE) for categorization
- `next_quests: Array[PackedScene]` for declarative chain advancement
- `parent_quest: PackedScene` for sub-quest grouping
- `prerequisites: Array[Resource]` pointing to QuestPrerequisite resources

**QuestPrerequisite** (new Resource subclass) with types:
- `QuestDeliveredPrerequisite` — requires a named quest in Delivered state
- `QuestLevelPrerequisite` — requires player at/above a level
- `QuestItemPrerequisite` — requires player owns a specific item

**QuestSystem.gd** gains:
- `evaluate_prerequisites(quest)` — checks all prerequisites for a quest
- `on_quest_delivered(quest)` — after delivery, evaluates `next_quests` and makes eligible ones available
- `get_available_for_start()` — returns quests whose prerequisites are met
- `check_parent_completion(quest)` — after sub-quest delivery, checks if parent's children are all delivered

**QuestSystem.tscn** updated:
- All 20 quest scenes pre-instanced under Available
- Side quests organized alongside main quests (naming convention distinguishes them)

**Migration**: Existing `follow_up_quest` on Actions continues to work during transition. New `next_quests` on Quest.gd is additive. Once all chains are on Quest.gd, `follow_up_quest` on Actions can be deprecated.

## Design Decisions

1. **Prerequisites are Resource files** (decided during brainstorming) — Each prerequisite type is a Resource subclass with exports. Quests reference an array of them. Resources are lightweight, editor-friendly, and already the pattern for items/recipes in this project.

2. **Chain advancement is event-driven** — When a quest is delivered, QuestSystem checks its `next_quests` and evaluates prerequisites. No polling or per-frame checks.

3. **Parent-child via PackedScene reference** — `parent_quest: PackedScene` on Quest.gd. QuestSystem auto-completes parent when all children with that parent are delivered. Replaces `is_multiple_quest_part` flag.

4. **Backward-compatible migration** — Action-based `follow_up_quest` and `is_multiple_quest_part` continue working. New properties are additive. Migration is incremental per-quest.

5. **Quest type as enum, not container** — `quest_type` is a property on Quest.gd, not a separate container node. All quests stay in the same Available/Active/Completed/Delivered containers.

## Open Questions

1. **Prerequisite evaluation timing for non-quest conditions** — Quest-delivered prerequisites are checked on delivery events. Level and item prerequisites need a trigger: check on scene load? On inventory change? On level up? Recommendation: signal-driven — listen to `PlayerStats.player_level_changed` and `SignalBus.TriggerFromItemReceived` to re-evaluate.

2. **Should `next_quests` auto-start or just make available?** — Recommendation: make available only. The player still needs to interact with an NPC or trigger to start the quest. This keeps the existing NPC interaction flow intact.

## Testing Strategy

- Manual testing in-game: create a test quest chain (A -> B -> C) with prerequisites, verify advancement
- Verify existing quest chains still work with Action-based follow_up_quest
- Test parent-child: start multi-part quest, complete sub-quests, verify parent auto-completes
- Test save/load: start quest chain, save, reload, verify chain state persists
- Test prerequisite types: level gate, item gate, quest dependency
