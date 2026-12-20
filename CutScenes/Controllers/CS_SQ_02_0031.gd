extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["They describe my grandmother's kitchen. How? We've never met.", "Tell them... tell them I remember the kitchen too."], "Red Counterpart")
	c_release_player()
	c_release("player")
