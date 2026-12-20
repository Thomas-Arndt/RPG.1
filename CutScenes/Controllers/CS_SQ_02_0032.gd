extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for green_resident
	# register_actor("green_resident", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position green_resident
	# c_enter("green_resident", player_pos + Vector2(20, 0))

	c_dialogue(["They're real. They're actually real."], "Resident")

	c_deliver_quest(preload("res://QuestSystem/Quests/SQ_02_0030.tscn"), "")

	# c_exit("green_resident")
	c_release_player()
	c_release("player")
