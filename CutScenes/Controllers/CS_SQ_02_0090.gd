extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for historian
	# register_actor("historian", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position historian
	# c_enter("historian", player_pos + Vector2(20, 0))

	c_dialogue(["The deep sections - I'm a scholar, not a fighter.", "Four inscriptions. That's all I need."], "Historian")

	c_give_quest(preload("res://QuestSystem/Quests/SQ_02_0090.tscn"), "")

	# c_exit("historian")
	c_release_player()
	c_release("player")
