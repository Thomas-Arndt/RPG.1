extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for doctor
	# register_actor("doctor", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})
	# TODO: Set reference for maren
	# register_actor("maren", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})
	# TODO: Set reference for marin
	# register_actor("marin", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position doctor
	# c_enter("doctor", player_pos + Vector2(20, 0))
	# TODO: Position maren
	# c_enter("maren", player_pos + Vector2(40, 0))
	# TODO: Position marin
	# c_enter("marin", player_pos + Vector2(60, 0))

	c_dialogue(["Synchronized activation at all three rift sites.", "Energy channeled through a living conduit in the In-Between."], "Dr. Dochteur")

	c_give_quest(preload("res://QuestSystem/Quests/MQ_03_0040.tscn"), "")
	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_03_0040.tscn"), "")

	# c_exit("doctor")
	# c_exit("maren")
	# c_exit("marin")
	c_release_player()
	c_release("player")
