extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	register_actor("fabio", {"is_fabio": true})
	c_enter("fabio", get_tree().get_nodes_in_group("Player")[0].global_position)
	c_wait(0.5)
	var monologue = [
		"*** PROXIMITY ALERT ***",
		"My emergency sensors detect an increased number of hostile entities in your vicinity.",
		"Proceed with caution, and a full supply of handy items thoughtfully designed by the excellent engineers at at FabrioTech, Inc."
	]
	c_dialogue(monologue, "Fabio")
	c_release_player()
	c_release("fabio")
