extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["You don't believe the air is toxic? Fine.", "Thirty seconds of choking, burning air.", "We don't have the time or resources to let people not understand what we live with. Now you understand."], "Red Commander")
	c_release_player()
	c_release("player")
