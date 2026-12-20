extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["We are the same, you and I. Products of a universe that manufactured us.", "When the rift closes, we both cease to exist.", "Why die for people who will forget you in a generation?", "Come with me. The void is freedom."], "Shadow Doctor")
	c_release_player()
	c_release("player")
