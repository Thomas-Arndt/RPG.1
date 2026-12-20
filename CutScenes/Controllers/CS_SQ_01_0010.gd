extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["The tremors cracked the fences. Livestock scattered. Crops trampled.", "I'm too overwhelmed to even ask for help, but...", "If you have the time, the farm could use a hand."], "Farmer")
	c_give_quest(preload("res://QuestSystem/Quests/SQ_01_0010.tscn"), "Farmer")
	c_release_player()
	c_release("player")
