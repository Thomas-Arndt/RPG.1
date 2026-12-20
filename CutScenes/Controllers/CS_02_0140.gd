extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for green_npc
	# register_actor("green_npc", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position green_npc
	# c_enter("green_npc", player_pos + Vector2(20, 0))

	c_dialogue(["What do you even say to yourself?", "Nice to meet me?"], "NPC")

	c_give_quest(preload("res://QuestSystem/Quests/MQ_02_0140.tscn"), "")

	# c_exit("green_npc")
	c_release_player()
	c_release("player")
