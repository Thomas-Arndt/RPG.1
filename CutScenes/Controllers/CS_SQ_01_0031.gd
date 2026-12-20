extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for cartographer
	# register_actor("cartographer", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position cartographer
	# c_enter("cartographer", player_pos + Vector2(20, 0))

	c_dialogue(["My fears confirmed. But at least now we know.", "Here - an updated map with the corrected routes."], "Cartographer")

	c_deliver_quest(preload("res://QuestSystem/Quests/SQ_01_0030.tscn"), "")

	# c_exit("cartographer")
	c_release_player()
	c_release("player")
