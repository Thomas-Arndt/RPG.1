extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for builder
	# register_actor("builder", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position builder
	# c_enter("builder", player_pos + Vector2(20, 0))

	c_dialogue(["She'll hold now. The sea does what it does, but we're ready."], "Builder")

	c_deliver_quest(preload("res://QuestSystem/Quests/SQ_02_0010.tscn"), "")

	# c_exit("builder")
	c_release_player()
	c_release("player")
