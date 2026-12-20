extends QuestPrerequisite
class_name QuestLevelPrerequisite

export var required_level: int = 1

func evaluate() -> bool:
	return PlayerStats.playerLevel >= required_level
