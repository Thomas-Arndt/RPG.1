extends QuestPrerequisite
class_name QuestDeliveredPrerequisite

export var quest: PackedScene

func evaluate() -> bool:
	if quest == null:
		return true
	var found = QuestSystem.find_by_scene(quest)
	return found != null and found.get_parent() == QuestSystem.delivered_quests
