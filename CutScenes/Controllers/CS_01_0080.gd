extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for frantic_npc
	# register_actor("frantic_npc", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position frantic_npc
	# c_enter("frantic_npc", player_pos + Vector2(20, 0))

	c_dialogue(["Please! My partner went out foraging and hasn't come back. I'm so worried!"], "NPC")

	c_give_quest(preload("res://QuestSystem/Quests/MQ_01_0080.tscn"), "")

	# c_exit("frantic_npc")
	c_release_player()
	c_release("player")
