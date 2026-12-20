extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["You're not coming back this time, are you?", "Here. Food for the road.", "Whatever it is, you'll do it right. You always did."], "Farmer")
	c_release_player()
	c_release("player")
