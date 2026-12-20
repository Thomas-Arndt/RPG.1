extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for red_cook
	# register_actor("red_cook", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position red_cook
	# c_enter("red_cook", player_pos + Vector2(20, 0))

	c_dialogue(["Surface people want our salt-curing technique?", "What do they have?"], "Red Cook")

	# c_exit("red_cook")
	c_release_player()
	c_release("player")
