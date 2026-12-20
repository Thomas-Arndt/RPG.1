extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for coastal_leader
	# register_actor("coastal_leader", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position coastal_leader
	# c_enter("coastal_leader", player_pos + Vector2(20, 0))

	c_dialogue(["The creature is somewhere inland, in territory we've been avoiding."], "Coastal Leader")

	c_give_quest(preload("res://QuestSystem/Quests/MQ_02_0030.tscn"), "")

	# c_exit("coastal_leader")
	c_release_player()
	c_release("player")
