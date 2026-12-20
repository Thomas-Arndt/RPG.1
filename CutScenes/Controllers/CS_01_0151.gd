extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["Tell me about where you're from."], "Maren")
	c_dialogue(["It's... different. We have machines that think. Information at our fingertips. Everything makes sense."], "PC")
	c_dialogue(["That sounds wonderful."], "Maren")
	c_dialogue(["It was. I miss it every day."], "PC")
	c_release_player()
	c_release("player")
