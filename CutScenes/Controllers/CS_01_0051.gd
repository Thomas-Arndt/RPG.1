extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	register_actor("fabio", {"is_fabio": true})
	c_enter("player", player_pos)
	c_enter("fabio", player_pos + Vector2(22, 12))
	c_wait(0.5)
	c_dialogue(["Are you going to help us with the creature problem?"], "TinyTown NPC")
	c_dialogue(["I need to find this doctor. I have my own problems."], "PC")
	c_dialogue(["The creatures' energy signatures are consistent with inter-dimensional breach activity."], "Fabio")
	c_exit("fabio")
	c_release_player()
	c_release("player")
