extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for quartermaster
	# register_actor("quartermaster", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position quartermaster
	# c_enter("quartermaster", player_pos + Vector2(20, 0))

	c_dialogue(["Surface-grown. Interesting."], "Quartermaster")

	# c_exit("quartermaster")
	c_release_player()
	c_release("player")
