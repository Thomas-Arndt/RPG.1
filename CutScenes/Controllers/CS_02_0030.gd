extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["The creature is somewhere inland. Territory the locals have been avoiding.", "I'll give you what directions I can.", "Be careful out there."], "Coastal Leader")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_02_0030.tscn"), "Coastal Leader")
	c_release_player()
	c_release("player")
