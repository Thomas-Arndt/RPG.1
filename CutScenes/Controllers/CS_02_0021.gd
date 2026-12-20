extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_02_0020.tscn"), "Coastal Leader")
	c_dialogue(["The settlement is stabilized. For now.", "I'm practical, I'm brave, and I'm exhausted.", "Thank you. Now we can focus on the bigger problem."], "Coastal Leader")
	c_release_player()
	c_release("player")
