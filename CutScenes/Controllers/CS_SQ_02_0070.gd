extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for engineer
	# register_actor("engineer", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position engineer
	# c_enter("engineer", player_pos + Vector2(20, 0))

	c_dialogue(["Families in Section 7 have been breathing recycled air for three weeks.", "I need someone to find the blockage."], "Engineer")

	c_give_quest(preload("res://QuestSystem/Quests/SQ_02_0070.tscn"), "")

	# c_exit("engineer")
	c_release_player()
	c_release("player")
