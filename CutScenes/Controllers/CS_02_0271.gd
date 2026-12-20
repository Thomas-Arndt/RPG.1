extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["The Green scout's water knowledge solved our ventilation problem."], "Red Engineer")
	c_dialogue(["The Red engineer's assessment saved me from a dangerous route."], "Green Scout")
	c_release_player()
	c_release("player")
