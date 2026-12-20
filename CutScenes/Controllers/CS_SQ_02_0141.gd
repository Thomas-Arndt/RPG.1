extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["We heard the tunnel come down and sealed the blast door.", "Bought us time. Not enough.", "Deliberate collapse — the shadow doctor's work."], "Patrol Leader")
	c_release_player()
	c_release("player")
