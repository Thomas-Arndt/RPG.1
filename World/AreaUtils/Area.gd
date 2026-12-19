extends Node2D
class_name WorldScene

var save_file:String

func _enter_tree():
	set_save_file()

func _ready():
	assert(save_file)

func set_save_file():
	save_file = SaveManager.get_save_path_for_scene(get_name())

func save_scene():
	var save_data = []
	var save_nodes = get_tree().get_nodes_in_group("Persist")
	for node in save_nodes:
		if node.filename.empty():
			push_warning("persistent node '%s' is not an instanced scene, skipped" % node.name)
			continue
		if !node.has_method("save"):
			push_warning("persistent node '%s' is missing a save() function, skipped" % node.name)
			continue
		save_data.append(node.call("save"))
	SaveManager.safe_write_json_lines(save_file, save_data)

func load_scene():
	var lines = SaveManager.safe_read_json_lines(save_file)
	for node_data in lines:
		var node = get_node_or_null(node_data.get("path", ""))
		if node == null:
			continue
		if node_data.has("pos_x") and node_data.has("pos_y"):
			node.position = Vector2(node_data["pos_x"], node_data["pos_y"])
		for i in node_data.keys():
			if i == "path" or i == "filename" or i == "pos_x" or i == "pos_y" or i == "spawn_count":
				continue
			if i == "active" and node_data.has("class"):
				if node_data["class"] == "ChestAction" and not node_data[i]:
					node.active = node_data[i]
					node.emit_signal("opened")
					continue
				if node_data["class"] == "LockAction" and not node_data[i] and node.accessible:
					node.active = node_data[i]
					node.emit_signal("unlocked")
					continue
				if node_data["class"] == "CompletedQuestAction" or node_data["class"] == "CompleteMultipleQuestAction":
					node.active = node_data[i]
					node.set_quest()
				if node_data["class"] == "MineRockNode" and not node_data[i]:
					node.remove_rock()
				if node_data["class"] == "ForageLayerNode":
					if node_data[i]:
						node.grow()
					else:
						node.disable_node()
			if i == "time_remaining":
				if node is SpawnController:
					for unit in node_data["spawn_count"]:
						node.spawn_new_unit()
					node.timer.start(node_data["time_remaining"])
					continue
				if node is ProximitySpawnController:
					node.timer.start(node_data["time_remaining"])
					continue
				if node_data["class"] == "ForageNode":
					if node_data["time_remaining"] != null:
						if node_data["time_remaining"] > 0:
							node.forage(node_data["time_remaining"])
						elif node_data["time_remaining"] == 0:
							node.regrow()
				if node_data["class"] == "ForageLayerNode":
					node.timer.start(node_data["time_remaining"])
				if node_data["class"] == "MineralNode":
					if node_data["time_remaining"] != null:
						node.depleted(node_data["time_remaining"])
				if node_data["class"] == "CropNode":
					if node_data["time_remaining"] != null and node_data["current_stage"] != null:
						node.set_growth_stage(int(node_data["current_stage"]))
						node.current_stage = int(node_data["current_stage"])
						node.start_growing(float(node_data["time_remaining"]))
			if i == "triggered":
				if node_data[i] and node is RemoveNodeReceiver:
					node.remove_node(node.signal_code)
				if node_data[i] and node is FloorSwitchReceiver:
					node._on_Floor_Switch_Signal(node.signal_code, node_data["last_triggered_state"])
				if node_data[i] and node is AddNodeReceiver:
					var new_node = node.add_node_to(node.signal_code)
					if new_node is PortalNode:
						new_node.anim_player.stop()
						new_node.anim_player.play("holding")
				if node_data[i] and node is ModifyPropertyReceiver:
					node.apply_modification()
			node.set(i, node_data[i])
			if node.has_method("match_dimension"):
				node.match_dimension(WorldStats.DIMENSION)

func update_scene(scene_name:String, node_path:String, property_name:String, value):
	var scene_save_location = SaveManager.get_save_path_for_scene(scene_name)
	var lines = SaveManager.safe_read_json_lines(scene_save_location)
	if lines.empty():
		return
	for node_data in lines:
		if node_data.get("path", "") == node_path:
			node_data[property_name] = value
	SaveManager.safe_write_json_lines(scene_save_location, lines)

func get_class():
	return "WorldScene"
