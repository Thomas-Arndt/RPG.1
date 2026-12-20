extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["My mother always said it was broken when the world split.", "I thought she was telling stories.", "The combined stone hums faintly — like two tuning forks finding the same note."], "Green Plains Resident")
	c_release_player()
	c_release("player")
