extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["Maren and Marin meet face to face.", "They finish each other's sentences.", "They argue about methodology and agree on conclusions."], "Maren")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_03_0070.tscn"), "Maren")
	c_release_player()
	c_release("player")
