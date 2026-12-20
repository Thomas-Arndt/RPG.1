extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["Cured meat and dried fruit. Your recipe.", "The tunnel people sent ingredients. Can you believe it?", "A month ago we didn't know they existed. Now they're sending us salt. You did that."], "Green Camp Cook")
	c_release_player()
	c_release("player")
