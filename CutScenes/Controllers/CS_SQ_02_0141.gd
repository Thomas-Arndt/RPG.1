extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for patrol_leader
	# register_actor("patrol_leader", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position patrol_leader
	# c_enter("patrol_leader", player_pos + Vector2(20, 0))

	c_dialogue(["We heard the tunnel come down and sealed the blast door.", "Bought us time. Not enough."], "Patrol Leader")

	# c_exit("patrol_leader")
	c_release_player()
	c_release("player")
