extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for scout_leader
	# register_actor("scout_leader", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position scout_leader
	# c_enter("scout_leader", player_pos + Vector2(20, 0))

	c_dialogue(["There's water under there. We can't dig deep enough from above."], "Scout Leader")

	c_give_quest(preload("res://QuestSystem/Quests/SQ_02_0120.tscn"), "")

	# c_exit("scout_leader")
	c_release_player()
	c_release("player")
