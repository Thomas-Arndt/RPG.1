extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for nomad
	# register_actor("nomad", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position nomad
	# c_enter("nomad", player_pos + Vector2(20, 0))

	c_dialogue(["I've lived in this desert for decades, but the ground shifted.", "I can't find my own supply caches."], "Nomad")

	c_give_quest(preload("res://QuestSystem/Quests/SQ_02_0150.tscn"), "")

	# c_exit("nomad")
	c_release_player()
	c_release("player")
