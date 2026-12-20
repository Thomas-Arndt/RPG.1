extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for frantic_npc
	# register_actor("frantic_npc", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})
	# TODO: Set reference for forager
	# register_actor("forager", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})
	register_actor("fabio", {"is_fabio": true})

	c_enter("player", player_pos)
	# TODO: Position frantic_npc
	# c_enter("frantic_npc", player_pos + Vector2(20, 0))
	# TODO: Position forager
	# c_enter("forager", player_pos + Vector2(40, 0))
	c_enter("fabio", player_pos + Vector2(60, 10))

	c_dialogue(["You didn't have to do that."], "NPC")

	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_01_0080.tscn"), "")

	# c_exit("frantic_npc")
	# c_exit("forager")
	c_exit("fabio")
	c_release_player()
	c_release("player")
