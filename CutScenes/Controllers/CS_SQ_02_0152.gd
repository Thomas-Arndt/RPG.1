extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/SQ_02_0150.tscn"), "Green Desert Nomad")
	c_dialogue(["Good. Good. This is enough.", "The city moves. The desert moves. I move. We understand each other.", "I can guide you to where the Desert City is now, if you need."], "Green Desert Nomad")
	c_release_player()
	c_release("player")
