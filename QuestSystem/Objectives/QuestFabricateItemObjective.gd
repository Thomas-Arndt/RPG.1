extends QuestObjective
class_name QuestFabricateItemObjective

export var amount: int
export var item_to_fabricate: Resource

var _target_name : String = ""

func _ready():
	SignalBus.connect("item_fabricated", self, "_on_item_fabricated")
	if item_to_fabricate:
		var temp = item_to_fabricate.instance()
		_target_name = temp.Name.to_lower()
		temp.queue_free()

func _on_item_fabricated(item) -> void:
	var quest = get_parent().get_parent()
	var is_active = QuestSystem.active_quests.find(quest) != null
	if is_active:
		if completed or item.filename != item_to_fabricate.resource_path:
			return
		amount -= 1
		emit_signal("updated", self)
		SaveManager.mark_dirty("quest_system")
		if amount == 0 and not completed:
			finish()

func get_target_name() -> String:
	return _target_name

func as_text() -> String:
	return "Fabricate %s %s%s %s" % [str(amount), _target_name, "s" if amount > 1 else "", "(completed)" if completed else ""]

