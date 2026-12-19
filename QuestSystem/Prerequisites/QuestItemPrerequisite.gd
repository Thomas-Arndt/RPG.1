extends QuestPrerequisite
class_name QuestItemPrerequisite

export var item: Resource

func evaluate() -> bool:
	if item == null:
		return true
	return Inventory.has_item(item)
