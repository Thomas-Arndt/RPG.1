# Quest System Structure Brainstorm

**Date:** 2026-12-19
**Status:** Accepted
**Origin:** [Quest System Improvements Brainstorm](../../docs/brainstorms/) Phase 2

## What We're Building

A structural overhaul of the quest system (Phase 2 from the original brainstorm) that adds a prerequisite/dependency graph, proper quest chaining with `next_quests` on Quest.gd, parent-child sub-quest relationships, and quest type categorization. This is the foundation that will make it straightforward to collaboratively build a storyline and translate it into quest chains and cutscenes in a follow-up brainstorm.

### Current State

- 4-state lifecycle: Available -> Active -> Completed -> Delivered
- Quest chains wired imperatively through NPC Action nodes (`follow_up_quest` on CompletedQuestAction), not on the quests themselves
- `is_multiple_quest_part` flag hides sub-quests from log instead of proper parent-child relationship
- No prerequisite system; sequencing is manual via cutscene triggers and environment rewards
- No formal quest categories; only MQ_01_* naming convention distinguishes main from side quests
- Side quests not pre-instanced in QuestSystem.tscn, only referenced from world scenes
- Cross-scene chaining requires environment rewards as intermediaries

### Target State

- Quests declare their own chain relationships via `next_quests` array
- Full prerequisite graph: quest dependencies, player level, item ownership
- Parent-child sub-quest structure replaces `is_multiple_quest_part` flag
- `quest_type` enum (MAIN, SIDE, etc.) for filtering and display
- All quests pre-instanced in QuestSystem.tscn as single source of truth
- QuestSystem handles chain advancement and prerequisite evaluation centrally

## Why This Approach

**Quest-centric data model** — Moving chain/prerequisite logic onto Quest.gd (instead of NPC Action nodes) means quest relationships are visible in one place. When building a storyline later, you can open QuestSystem.tscn and see the full quest graph without hunting through dozens of NPC scene files.

**Single source of truth** — All quests in QuestSystem.tscn ensures the prerequisite graph can always evaluate conditions against the full quest catalog, not just quests the player has discovered.

## Key Decisions

1. **Prerequisites: Full dependency graph** — Quest can require multiple conditions: other quests delivered, player level, items owned. Not just linear chains.

2. **Chain definition: On the Quest itself** — Quest.gd gets a `next_quests` array. When a quest is delivered, QuestSystem automatically makes those quests available. Chain logic lives with quest data.

3. **Quest categories: Enum property** — `quest_type` export enum (MAIN, SIDE, etc.) on Quest.gd for programmatic filtering and quest log grouping.

4. **Sub-quests: Parent-child relationship** — Quest.gd gets a `parent_quest` reference. Sub-quests grouped under parent in the log. QuestSystem auto-completes parent when all children delivered. Replaces `is_multiple_quest_part` flag.

5. **Registration: All in QuestSystem.tscn** — All quests pre-instanced for full prerequisite visibility and easy auditing. Side quests that aren't currently in QuestSystem.tscn need to be added.

6. **Scope: Structure only** — Storyline authoring workflow and quest content are a separate follow-up brainstorm after this structural work ships.

## Prerequisite Types

| Type | Condition | Example |
|------|-----------|---------|
| `quest_delivered` | Named quest must be in Delivered state | "Complete 'Armed to the Wooden Teeth' before 'Lay of the Land'" |
| `player_level` | Player must be at or above a level | "Must be level 5 to start muon attunement quests" |
| `item_owned` | Player must have a specific item | "Must own pickaxe to start mining quests" |

Prerequisites are AND-combined: all conditions must be met for the quest to become available.

## Migration Path

Existing quests and their Action-based `follow_up_quest` wiring continue to work during migration. New `next_quests` and prerequisites are additive. Once all chains are migrated to Quest.gd properties, the Action-based `follow_up_quest` can be deprecated.

## Open Questions

1. **Prerequisite evaluation timing** — Should prerequisites be checked continuously (every frame/tick) or only at specific moments (scene load, quest delivery, inventory change)? Signal-driven evaluation at relevant moments seems sufficient.
2. **Quest log display** — Should locked quests (prerequisites not met) appear in the quest log? Deferred to Phase 3 (player-facing features).
3. **Backward compatibility** — Migrating existing `follow_up_quest` wiring to `next_quests`: do it all at once or incrementally per-quest? Incremental is safer.

## Resolved Questions

- Registration model: All in QuestSystem.tscn (full visibility)
- Chain definition: On Quest.gd, not on Action nodes
- Prerequisite complexity: Full dependency graph (quest + level + item)
- Quest categories: Enum property on Quest.gd
- Sub-quest model: Parent-child replaces is_multiple_quest_part
- Scope boundary: Structure now, storyline authoring later
