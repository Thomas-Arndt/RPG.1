extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for red_counterpart
	# register_actor("red_counterpart", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position red_counterpart
	# c_enter("red_counterpart", player_pos + Vector2(20, 0))

	c_dialogue(["They describe my grandmother's kitchen. How?", "Tell them... tell them I remember the kitchen too."], "Red Counterpart")

	# c_exit("red_counterpart")
	c_release_player()
	c_release("player")
