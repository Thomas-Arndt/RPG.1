extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for historian
	# register_actor("historian", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position historian
	# c_enter("historian", player_pos + Vector2(20, 0))

	c_dialogue(["A cycle. A wound, a healer, a sacrifice, and then forgetting.", "You're not just passing through, are you?"], "Historian")

	c_deliver_quest(preload("res://QuestSystem/Quests/SQ_02_0090.tscn"), "")

	# c_exit("historian")
	c_release_player()
	c_release("player")
