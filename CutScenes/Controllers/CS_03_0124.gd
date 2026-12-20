extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["The doctor sits in his hut, looking at the spot where the portal used to be.", "He's quieter than he used to be."], "Dr. Dochteur")
	c_release_player()
	c_release("player")
