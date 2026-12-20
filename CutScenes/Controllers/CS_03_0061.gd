extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for commander
	# register_actor("commander", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position commander
	# c_enter("commander", player_pos + Vector2(20, 0))

	c_dialogue(["I don't do this for the surface people.", "I do this for us."], "Commander")

	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_03_0060.tscn"), "")

	# c_exit("commander")
	c_release_player()
	c_release("player")
