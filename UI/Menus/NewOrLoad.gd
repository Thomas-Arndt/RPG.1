extends Control

onready var selector : Node = $CenterContainer/NoLSelector

var active : bool = true

func _ready():
	refresh_save_blocks()

func refresh_save_blocks():
	for i in range(3):
		var block = selector.get_child(i)
		var data = get_save_block_data(i)
		block.text = data["block_name"]
		block.action = data["action"]
		block.code = i

func get_save_block_data(save_block) -> Object:
	var block_data = {"block_name": "(" + str(save_block+1) + ") ", "action": null}
	var save_path = "user://Saves/%s/%s.save" % [save_block, "WorldStats"]
	if not SaveManager.save_exists(save_path):
		block_data["block_name"] += "New Game"
		block_data["action"] = "new_menu"
		return block_data
	var node_data = SaveManager.safe_read_json(save_path)
	if node_data != null and node_data.has("player_name"):
		block_data["block_name"] += node_data["player_name"]
	block_data["action"] = "load"
	return block_data
