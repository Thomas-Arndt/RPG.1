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
		if node.has_method("restore"):
			node.restore(node_data)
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
