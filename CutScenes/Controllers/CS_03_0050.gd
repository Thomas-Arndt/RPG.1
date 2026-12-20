extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["I've arranged a council meeting. Green leadership is willing but afraid.", "Trusting an unknown culture. Sending people to dangerous sites.", "They need convincing."], "Maren")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_03_0050.tscn"), "Maren")
	c_release_player()
	c_release("player")
