extends Node
class_name GiveQuestAction

signal finished
signal has_follow_up_quest(quest, speaker)

export var quest_reference: PackedScene
export var speaker_name: String
export var active: bool = true

var quest: Quest = null


func _ready():
	assert(quest_reference)
	quest = QuestSystem.find_available(quest_reference.instance())
	if quest != null:
		quest.connect("started", self, "_on_Quest_started")
	SignalBus.connect("quest_available", self, "_on_quest_available")

func _on_Quest_started():
	active = false

func _on_quest_available(available_quest: Quest) -> void:
	if quest_reference != null and available_quest.filename == quest_reference.resource_path:
		active = true
		quest = available_quest
		SaveManager.mark_dirty("scene")

func interact() -> void:
	if not active:
		emit_signal("finished")
		return
	var quest: Quest = quest_reference.instance()
	if QuestSystem.find_available(quest) and UI.TextBox.complete:
		QuestSystem.start(quest)
		UI.TextBox.queue_text(quest.startText, speaker_name)
		yield(UI.TextBox, "finished")
		emit_signal("finished")	

func restore(data: Dictionary) -> void:
	active = data.get("active", active)

func save():
	var save_dict = {
		"filename" : get_filename(),
		"path" : get_path(),
		"class" : "GiveQuestAction",
		"active" : active,
	}
	return save_dict
