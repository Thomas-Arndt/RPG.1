extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["Tremors, strange creatures, missing people...", "There's someone who might know about these things. An eccentric researcher in the forest.", "Dr. Dochteur, they call him. Most folk think he's cracked."], "Town Elder")
	c_release_player()
	c_release("player")
