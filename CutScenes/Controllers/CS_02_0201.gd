extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["Is she anything like me? The surface version?"], "Marin")
	c_dialogue(["She's... yes. Very much like you."], "PC")
	c_dialogue(["Of course she is. Everyone's got a twin.", "Everyone except you, apparently."], "Marin")
	c_release_player()
	c_release("player")
