extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/SQ_01_0030.tscn"), "Cartographer")
	c_dialogue(["My fears confirmed — the terrain is dimensionally unstable.", "Here. An updated forest map with the corrected routes.", "If the ground keeps moving, at least someone will know where things are."], "Cartographer")
	c_release_player()
	c_release("player")
