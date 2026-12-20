extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for soldier
	# register_actor("soldier", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position soldier
	# c_enter("soldier", player_pos + Vector2(20, 0))

	c_dialogue(["I'm bringing this to the rift site.", "You put us back together."], "Soldier")

	# c_exit("soldier")
	c_release_player()
	c_release("player")
