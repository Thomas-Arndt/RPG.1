extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for resident
	# register_actor("resident", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position resident
	# c_enter("resident", player_pos + Vector2(20, 0))

	c_dialogue(["These blob creatures have infested my root cellar. Can you help clear them out?"], "Resident")

	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_01_0030.tscn"), "")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_01_0040.tscn"), "")

	# c_exit("resident")
	c_release_player()
	c_release("player")
