extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["I still haven't seen the sky. But you told me what color it was. That was enough.", "Take something alive with you."], "Red Gardener")
	c_release_player()
	c_release("player")
