extends Node

signal no_health
signal health_changed(value)
signal max_health_changed(value)
signal muon_attunement_changed(value)
signal experience_changed(value)
signal player_level_changed(value)

export(float) var max_health setget set_max_health

var health: float setget set_health
var experience = 0 setget set_experience
var playerLevel: int = 1 setget set_player_level

var muon_attunement: bool = false setget set_muon_attunement
var crafting_unlocked: bool = false

func _ready():
	reset()

func reset():
	experience = 0
	playerLevel = 1
	muon_attunement = false
	crafting_unlocked = false
	set_max_health(10)
	set_health(10)

func set_max_health(value):
	max_health = value
	self.health = min(health, max_health)
	emit_signal("max_health_changed", max_health)
	
func set_health(value):
	health = value
	emit_signal("health_changed", health)
	if health <= 0:
		emit_signal("no_health")
		
func change_health(value):
	health += value
	health = clamp(health, 0, max_health)
	SaveManager.mark_dirty("player_stats")
	emit_signal("health_changed", health)
	if health <= 0:
		emit_signal("no_health")

func set_muon_attunement(value):
	muon_attunement = value
	emit_signal("muon_attunement_changed", value)
		
func set_experience(value):
	experience = value
	emit_signal("experience_changed", experience)

func change_experience(value):
	experience += value
	calculate_player_level()
	SaveManager.mark_dirty("player_stats")
	emit_signal("experience_changed", experience)

func set_player_level(value):
	playerLevel = value
	emit_signal("player_level_changed", playerLevel)

func calculate_player_level():
	var new_player_level = floor(experience / 40) + 1
	if new_player_level > playerLevel:
		emit_signal("player_level_changed", new_player_level)
	playerLevel = new_player_level
	if playerLevel == 5 and !muon_attunement:
		set_muon_attunement(true)

func has_weapon_equipped():
	for i in range(4):
		if Inventory.inventory[i] != null and Inventory.inventory[i].type == "weapon":
			return true
	return false

func save_stats():
	var node_data = {
		"max_health" : max_health,
		"health" : health,
		"experience" : experience,
		"playerLevel" : playerLevel,
		"muon_attunement": muon_attunement,
		"crafting_unlocked": crafting_unlocked,
	}
	SaveManager.safe_write_json(SaveManager.get_save_path(get_name()), node_data)

func load_stats():
	var node_data = SaveManager.safe_read_json(SaveManager.get_save_path(get_name()))
	if node_data == null:
		return
	for i in node_data.keys():
		if i == "health":
			set_health(node_data[i])
		elif i == "max_health":
			set_max_health(node_data[i])
		else:
			set(i, node_data[i])
