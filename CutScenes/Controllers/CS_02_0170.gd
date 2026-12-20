extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_02_0160.tscn"), "Red Dr. Dochteur")
	c_dialogue(["You're from another dimension. My counterpart sent you.", "What can you do?", "Find the right frequency, apply sufficient force, problem solved."], "Red Dr. Dochteur")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_02_0170.tscn"), "Red Dr. Dochteur")
	c_release_player()
	c_release("player")
