extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for marin
	# register_actor("marin", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position marin
	# c_enter("marin", player_pos + Vector2(20, 0))

	c_dialogue(["Is she anything like me?"], "Marin")
	c_dialogue(["Of course she is.", "Everyone except you, apparently."], "Marin")

	# c_exit("marin")
	c_release_player()
	c_release("player")
