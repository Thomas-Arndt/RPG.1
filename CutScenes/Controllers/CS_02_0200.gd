extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for commander
	# register_actor("commander", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})
	# TODO: Set reference for marin
	# register_actor("marin", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position commander
	# c_enter("commander", player_pos + Vector2(20, 0))
	# TODO: Position marin
	# c_enter("marin", player_pos + Vector2(40, 0))

	c_dialogue(["You can fight. You care about our people.", "I'm inclined to let you try."], "Commander")

	c_give_quest(preload("res://QuestSystem/Quests/MQ_02_0200.tscn"), "")
	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_02_0200.tscn"), "")

	# c_exit("commander")
	# c_exit("marin")
	c_release_player()
	c_release("player")
