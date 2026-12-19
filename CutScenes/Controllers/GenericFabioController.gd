extends "res://CutScenes/Controllers/CutSceneController.gd"

var player_position: Vector2

func package_choreography():
	register_actor("fabio", {"is_fabio": true})
	c_pause_for_dialogue()
	c_wait(0.4)
	c_enter("fabio", get_tree().get_nodes_in_group("Player")[0].global_position + Vector2(22, 12))
	c_pause_for_dialogue()
	c_wait(0.3)
	c_exit("fabio")
