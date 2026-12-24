extends Node2D
class_name SpawnExclusionZone

export var radius: float = 350.0
export var remove_on_quest_delivered: PackedScene

func _ready():
	if remove_on_quest_delivered == null:
		return
	var quest = QuestSystem.find_by_scene(remove_on_quest_delivered)
	if quest == null:
		return
	if quest.get_parent() == QuestSystem.delivered_quests:
		queue_free()
	else:
		quest.connect("delivered", self, "queue_free")
