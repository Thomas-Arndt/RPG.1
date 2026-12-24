extends Node
class_name Quest

signal started
signal completed
signal delivered

onready var objectives = $Objectives
onready var _reward_items: Node = $ItemRewards
onready var _environment_rewards: Node = $EnvironmentRewards

enum QuestType { MAIN, SIDE }

export var title: String
export var description: String
export (Array, String) var startText
export (Array, String) var progressText
export (Array, String)  var deliverText
export var is_multiple_quest_part: bool = false
export (bool) var auto_deliver = false

export (QuestType) var quest_type: int = QuestType.MAIN
export (Array, PackedScene) var next_quests: Array = []
export var parent_quest: PackedScene
export (Array, Resource) var prerequisites: Array = []

export var _reward_experience: int
export var _reward_gold: int
export var quest_id: String = ""

var active: bool = false

func _ready():
	if quest_id.empty():
		quest_id = self.name

func _start():
	for objective in get_objectives():
		objective.connect("completed", self, "_on_Objective_completed")
	active = true
	emit_signal("started")
	
func get_objectives():
	return objectives.get_children()

func get_completed_objectives():
	var completed: Array = []
	for objective in get_objectives():
		if not objective.completed:
			continue
		completed.append(objective)
	return completed

func _on_Objective_completed(objective) -> void:
	if get_completed_objectives().size() == get_objectives().size():
		emit_signal("completed")

func _deliver():
	if len(_environment_rewards.get_children()) > 0:
		_apply_environmental_rewards()
	active = false
	emit_signal("delivered")

func _apply_environmental_rewards():
	for reward in _environment_rewards.get_children():
		reward.apply()

func get_rewards() -> Dictionary:
	return {'experience': _reward_experience, 'gold': _reward_gold, 'items': _reward_items.get_children()}

func get_rewards_as_text() -> Array:
	var text := []
	text.append(" - Experience: " + str(_reward_experience) + "\n - Gold: " + str(_reward_gold) )
	return text 

func save() -> Dictionary:
	var slay_objectives_amounts: Dictionary
	var fabricate_objective_amounts: Dictionary
	var talk_objective_talked_to: Dictionary
	var completed_objectives: Array = []
	for obj in objectives.get_children():
		if obj is QuestSlayObjective:
			slay_objectives_amounts[obj.get_target_name()] = obj.amount
		elif obj is QuestFabricateItemObjective:
			fabricate_objective_amounts[obj.get_target_name()] = obj.amount
		elif obj is QuestTalkObjective:
			talk_objective_talked_to[obj.get_name()] = obj.talked_to
		if obj is QuestObjective and obj.completed:
			completed_objectives.append(obj.get_name())
	var save_dict = {
		"filename" : get_filename(),
		"parent" : get_parent().get_path(),
		"name" : get_name(),
		"active": active,
		"quest_type": quest_type,
		"slay_objective_amounts": slay_objectives_amounts,
		"fabricate_objective_amounts": fabricate_objective_amounts,
		"talk_objective_talked_to": talk_objective_talked_to,
		"completed_objectives": completed_objectives,
	}
	return save_dict
