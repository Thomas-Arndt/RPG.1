extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["Come in. Sit down.", "I've been working. Combined Fabio's data, my own research, Red Dochteur's findings.", "There's something I need to tell you."], "Dr. Dochteur")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_03_0010.tscn"), "Dr. Dochteur")
	c_release_player()
	c_release("player")
