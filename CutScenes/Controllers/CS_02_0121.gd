extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for doctor
	# register_actor("doctor", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})
	register_actor("fabio", {"is_fabio": true})

	c_enter("player", player_pos)
	# TODO: Position doctor
	# c_enter("doctor", player_pos + Vector2(20, 0))
	c_enter("fabio", player_pos + Vector2(40, 10))

	c_dialogue(["Data confirms theories! Two breakthroughs!", "I can stabilize a portal here."], "Dr. Dochteur")

	# c_exit("doctor")
	c_exit("fabio")
	c_release_player()
	c_release("player")
