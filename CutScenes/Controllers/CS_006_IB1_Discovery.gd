extends "res://CutScenes/Controllers/CutSceneController.gd"

export (PackedScene) var shady_reference

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	register_actor("player", {"is_player": true})
	register_actor("shady", {"reference": shady_reference})
	c_enter("player", player_pos)
	c_enter("shady", Vector2(65, 160))
	c_wait(1.2)
	c_emote("player", "exclamation", "show")
	c_wait(0.5)
	c_move_camera("player", Vector2(65, 160), 0.2)
	c_wait(0.8)
	c_hop_up("shady")
	c_hop_down("shady")
	c_wait(0.5)
	c_emote("player", "exclamation", "hide")
	c_wait(0.25)
	c_dialogue([
		"Oh my, oh me, what's this I see?",
		"Someone has followed most tenaciously.",
		"I'll run away and sweep my tracks,",
		"That should keep them off my backs."
	], "")
	c_wait(0.75)
	c_move_to("shady", Vector2(30, 191), 0.5, "walk_left")
	c_exit("shady")
	c_wait(1.5)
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
	c_release("player")
	c_release_player()
