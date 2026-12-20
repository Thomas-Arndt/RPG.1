extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["I've walked this desert for thirty years. I know every rock, every dune.", "And now nothing is where it should be.", "My supply caches — buried at landmarks that aren't there anymore."], "Green Desert Nomad")
	c_give_quest(preload("res://QuestSystem/Quests/SQ_02_0150.tscn"), "Green Desert Nomad")
	c_release_player()
	c_release("player")
