extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for red_doctor
	# register_actor("red_doctor", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})
	# TODO: Set reference for marin
	# register_actor("marin", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position red_doctor
	# c_enter("red_doctor", player_pos + Vector2(20, 0))
	# TODO: Position marin
	# c_enter("marin", player_pos + Vector2(40, 0))

	c_dialogue(["You're from another dimension. My counterpart sent you.", "What can you do?"], "Red Dr. Dochteur")

	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_02_0160.tscn"), "")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_02_0170.tscn"), "")

	# c_exit("red_doctor")
	# c_exit("marin")
	c_release_player()
	c_release("player")
