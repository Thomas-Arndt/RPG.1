extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["It whirs, clicks, sparks — then beeps weakly near a known void energy source.", "It works! Sort of. It's picking something up.", "Okay, it's a prototype. Version two will be better."], "Apprentice")
	c_release_player()
	c_release("player")
