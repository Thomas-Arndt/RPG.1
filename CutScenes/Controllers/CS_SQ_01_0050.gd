extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for fisher
	# register_actor("fisher", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position fisher
	# c_enter("fisher", player_pos + Vector2(20, 0))

	c_dialogue(["Every night for a week now. Lights under the water.", "Beautiful, honestly. But nothing natural does that."], "Fisher")

	c_give_quest(preload("res://QuestSystem/Quests/SQ_01_0050.tscn"), "")

	# c_exit("fisher")
	c_release_player()
	c_release("player")
