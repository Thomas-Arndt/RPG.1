extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["These dimensions are parallel. Everyone here has a counterpart.", "A version of themselves in nearby dimensions.", "There's very likely a version of me over there, studying the same problems.", "And you... you came through the void directly. That shouldn't be survivable.", "It makes you uniquely suited to this."], "Dr. Dochteur")
	c_release_player()
	c_release("player")
