extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})

	c_enter("player", player_pos)

	# TODO: Add dialogue for: Third boss intro, exists across both dimensions

	c_give_quest(preload("res://QuestSystem/Quests/MQ_02_0310.tscn"), "")

	c_release_player()
	c_release("player")
