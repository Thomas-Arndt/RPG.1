extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["The Coast used to be beautiful. Now it's a warzone.", "A massive creature appeared weeks ago — see-through, like a ghost.", "Since then, the blobs have multiplied. Some of us have fled."], "Coastal NPC")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_02_0010.tscn"), "Coastal NPC")
	c_release_player()
	c_release("player")
