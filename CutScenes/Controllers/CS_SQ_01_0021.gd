extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	register_actor("fabio", {"is_fabio": true})

	c_enter("player", player_pos)
	c_enter("fabio", player_pos + Vector2(20, 10))

	c_dialogue(["A micro-fissure. The creatures are drawn to this energy.", "Seal it and the infestation stops at its source."], "Fabio")

	c_exit("fabio")
	c_release_player()
	c_release("player")
