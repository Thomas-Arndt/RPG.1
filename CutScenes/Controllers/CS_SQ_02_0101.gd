extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["It's like reading my own thoughts in someone else's handwriting.", "She formats data the way I do. She reaches the same conclusions.", "Is she... what is she like?"], "Maren")
	c_release_player()
	c_release("player")
