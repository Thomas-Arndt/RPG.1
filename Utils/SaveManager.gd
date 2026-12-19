extends Node

const SAVE_VERSION := 1

var _dirty: Dictionary = {}

func mark_dirty(subsystem: String) -> void:
	_dirty[subsystem] = true

func clear_dirty() -> void:
	_dirty.clear()

func flush_all() -> void:
	if _dirty.has("scene"):
		var world = get_tree().get_nodes_in_group("World")
		if not world.empty():
			world[0].save_scene()
	if _dirty.has("inventory"):
		Inventory.save_inventory()
	if _dirty.has("player_stats"):
		PlayerStats.save_stats()
	WorldStats.save_stats()
	if _dirty.has("quest_system"):
		QuestSystem.save_quest_progress()
	_dirty.clear()

func get_save_path(subsystem_name: String) -> String:
	return "user://Saves/%s/%s.save" % [WorldStats.save_block, subsystem_name]

func get_save_path_for_scene(scene_name: String) -> String:
	return "user://Saves/%s/%s.save" % [WorldStats.save_block, scene_name]

func save_exists(path: String) -> bool:
	var f = File.new()
	return f.file_exists(path)

func update_scene(scene_name: String, node_path: String, property_name: String, value) -> void:
	var scene_save_location = get_save_path_for_scene(scene_name)
	var lines = safe_read_json_lines(scene_save_location)
	if lines.empty():
		return
	for node_data in lines:
		if node_data.get("path", "") == node_path:
			node_data[property_name] = value
	safe_write_json_lines(scene_save_location, lines)

func safe_read_json_lines(path: String) -> Array:
	var f = File.new()
	if not f.file_exists(path):
		return []
	var err = f.open(path, File.READ)
	if err != OK:
		push_warning("SaveManager: Failed to open '%s' for reading (error %d)" % [path, err])
		return []
	var results = []
	var first_line = f.get_line()
	var header = parse_json(first_line)
	if header is Dictionary and header.has("_save_version"):
		pass
	else:
		var data = parse_json(first_line)
		if data != null:
			results.append(data)
		else:
			push_warning("SaveManager: Corrupt JSON line in '%s', skipping" % path)
	while f.get_position() < f.get_len():
		var line = f.get_line()
		var data = parse_json(line)
		if data == null:
			push_warning("SaveManager: Corrupt JSON line in '%s', skipping" % path)
			continue
		results.append(data)
	f.close()
	return results

func safe_read_json(path: String):
	var lines = safe_read_json_lines(path)
	if lines.empty():
		return null
	return lines[0]

func safe_write_json_lines(path: String, data: Array) -> void:
	var f = File.new()
	var err = f.open(path, File.WRITE)
	if err != OK:
		push_error("SaveManager: Failed to open '%s' for writing (error %d)" % [path, err])
		return
	f.store_line(to_json({"_save_version": SAVE_VERSION}))
	for entry in data:
		f.store_line(to_json(entry))
	f.close()

func safe_write_json(path: String, data: Dictionary) -> void:
	safe_write_json_lines(path, [data])

func initialize_directories() -> void:
	var dir = Directory.new()
	for folder in ["user://Saves", "user://Saves/0", "user://Saves/1", "user://Saves/2"]:
		if not dir.dir_exists(folder):
			dir.make_dir(folder)

func delete_save_slot(slot: int) -> void:
	var dir = Directory.new()
	var path = "user://Saves/%d" % slot
	if not dir.dir_exists(path):
		return
	if dir.open(path) == OK:
		dir.list_dir_begin(true, true)
		var file_name = dir.get_next()
		while file_name != "":
			dir.remove(file_name)
			file_name = dir.get_next()
		dir.list_dir_end()
