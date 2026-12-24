extends Node
class_name QuestDoorOpener

export var quest_reference: PackedScene

func _ready():
	call_deferred("_check_quest")

func _check_quest():
	if quest_reference == null:
		return
	var quest = QuestSystem.find_by_scene(quest_reference)
	if quest == null:
		return
	var container = quest.get_parent()
	if container == QuestSystem.active_quests or container == QuestSystem.completed_quests or container == QuestSystem.delivered_quests:
		get_parent().open_door()
