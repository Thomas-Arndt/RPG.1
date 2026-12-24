extends Node
class_name TalkQuestAction

signal finished
signal has_follow_up_quest(quest, speaker)

const question_emote = preload("res://Effects/Emotes/Question.tscn")

export var quest_reference: PackedScene
export var npc_id: String
export (Array, String) var dialogue: Array = []
export var speaker_name: String
export var active: bool = false

var quest: Quest = null
var talked: bool = false
var indicator: Node = null

func _ready():
	assert(quest_reference)
	quest = QuestSystem.find_by_scene(quest_reference)
	if quest != null:
		if not quest.is_connected("completed", self, "_on_quest_completed"):
			quest.connect("completed", self, "_on_quest_completed")
		if quest.get_parent() == QuestSystem.active_quests and not talked:
			active = true
			call_deferred("_show_indicator")
	SignalBus.connect("quest_available", self, "_on_quest_available")

func _on_quest_available(available_quest: Quest) -> void:
	if quest_reference != null and available_quest.filename == quest_reference.resource_path:
		quest = available_quest
		quest.connect("started", self, "_on_Quest_started")

func _on_Quest_started():
	active = true
	_show_indicator()
	if not quest.is_connected("completed", self, "_on_quest_completed"):
		quest.connect("completed", self, "_on_quest_completed")
	SaveManager.mark_dirty("scene")

func _on_quest_completed():
	active = false
	_hide_indicator()
	SaveManager.mark_dirty("scene")

func _show_indicator():
	if indicator != null or talked:
		return
	var npc = _get_npc()
	if npc:
		indicator = question_emote.instance()
		npc.add_child(indicator)
		indicator.position.y = -32

func _hide_indicator():
	if indicator != null:
		indicator.queue_free()
		indicator = null

func _get_npc() -> Node:
	var node = get_parent()
	while node != null:
		if node is KinematicBody2D:
			return node
		if node is StaticBody2D:
			return node
		node = node.get_parent()
	return null

func interact() -> void:
	if not active or talked:
		emit_signal("finished")
		return
	if UI.TextBox.complete and dialogue.size() > 0:
		UI.TextBox.queue_text(dialogue, speaker_name)
		yield(UI.TextBox, "finished")
	SignalBus.emit_signal("quest_npc_talked", quest_reference.instance().quest_id, npc_id)
	talked = true
	active = false
	_hide_indicator()
	SaveManager.mark_dirty("scene")
	emit_signal("finished")

func restore(data: Dictionary) -> void:
	active = data.get("active", active)
	talked = data.get("talked", talked)
	if active and not talked:
		call_deferred("_show_indicator")

func save():
	var save_dict = {
		"filename" : get_filename(),
		"path" : get_path(),
		"class" : "TalkQuestAction",
		"active" : active,
		"talked" : talked,
	}
	return save_dict
