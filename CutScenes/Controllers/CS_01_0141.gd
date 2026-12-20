extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	# TODO: Set reference for maren
	# register_actor("maren", {"reference": preload("res://NPC/NPCVariants/PLACEHOLDER.tscn")})

	c_enter("player", player_pos)
	# TODO: Position maren
	# c_enter("maren", player_pos + Vector2(20, 0))

	c_dialogue(["Come back to me when it's done.", "Be careful - you're the only person I've met who can actually do this."], "Maren")

	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_01_0140.tscn"), "")

	# c_exit("maren")
	c_release_player()
	c_release("player")
