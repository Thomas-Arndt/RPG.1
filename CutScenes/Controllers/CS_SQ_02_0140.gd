extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["Patrol 9 went silent six hours ago.", "I can't send another squad — I don't have the numbers.", "You've proven yourself. Find them."], "Red Desert Commander")
	c_give_quest(preload("res://QuestSystem/Quests/SQ_02_0140.tscn"), "Red Desert Commander")
	c_release_player()
	c_release("player")
