extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for forager
	# register_actor("forager", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position forager
	# c_enter("forager", player_pos + Vector2(20, 0))

	c_dialogue(["Thank you! I saw something large out there...", "It was like looking at a hole in the world."], "Forager")

	# c_exit("forager")
	c_release_player()
	c_release("player")
