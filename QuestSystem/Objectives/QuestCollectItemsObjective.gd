extends QuestObjective
class_name QuestCollectItemsObjective

export (Array, Resource) var items

var item_counts_by_item_name : Dictionary = {}
	
func _ready() -> void:
	Inventory.connect("item_changed", self, "_on_Inventory_item_changed")
	for item in items:
		item_counts_by_item_name[item.name] = item_counts_by_item_name.get(item.name, 0) + 1

func _on_Inventory_item_changed(indices):
	if not completed:
		for item in items:
			if item_counts_by_item_name.get(item.name, 0) > Inventory.item_quantity(item):
				return
		finish()

func as_text() -> String:
	var parts = []
	var seen = {}
	for item in items:
		if seen.has(item.name):
			continue
		seen[item.name] = true
		var required = item_counts_by_item_name.get(item.name, 1)
		var owned = Inventory.item_quantity(item)
		parts.append("%s %d/%d" % [item.name, min(owned, required), required])
	var status = "(completed)" if completed else ""
	return "Collect: %s %s" % [PoolStringArray(parts).join(", "), status]
