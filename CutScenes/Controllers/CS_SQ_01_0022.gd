extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for shopkeeper
	# register_actor("shopkeeper", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position shopkeeper
	# c_enter("shopkeeper", player_pos + Vector2(20, 0))

	c_dialogue(["No more blobs in the cheese! Thank you!"], "Shopkeeper")

	c_deliver_quest(preload("res://QuestSystem/Quests/SQ_01_0020.tscn"), "")

	# c_exit("shopkeeper")
	c_release_player()
	c_release("player")
