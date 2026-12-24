extends Node

onready var available_quests = $Available
onready var active_quests = $Active
onready var completed_quests = $Completed
onready var delivered_quests = $Delivered

func _ready():
	_validate_quest_ids()
	PlayerStats.connect("player_level_changed", self, "_on_prerequisites_changed")
	SignalBus.connect("TriggerFromItemReceived", self, "_on_prerequisites_changed")

func reset():
	for quest in active_quests.get_children():
		active_quests.remove_child(quest)
		available_quests.add_child(quest)
	for quest in completed_quests.get_children():
		completed_quests.remove_child(quest)
		available_quests.add_child(quest)
	for quest in delivered_quests.get_children():
		delivered_quests.remove_child(quest)
		available_quests.add_child(quest)

func _validate_quest_ids():
	var seen = {}
	for quest in available_quests.get_children():
		var id = quest.quest_id if not quest.quest_id.empty() else quest.name
		if seen.has(id):
			push_warning("Duplicate quest_id: " + id)
		seen[id] = true

func find_available(reference: Quest):
	return available_quests.find(reference)

func find_by_scene(scene: PackedScene) -> Quest:
	for quest in available_quests.get_children():
		if quest.filename == scene.resource_path:
			return quest
	for quest in active_quests.get_children():
		if quest.filename == scene.resource_path:
			return quest
	for quest in completed_quests.get_children():
		if quest.filename == scene.resource_path:
			return quest
	for quest in delivered_quests.get_children():
		if quest.filename == scene.resource_path:
			return quest
	return null

func get_available_quests() -> Array:
	return available_quests.get_quests()

func is_available(reference: Quest) -> bool:
	return available_quests.find(reference) != null
	
func evaluate_prerequisites(quest: Quest) -> bool:
	for prereq in quest.prerequisites:
		if prereq is QuestPrerequisite and not prereq.evaluate():
			return false
	return true

func get_startable_quests() -> Array:
	var result = []
	for quest in available_quests.get_children():
		if evaluate_prerequisites(quest):
			result.append(quest)
	return result

func start(reference: Quest):
	var quest: Quest = available_quests.find(reference)
	if quest != null:
		if not evaluate_prerequisites(quest):
			push_warning("Quest '%s' prerequisites not met, cannot start" % quest.quest_id)
			return
		quest.connect("completed", self, "_on_Quest_completed", [quest])
		available_quests.remove_child(quest)
		active_quests.add_child(quest)
		quest._start()
		SaveManager.mark_dirty("quest_system")

func _on_Quest_completed(quest):
	active_quests.remove_child(quest)
	completed_quests.add_child(quest)
	if quest.auto_deliver:
		deliver(quest)
		UI.TextBox.queue_text(quest.deliverText, "")
	SaveManager.mark_dirty("quest_system")

func deliver(quest: Quest):
	var rewards = quest.get_rewards()
	completed_quests.remove_child(quest)
	delivered_quests.add_child(quest)
	quest._deliver()
	PlayerStats.change_experience(rewards.experience)
	Inventory.change_gold(rewards.gold)
	for item in rewards.items:
		Inventory.pick_up_item(item.item, item.quantity)
	_on_quest_delivered(quest)
	SaveManager.mark_dirty("quest_system")
	SaveManager.mark_dirty("scene")

func _on_quest_delivered(quest: Quest, _visited: Dictionary = {}) -> void:
	if _visited.has(quest.quest_id):
		return
	_visited[quest.quest_id] = true

	_advance_chain(quest)
	_check_parent_completion(quest, _visited)

func _advance_chain(quest: Quest) -> void:
	for scene in quest.next_quests:
		if scene == null:
			continue
		var next = find_by_scene(scene)
		if next == null:
			push_warning("next_quest scene not found in QuestSystem: " + scene.resource_path)
			continue
		if next.get_parent() != available_quests:
			continue
		SignalBus.call_deferred("emit_signal", "quest_available", next)

func _check_parent_completion(quest: Quest, visited: Dictionary) -> void:
	if quest.parent_quest == null:
		return
	var parent = find_by_scene(quest.parent_quest)
	if parent == null:
		push_warning("parent_quest not found in QuestSystem: " + quest.parent_quest.resource_path)
		return
	if parent.get_parent() == delivered_quests:
		return
	var parent_path = quest.parent_quest.resource_path
	var all_children_delivered = true
	for container in [available_quests, active_quests, completed_quests, delivered_quests]:
		for q in container.get_children():
			if q.parent_quest != null and q.parent_quest.resource_path == parent_path and q != parent:
				if q.get_parent() != delivered_quests:
					all_children_delivered = false
					break
		if not all_children_delivered:
			break
	if all_children_delivered:
		if parent.get_parent() == active_quests:
			active_quests.remove_child(parent)
			completed_quests.add_child(parent)
		if parent.get_parent() == completed_quests:
			deliver(parent)

func _on_prerequisites_changed(_value = null) -> void:
	for quest in available_quests.get_children():
		if not quest.prerequisites.empty() and evaluate_prerequisites(quest):
			SignalBus.call_deferred("emit_signal", "quest_available", quest)

func get_quest_log():
	var quest_log : Array = []
	for quest in active_quests.get_quests():
		if quest.active and not quest.is_multiple_quest_part:
			quest_log.append({
				"title": quest.title,
				"description": quest.description,
				"objectives": quest.objectives.get_children(),
				"rewards": quest.get_rewards(),
				"state": "active",
			})
	for quest in completed_quests.get_quests():
		if quest.active and not quest.is_multiple_quest_part:
			quest_log.append({
				"title": quest.title,
				"description": quest.description,
				"objectives": quest.objectives.get_children(),
				"rewards": quest.get_rewards(),
				"state": "completed",
			})
	return quest_log

func save_quest_progress():
	var save_data = []
	var save_nodes = get_tree().get_nodes_in_group("QuestPersist")
	for node in save_nodes:
		if node.filename.empty():
			push_warning("persistent node '%s' is not an instanced scene, skipped" % node.name)
			continue
		if !node.has_method("save"):
			push_warning("persistent node '%s' is missing a save() function, skipped" % node.name)
			continue
		save_data.append(node.call("save"))
	SaveManager.safe_write_json_lines(SaveManager.get_save_path(get_name()), save_data)

func load_quest_progress():
	var lines = SaveManager.safe_read_json_lines(SaveManager.get_save_path(get_name()))
	if lines.empty():
		return
	for node_data in lines:
		for quest in available_quests.get_children():
			if quest.get_name() == node_data["name"]:
				available_quests.remove_child(quest)
				get_node(node_data["parent"]).add_child(quest)
				var fabricate_amounts = node_data.get("fabricate_objective_amounts", {})
				var talk_talked_to = node_data.get("talk_objective_talked_to", {})
				var completed_objectives = node_data.get("completed_objectives", [])
				for objective in quest.get_objectives():
					objective.connect("completed", quest, "_on_Objective_completed")
					if objective is QuestSlayObjective:
						objective.amount = node_data["slay_objective_amounts"][objective.get_target_name()]
					elif objective is QuestFabricateItemObjective:
						if fabricate_amounts.has(objective.get_target_name()):
							objective.amount = fabricate_amounts[objective.get_target_name()]
					elif objective is QuestTalkObjective:
						if talk_talked_to.has(objective.get_name()):
							objective.talked_to = talk_talked_to[objective.get_name()]
						if node_data["parent"].ends_with("Active"):
							if not SignalBus.is_connected("quest_npc_talked", objective, "_on_npc_talked"):
								SignalBus.connect("quest_npc_talked", objective, "_on_npc_talked")
					if objective.get_name() in completed_objectives and not objective.completed:
						objective.completed = true
				quest.connect("completed", self, "_on_Quest_completed", [quest])
				quest.active = node_data["active"]
				break
