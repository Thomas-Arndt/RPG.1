extends Node
class_name GiveMultipleQuestAction


signal finished
signal has_follow_up_quest(quest, speaker)

export var main_quest_reference: PackedScene
export (Array, PackedScene) var quest_references
export var speaker_name: String
export var active: bool = true

var main_quest: Quest = null
var quests : Array = []

func _ready():
	assert(main_quest_reference)
	main_quest = main_quest_reference.instance()
	for reference in quest_references:
		var quest = QuestSystem.find_available(reference.instance())
		if quest != null:
			quest.connect("started", self, "_on_Quest_started")
	SignalBus.connect("quest_available", self, "_on_quest_available")

func _on_Quest_started():
	active = false

func _on_quest_available(available_quest: Quest) -> void:
	if main_quest_reference != null and available_quest.filename == main_quest_reference.resource_path:
		active = true
		SaveManager.mark_dirty("scene")

func interact() -> void:
	if not active:
		emit_signal("finished")
		return	
	if not verify_quests():
		quests = []
		emit_signal("finished")
		return
	else:
		start_quests()
		UI.TextBox.queue_text(main_quest.startText, speaker_name)
		yield(UI.TextBox, "finished")
		emit_signal("finished")	
		
func verify_quests() -> bool:
	var valid = true
	for reference in quest_references:
		var quest: Quest = reference.instance()
		if not QuestSystem.find_available(quest):
			valid = false
		else:
			quests.append(quest)
	return valid

func start_quests():
	QuestSystem.start(main_quest)
	for quest in quests:
		QuestSystem.start(quest)

func restore(data: Dictionary) -> void:
	active = data.get("active", active)

func save():
	var save_dict = {
		"filename" : get_filename(),
		"path" : get_path(),
		"class" : "GiveMultipleQuestAction",
		"active" : active,
	}
	return save_dict
