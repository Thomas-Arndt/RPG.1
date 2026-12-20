extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for red_counterpart
	# register_actor("red_counterpart", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position red_counterpart
	# c_enter("red_counterpart", player_pos + Vector2(20, 0))

	c_dialogue(["Someone I've never met sent me my grandmother's ring?", "How is this possible?"], "NPC")

	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_02_0140.tscn"), "")

	# c_exit("red_counterpart")
	c_release_player()
	c_release("player")
