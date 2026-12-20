extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for farmer
	# register_actor("farmer", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position farmer
	# c_enter("farmer", player_pos + Vector2(20, 0))

	c_dialogue(["You're not coming back this time, are you?", "Whatever it is, you'll do it right. You always did."], "Farmer")

	# c_exit("farmer")
	c_release_player()
	c_release("player")
