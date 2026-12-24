extends Node
class_name QuestGate

export var quest_reference: PackedScene
export var hide_quest_reference: PackedScene
export var show_quest_reference: PackedScene
export var hide_when_delivered: bool = true
export var show_only_when_delivered: bool = false
export var require_started: bool = false
export var hide_when_started: bool = false

func _ready():
	call_deferred("_update_visibility")

func _update_visibility():
	if show_quest_reference != null:
		var show_quest = QuestSystem.find_by_scene(show_quest_reference)
		if show_quest != null and show_quest.get_parent() == QuestSystem.delivered_quests:
			_set_active(true)
			return
	var quest = QuestSystem.find_by_scene(quest_reference)
	if quest == null:
		_set_active(not show_only_when_delivered)
		return
	var container = quest.get_parent()
	if container == null:
		_set_active(not show_only_when_delivered)
		return
	if show_only_when_delivered:
		_set_active(container == QuestSystem.delivered_quests)
		return
	if hide_when_started and container != QuestSystem.available_quests:
		_set_active(false)
		return
	if require_started and container == QuestSystem.available_quests:
		_set_active(false)
		return
	if hide_when_delivered and container == QuestSystem.delivered_quests:
		_set_active(false)
		return
	if hide_quest_reference != null:
		var hide_quest = QuestSystem.find_by_scene(hide_quest_reference)
		if hide_quest != null and hide_quest.get_parent() == QuestSystem.delivered_quests:
			_set_active(false)
			return
	_set_active(true)

func _set_active(active: bool):
	var parent = get_parent()
	parent.visible = active
	_set_collision_recursive(parent, active)

func _set_collision_recursive(node: Node, active: bool):
	for child in node.get_children():
		if child is CollisionShape2D or child is CollisionPolygon2D:
			child.set_deferred("disabled", not active)
		if child is Area2D:
			child.set_deferred("monitoring", active)
			child.set_deferred("monitorable", active)
		_set_collision_recursive(child, active)
