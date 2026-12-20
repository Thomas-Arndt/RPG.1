extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["Tell me about your memories of home.", "How do you feel in the void? Have you ever felt a pull toward the In-Between?", "I have a theory. It's not ready yet. But when it is... we should talk."], "Dr. Dochteur")
	c_release_player()
	c_release("player")
