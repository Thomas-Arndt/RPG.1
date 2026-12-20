extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["A plant growing where nothing grew before.", "A star that wasn't there yesterday.", "Fabio's light, blinking once in an empty field, then going still."], "Fabio")
	c_release_player()
	c_release("player")
