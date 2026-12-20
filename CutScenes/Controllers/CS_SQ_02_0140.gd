extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for desert_commander
	# register_actor("desert_commander", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position desert_commander
	# c_enter("desert_commander", player_pos + Vector2(20, 0))

	c_dialogue(["Patrol 9 went silent six hours ago.", "Find them."], "Commander")

	c_give_quest(preload("res://QuestSystem/Quests/SQ_02_0140.tscn"), "")

	# c_exit("desert_commander")
	c_release_player()
	c_release("player")
