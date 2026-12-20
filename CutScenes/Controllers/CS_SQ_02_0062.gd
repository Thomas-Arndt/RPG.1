extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for elder
	# register_actor("elder", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position elder
	# c_enter("elder", player_pos + Vector2(20, 0))

	c_dialogue(["We were one people, once.", "Before whatever happened to split us apart."], "Elder")

	c_deliver_quest(preload("res://QuestSystem/Quests/SQ_02_0060.tscn"), "")

	# c_exit("elder")
	c_release_player()
	c_release("player")
