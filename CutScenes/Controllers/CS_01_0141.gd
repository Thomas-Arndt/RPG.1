extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_01_0140.tscn"), "Maren")
	c_dialogue(["Here — supplies for the journey. And a way to reach me if you need to.", "Come back to me when it's done. I want to hear everything.", "And be careful — you're the only person I've met who can actually do this."], "Maren")
	c_release_player()
	c_release("player")
