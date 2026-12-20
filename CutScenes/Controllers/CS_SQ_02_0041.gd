extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for researcher
	# register_actor("researcher", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position researcher
	# c_enter("researcher", player_pos + Vector2(20, 0))

	c_dialogue(["I was wrong about the rifts closing on their own.", "I'll send my notes to Dr. Dochteur."], "Researcher")

	c_deliver_quest(preload("res://QuestSystem/Quests/SQ_02_0040.tscn"), "")

	# c_exit("researcher")
	c_release_player()
	c_release("player")
