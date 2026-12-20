extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})

	c_enter("player", player_pos)

	c_dialogue(["The professor's business. Fine. But you're being watched."], "Guard")

	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_02_0150.tscn"), "")

	c_release_player()
	c_release("player")
