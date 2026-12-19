extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	register_actor_from_exports("actor")
	c_enter("actor", get_tree().get_nodes_in_group("Player")[0].global_position)
	c_wait(1.2)
	c_emote("actor", "exclamation", "show")
	c_wait(0.5)
	c_move_camera("actor", Vector2(65, 160), 0.2)
	c_wait(1)
	c_emote("actor", "exclamation", "hide")
	c_pause_for_dialogue()
	c_wait(2.25)
	c_return_camera(0.2)
	c_wait(0.75)
	c_dialogue([
		"Hey there! Isn't this an odd place?",
		"None of my Fabrio-Tech-designed sensors seem to be able to calculate a point of reference for our current location.",
		"I will of course log this anomaly for the brilliant engineers and Fabrio-Tech, Inc to solve.",
		"My sensors do seem to note some striking similarities between this place and our earlier interdimensional traverse.",
		"This time things seem to be more stable, however, as I do not appear to be having any memory corruption issues like before.",
		"I would recommend caution and to leave this place as soon as you can."
	], "Fabio")
	c_release("actor")
	c_release_player()
