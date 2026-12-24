extends QuestObjective
class_name QuestSlayObjective

export var amount: int
export var target_to_slay: PackedScene
export var completion_signal_code: String = ""

var _target_name : String = ""

func _ready():
	if target_to_slay:
		var temp = target_to_slay.instance()
		_target_name = temp.Name.to_lower()
		temp.queue_free()

func _on_enemy_died(enemy) -> void:
	var quest = get_parent().get_parent()
	var is_active = QuestSystem.active_quests.find(quest) != null
	if is_active:
		if completed or enemy.filename != target_to_slay.resource_path:
			return
		amount -= 1
		emit_signal("updated", self)
		SaveManager.mark_dirty("quest_system")
		if amount == 0 and not completed:
			finish()
			if completion_signal_code != "":
				SignalBus.call_deferred("emit_signal", "run_node_function", completion_signal_code)

func get_target_name() -> String:
	return _target_name

func as_text() -> String:
	return "Banish %s %s%s %s" % [str(amount), _target_name, "s" if amount > 1 else "", "(completed)" if completed else ""]

