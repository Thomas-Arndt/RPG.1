extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for farmer
	# register_actor("farmer", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position farmer
	# c_enter("farmer", player_pos + Vector2(20, 0))

	c_dialogue(["Head down the road. TinyTown's not far. Maybe someone there can help you."], "Farmer")

	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_01_0010.tscn"), "")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_01_0020.tscn"), "")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_01_0030.tscn"), "")

	# c_exit("farmer")
	c_release_player()
	c_release("player")
