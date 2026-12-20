extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for plains_resident
	# register_actor("plains_resident", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position plains_resident
	# c_enter("plains_resident", player_pos + Vector2(20, 0))

	c_dialogue(["My mother always said it was broken when the world split."], "Resident")

	# c_exit("plains_resident")
	c_release_player()
	c_release("player")
