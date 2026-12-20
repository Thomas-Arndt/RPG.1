extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_01_0130.tscn"), "Maren")
	c_dialogue(["You must be the one the doctor wrote about.", "I'm Maren. The doctor thinks in theories. I think in problems.", "And we have three big ones.", "Three locations with extreme void creature activity. Each anchored by something massive.", "I recommend starting with the Coast. We have the most information there."], "Maren")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_01_0140.tscn"), "Maren")
	c_release_player()
	c_release("player")
