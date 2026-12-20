extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for gardener
	# register_actor("gardener", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position gardener
	# c_enter("gardener", player_pos + Vector2(20, 0))

	c_dialogue(["You planted them? In real soil, under open sky?", "What does the sky look like?"], "Gardener")

	c_deliver_quest(preload("res://QuestSystem/Quests/SQ_02_0080.tscn"), "")

	# c_exit("gardener")
	c_release_player()
	c_release("player")
