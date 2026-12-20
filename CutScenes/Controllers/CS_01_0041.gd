extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for resident
	# register_actor("resident", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})
	register_actor("fabio", {"is_fabio": true})

	c_enter("player", player_pos)
	# TODO: Position resident
	# c_enter("resident", player_pos + Vector2(20, 0))
	c_enter("fabio", player_pos + Vector2(40, 10))

	c_dialogue(["Thank you! I don't know what those things are, but at least they're gone now."], "Resident")
	c_dialogue(["The similarities are statistically significant but I cannot explain why."], "Fabio")

	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_01_0040.tscn"), "")

	# c_exit("resident")
	c_exit("fabio")
	c_release_player()
	c_release("player")
