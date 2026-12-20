extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for elder
	# register_actor("elder", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position elder
	# c_enter("elder", player_pos + Vector2(20, 0))

	c_dialogue(["There's an eccentric researcher who lives deep in the forest.", "Studies dimensions or something. Most folks think he's cracked."], "Elder")

	c_give_quest(preload("res://QuestSystem/Quests/MQ_01_0050.tscn"), "")

	# c_exit("elder")
	c_release_player()
	c_release("player")
