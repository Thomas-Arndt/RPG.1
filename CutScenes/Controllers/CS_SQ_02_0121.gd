extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})

	c_enter("player", player_pos)

	# TODO: Add dialogue for: PC coordinates drill point between dimensions

	c_release_player()
	c_release("player")
