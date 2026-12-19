extends Node

signal dimension_shift(value)

var DIMENSION : int = Dimensions.Green
var last_loaded_scene : String = ""

var player_name : String = ""
var player_spawn_vector: Vector2 = Vector2(270, 165)
var player_spawn_direction: Vector2 = Vector2.DOWN

var save_block : String

func set_dimension(value : int):
	DIMENSION = value
	emit_signal("dimension_shift", DIMENSION)

func get_dimension() -> int:
	return DIMENSION
	
func reset():
	DIMENSION = Dimensions.Green
	last_loaded_scene = ""
	player_spawn_vector = Vector2(270, 165)
	player_spawn_direction = Vector2.DOWN

func set_last_loaded_scene(scene):
	last_loaded_scene = scene

func get_last_loaded_scene() -> String:
	return last_loaded_scene
	
func save_stats():
	var node_data = {
		"DIMENSION" : DIMENSION,
		"player_spawn_vector_x" : player_spawn_vector.x,
		"player_spawn_vector_y" : player_spawn_vector.y,
		"player_spawn_direction_x" : player_spawn_direction.x,
		"player_spawn_direction_y" : player_spawn_direction.y,
		"player_name": player_name,
		"last_loaded_scene" : last_loaded_scene,
	}
	SaveManager.safe_write_json(SaveManager.get_save_path(get_name()), node_data)

func load_stats():
	var node_data = SaveManager.safe_read_json(SaveManager.get_save_path(get_name()))
	if node_data == null:
		return
	for i in node_data.keys():
		match i:
			"player_spawn_vector_x":
				player_spawn_vector.x = node_data[i]
				continue
			"player_spawn_vector_y":
				player_spawn_vector.y = node_data[i]
				continue
			"player_spawn_direction_x":
				player_spawn_direction.x = node_data[i]
				continue
			"player_spawn_direction_y":
				player_spawn_direction.y = node_data[i]
				continue
		self.set(i, node_data[i])
	
enum Dimensions {
	Red,
	Green,
	Between,
}
