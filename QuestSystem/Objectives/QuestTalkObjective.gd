extends QuestObjective
class_name QuestTalkObjective

export var required_count: int = 1
export (Array, String) var specific_npc_ids: Array = []
export (Array, String) var completion_dialogue: Array = []
export var completion_speaker: String = ""
export var door_signal_code: String = ""

var talked_to: Array = []

func _ready():
	var quest = get_parent().get_parent()
	quest.connect("started", self, "_on_Quest_started")
	if quest.get_parent() == QuestSystem.active_quests:
		SignalBus.connect("quest_npc_talked", self, "_on_npc_talked")

func _on_Quest_started():
	if not SignalBus.is_connected("quest_npc_talked", self, "_on_npc_talked"):
		SignalBus.connect("quest_npc_talked", self, "_on_npc_talked")

func _on_npc_talked(quest_id: String, npc_id: String):
	if quest_id != get_parent().get_parent().quest_id:
		return
	if npc_id in talked_to:
		return
	if specific_npc_ids.size() > 0 and not (npc_id in specific_npc_ids):
		return
	talked_to.append(npc_id)
	emit_signal("updated", self)
	if talked_to.size() >= required_count:
		if door_signal_code != "":
			SignalBus.emit_signal("run_node_function", door_signal_code)
		if completion_dialogue.size() > 0:
			UI.TextBox.queue_text(completion_dialogue, completion_speaker)
		finish()

func as_text() -> String:
	if specific_npc_ids.size() > 0:
		return "Talk to residents (%d/%d)" % [talked_to.size(), specific_npc_ids.size()]
	return "Talk to residents (%d/%d)" % [talked_to.size(), required_count]
