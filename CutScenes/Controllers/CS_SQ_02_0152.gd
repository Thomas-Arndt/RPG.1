extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for nomad
	# register_actor("nomad", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position nomad
	# c_enter("nomad", player_pos + Vector2(20, 0))

	c_dialogue(["My whole life's work, buried under shifted sand.", "You've given it back to me."], "Nomad")

	c_deliver_quest(preload("res://QuestSystem/Quests/SQ_02_0150.tscn"), "")

	# c_exit("nomad")
	c_release_player()
	c_release("player")
