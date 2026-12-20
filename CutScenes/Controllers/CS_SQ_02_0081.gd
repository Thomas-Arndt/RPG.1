extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	register_actor("fabio", {"is_fabio": true})
	c_enter("player", player_pos)
	c_enter("fabio", player_pos + Vector2(22, 12))
	c_wait(0.5)
	c_dialogue(["The PC kneels in the Green plains under open sky and plants the seeds.", "The genetic modifications suggest high surface adaptability.", "These plants were designed by someone who understood botany at an advanced level."], "Fabio")
	c_exit("fabio")
	c_release_player()
	c_release("player")
