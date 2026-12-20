extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for apprentice
	# register_actor("apprentice", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position apprentice
	# c_enter("apprentice", player_pos + Vector2(20, 0))

	c_dialogue(["You're the one Maren talks about.", "I'm building something - a portable void detector.", "I just need a few things."], "Apprentice")

	c_give_quest(preload("res://QuestSystem/Quests/SQ_01_0060.tscn"), "")

	# c_exit("apprentice")
	c_release_player()
	c_release("player")
