---
title: "feat: Quest System Structure Overhaul"
type: feat
status: active
date: 2026-12-19
slicing_approach: vertical
origin: docs/brainstorms/2026-12-19-quest-system-structure-brainstorm.md
design: docs/designs/2026-12-19-quest-system-structure-design.md
---

# feat: Quest System Structure Overhaul

## Overview

Add a prerequisite/dependency graph, declarative quest chaining via `next_quests` on Quest.gd, parent-child sub-quest relationships, and quest type categorization to the quest system. This is Phase 2 from the quest system improvements brainstorm — the structural foundation that makes it straightforward to collaboratively build storylines and translate them into quest chains.

## Problem Statement

Quest chains are wired imperatively through NPC Action nodes (`follow_up_quest` on CompletedQuestAction) scattered across world scene files. There is no prerequisite system — sequencing is manual via cutscene triggers. Sub-quests use an `is_multiple_quest_part` flag to hide from the log rather than a proper parent-child relationship. No formal quest categories exist beyond naming conventions. 11 of 20 quests aren't registered in QuestSystem.tscn at all.

This makes it difficult to reason about quest flow, build complex chains, or add side quests without extensive manual scene wiring.

## Proposed Solution

Move chain/prerequisite logic onto Quest.gd so quest relationships are visible in one place. Add Resource-based prerequisites that can gate quests on other quest completion, player level, or item ownership. Replace the `is_multiple_quest_part` flag with explicit `parent_quest` references. Pre-instance all quests in QuestSystem.tscn as the single source of truth.

## Technical Approach

### Architecture

**Quest.gd** gains four new exports:
- `quest_type: int` — enum (MAIN = 0, SIDE = 1)
- `next_quests: Array[PackedScene]` — quests to make available after this one is delivered
- `parent_quest: PackedScene` — link to parent quest for sub-quest grouping
- `prerequisites: Array[Resource]` — QuestPrerequisite resources that must all be satisfied

**QuestPrerequisite** (new Resource base class) with three concrete types:
- `QuestDeliveredPrerequisite` — `export var quest: PackedScene`; checks if the referenced quest is in the Delivered container
- `QuestLevelPrerequisite` — `export var required_level: int`; checks `PlayerStats.playerLevel`
- `QuestItemPrerequisite` — `export var item: Resource`; checks `Inventory.has_item()`

**QuestSystem.gd** changes:
- `evaluate_prerequisites(quest) -> bool` — returns true if all prerequisites are met
- `_on_quest_delivered(quest)` — iterates `quest.next_quests`, evaluates prerequisites, makes eligible quests startable; checks if quest has a parent and auto-completes parent when all children delivered
- `get_startable_quests() -> Array` — returns available quests whose prerequisites are met

**Chain advancement is event-driven:** Quest delivery triggers `_on_quest_delivered()` which evaluates `next_quests`. Level and item prerequisite re-evaluation listens to `PlayerStats.player_level_changed` and `SignalBus.TriggerFromItemReceived`.

**`next_quests` makes quests available, not auto-started.** The player still interacts with an NPC or trigger to start the quest.

### Implementation Phases

#### Phase 1: Quest Data Model + Prerequisite System

Add new properties to Quest.gd and create the prerequisite Resource types. Wire prerequisite evaluation into QuestSystem.

**Tasks:**
1. Add `quest_type` enum and export to `Quest.gd`
2. Add `next_quests: Array[PackedScene]` export to `Quest.gd`
3. Add `parent_quest: PackedScene` export to `Quest.gd`
4. Add `prerequisites: Array[Resource]` export to `Quest.gd`
5. Create `QuestPrerequisite.gd` base Resource class with `evaluate() -> bool` virtual method
6. Create `QuestDeliveredPrerequisite.gd` — checks if referenced quest is in Delivered
7. Create `QuestLevelPrerequisite.gd` — checks PlayerStats.playerLevel
8. Create `QuestItemPrerequisite.gd` — checks Inventory.has_item()
9. Add `evaluate_prerequisites(quest) -> bool` to `QuestSystem.gd`
10. Register new classes in `project.godot`

**Affected files:**
- `QuestSystem/Quest.gd` — new exports
- `QuestSystem/Prerequisites/QuestPrerequisite.gd` (new)
- `QuestSystem/Prerequisites/QuestDeliveredPrerequisite.gd` (new)
- `QuestSystem/Prerequisites/QuestLevelPrerequisite.gd` (new)
- `QuestSystem/Prerequisites/QuestItemPrerequisite.gd` (new)
- `QuestSystem/QuestSystem.gd` — prerequisite evaluation
- `project.godot` — class registration

**Testing checkpoint:** Create a prerequisite resource in the editor, attach it to a quest, verify `evaluate_prerequisites()` correctly gates quest availability based on level, item, or quest-delivered conditions.

#### Phase 2: Chain Advancement + Parent-Child Completion

Wire quest delivery to advance chains and auto-complete parent quests.

**Tasks:**
1. Add `_on_quest_delivered(quest)` handler to `QuestSystem.gd` — iterates `next_quests`, resolves each via `find_by_scene()`, evaluates prerequisites, marks eligible quests as startable
2. Connect Quest `delivered` signal to `_on_quest_delivered()` when quests are started
3. Add parent-child completion logic — when a quest with `parent_quest` is delivered, check if all quests sharing that `parent_quest` are delivered; if so, auto-complete the parent
4. Add signal listeners for prerequisite re-evaluation: `PlayerStats.player_level_changed` and `SignalBus.TriggerFromItemReceived` trigger re-evaluation of available quests
5. Update `Quest.save()` to persist `quest_type` (for future quest log filtering)
6. Verify save/load round-trips correctly with new quest properties (chain state, parent references resolve after load)

**Affected files:**
- `QuestSystem/QuestSystem.gd` — chain advancement, parent completion, signal listeners
- `QuestSystem/Quest.gd` — save() update

**Testing checkpoint:** Set up a quest chain A -> B -> C using `next_quests`. Deliver A, verify B becomes available. Add a level prerequisite to C, verify it blocks until level is met. Set up parent-child: deliver all children, verify parent auto-completes. Save/load mid-chain, verify chain state persists.

#### Phase 3: Migration + Registration

Pre-instance all quests in QuestSystem.tscn, migrate existing chains to `next_quests`, and migrate sub-quests to `parent_quest`.

**Tasks:**
1. Add all 11 missing side quests to QuestSystem.tscn's Available container
2. Set `quest_type = MAIN` on all MQ_01_* quests, `quest_type = SIDE` on others
3. Migrate 5 `follow_up_quest` wirings from Action nodes to `next_quests` on Quest.gd:
   - BillsFarm.tscn: 2 follow_up_quest references
   - TinyTown.tscn: 2 follow_up_quest references
   - CA1.tscn: 1 follow_up_quest reference
4. Migrate rescue quest sub-quests: set `parent_quest` on rescue-person-1/2/3 pointing to rescue-people-trapped-in-cave-ca
5. Remove `is_multiple_quest_part` flag usage (replaced by `parent_quest`)
6. Remove `follow_up_quest` from migrated Action nodes (keep the export for backward compat but clear the values)
7. Verify `GiveMultipleQuestAction` and `CompleteMultipleQuestAction` still work alongside new parent-child system during transition

**Affected files:**
- `QuestSystem/QuestSystem.tscn` — add 11 side quests, set quest_type on all
- `QuestSystem/Quests/*.tscn` — set next_quests, parent_quest, quest_type on each
- `World/Above/BillsFarm.tscn` — remove follow_up_quest from Actions
- `World/Above/TinyTown.tscn` — remove follow_up_quest from Actions
- `World/Caves/CA1.tscn` — remove follow_up_quest from Actions
- `QuestSystem/Quest.gd` — deprecate is_multiple_quest_part
- `Utils/Actions/CompleteMultipleQuestAction.gd` — verify compatibility

**Testing checkpoint:** Full playthrough of main quest chain MQ_01_0010 through MQ_01_0090, verifying each quest advances to the next via `next_quests`. Test rescue quest parent-child completion. Load an existing save, verify no regressions.

## Alternative Approaches Considered

1. **Chain definition on Actions** — Keep `follow_up_quest` on Action nodes but add array support. Rejected: chains scattered across NPC scenes are hard to reason about and maintain (see brainstorm).
2. **Separate chain Resource files** — Standalone Resources mapping quest IDs to successors. Rejected: adds indirection without clear benefit at this project's scale.
3. **On-demand quest registration** — Quests register when player discovers them. Rejected: prerequisite graph can't evaluate against undiscovered quests (see brainstorm).

## System-Wide Impact

### Interaction Graph

Quest delivery now triggers a chain: `Quest.delivered` signal -> `QuestSystem._on_quest_delivered()` -> evaluate `next_quests` prerequisites -> potentially make new quests available -> if sub-quest, check parent completion -> potentially auto-complete parent -> parent delivery triggers its own chain advancement.

### Error & Failure Propagation

`find_by_scene()` returns null if a PackedScene doesn't match any quest in QuestSystem. `_on_quest_delivered()` must handle null gracefully (push_warning, skip). Circular `next_quests` references would cause infinite loops — guard with a visited set during chain evaluation.

### State Lifecycle Risks

Chain advancement happens during `deliver()`, which is called from `CompletedQuestAction.interact()`. If the game crashes between delivery and the next save flush, the chain advancement (next quest becoming available) is lost. Mitigated by `SaveManager.mark_dirty("quest_system")` on delivery, which flushes at the next scene transition.

### API Surface Parity

- `QuestSystem.start()` — unchanged, but should check prerequisites before allowing start
- `QuestSystem.deliver()` — now also triggers chain advancement
- `QuestSystem.find_by_scene()` — unchanged, used more heavily for resolving PackedScene references
- `QuestSystem.evaluate_prerequisites()` — new public API
- `QuestSystem.get_startable_quests()` — new public API for UI/NPC quest bubble logic

## Acceptance Criteria

### Functional Requirements

- [ ] Quest.gd has `quest_type`, `next_quests`, `parent_quest`, `prerequisites` exports
- [ ] Three prerequisite types work: quest delivered, player level, item owned
- [ ] `evaluate_prerequisites()` correctly gates quest availability
- [ ] Delivering a quest makes its `next_quests` available (if prerequisites met)
- [ ] Parent quest auto-completes when all child quests are delivered
- [ ] All 20 quests pre-instanced in QuestSystem.tscn
- [ ] All existing quest chains migrated from `follow_up_quest` to `next_quests`
- [ ] Rescue sub-quests migrated from `is_multiple_quest_part` to `parent_quest`
- [ ] `quest_type` set on all quests (MAIN for MQ_01_*, SIDE for others)
- [ ] Save/load preserves chain state correctly
- [ ] No regressions in existing quest flow

### Quality Gates

- [ ] Full main quest chain playable MQ_01_0010 through MQ_01_0090
- [ ] Existing save files load without errors
- [ ] No new errors in Godot debug output beyond pre-existing warnings

## Dependencies & Prerequisites

- Save system overhaul (RPG-48) — merged, provides SaveManager.mark_dirty() for quest persistence
- Quest system foundations (RPG-47) — merged, provides quest_id validation, save persistence for all objective types

## Risk Analysis & Mitigation

| Risk | Impact | Mitigation |
|------|--------|------------|
| Circular next_quests references | Infinite loop on delivery | Guard with visited set in chain evaluation |
| Missing quest in QuestSystem.tscn | null from find_by_scene, chain breaks | push_warning on null, validate at startup |
| Save format change breaks existing saves | Players lose progress | New properties are additive; old saves have no next_quests/prerequisites, which defaults to empty arrays |
| GiveMultipleQuestAction conflicts with parent-child | Duplicate completion logic | Phase 3 tests both systems, deprecates old path only after verification |

## Future Considerations

- **Storyline authoring** — Follow-up brainstorm will design the workflow for collaboratively building storylines and translating them to quest chains and cutscenes, building on this structural foundation
- **Quest log improvements** (Phase 3 from original brainstorm) — quest_type enables filtering/grouping in the quest log
- **Quest failure/abandonment** (Phase 4 from original brainstorm) — new lifecycle states build on the prerequisite and chain systems

## Sources & References

### Origin

- **Brainstorm document:** [docs/brainstorms/2026-12-19-quest-system-structure-brainstorm.md](../brainstorms/2026-12-19-quest-system-structure-brainstorm.md) — Key decisions: full prerequisite graph, chains on Quest.gd, parent-child sub-quests, all quests in QuestSystem.tscn

### Internal References

- Quest data model: `QuestSystem/Quest.gd`
- Quest lifecycle: `QuestSystem/QuestSystem.gd`
- Chain wiring: `Utils/Actions/CompletedQuestAction.gd:48` (follow_up_quest emit)
- Multi-quest: `Utils/Actions/CompleteMultipleQuestAction.gd`, `Utils/Actions/GiveMultipleQuestAction.gd`
- Item resources pattern: `Inventory/Items/` (.tres files)
- Save system: `Utils/SaveManager.gd`

### Related Work

- Previous PRs: #29 (RPG-47 quest foundations), #30 (RPG-48 save system)
