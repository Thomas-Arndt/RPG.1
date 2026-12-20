extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["I'm bringing this stone to the rift site. When whatever happens happens, both halves will be there.", "You put us back together. The stone, the people, all of it.", "I want you to know — we see it."], "Red Soldier")
	c_release_player()
	c_release("player")
