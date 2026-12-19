extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	register_actor("player", {"is_player": true})
	c_enter("player", get_tree().get_nodes_in_group("Player")[0].global_position)
	c_emote("player", "exclamation", "show")
	c_wait(0.5)
	c_move_camera("player", Vector2(0, -130), 0.2)
	c_wait(1)
	c_emote("player", "exclamation", "hide")
	c_pause_for_dialogue()
	c_pause_for_dialogue()
	c_pause_for_dialogue()
	c_pause_for_dialogue()
	c_wait(3.5)
	c_return_camera(0.2)
	c_wait(0.75)
	c_release("player")
	c_release_player()
