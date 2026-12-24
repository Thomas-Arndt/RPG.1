extends Node2D
class_name SpawnExclusionZone

export var radius: float = 350.0
export var active_during_quest: PackedScene

var active: bool = false

func _ready():
	if active_during_quest == null:
		active = true
		return
	var quest = QuestSystem.find_by_scene(active_during_quest)
	if quest == null:
		return
	if quest.get_parent() == QuestSystem.delivered_quests:
		queue_free()
	elif quest.get_parent() == QuestSystem.active_quests:
		active = true
		quest.connect("delivered", self, "queue_free")
	else:
		quest.connect("started", self, "_on_quest_started", [quest])

func _on_quest_started(quest):
	active = true
	quest.connect("delivered", self, "queue_free")
