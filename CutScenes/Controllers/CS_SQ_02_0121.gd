extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["Survey data transmitted. The Red drill team is in position.", "Metal strikes rock. Rock gives way.", "Water."], "Fabio")
	c_release_player()
	c_release("player")
