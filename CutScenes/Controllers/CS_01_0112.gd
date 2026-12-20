extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_01_0110.tscn"), "Dr. Dochteur")
	c_dialogue(["Your world is almost certainly in the affected region.", "If this isn't fixed, there won't be a home for you to return to."], "Dr. Dochteur")
	c_dialogue(["I just want to go home."], "PC")
	c_dialogue(["Then help me fix this, and you can."], "Dr. Dochteur")
	c_release_player()
	c_release("player")
