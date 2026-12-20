extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for leader
	# register_actor("leader", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position leader
	# c_enter("leader", player_pos + Vector2(20, 0))

	c_dialogue(["The road's open! Thank you. Be careful further in."], "Leader")

	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_01_0060.tscn"), "")

	# c_exit("leader")
	c_release_player()
	c_release("player")
