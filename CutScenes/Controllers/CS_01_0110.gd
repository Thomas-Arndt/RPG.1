extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for doctor
	# register_actor("doctor", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position doctor
	# c_enter("doctor", player_pos + Vector2(20, 0))

	c_dialogue(["Sit down. This is going to take a moment to explain.", "Parallel dimensions are real and layered.", "A tear has formed. Void energy is leaking through."], "Dr. Dochteur")

	c_give_quest(preload("res://QuestSystem/Quests/MQ_01_0110.tscn"), "")

	# c_exit("doctor")
	c_release_player()
	c_release("player")
