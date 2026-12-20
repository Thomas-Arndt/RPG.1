extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/SQ_01_0060.tscn"), "Apprentice")
	c_dialogue(["You're the one going into dangerous places. If it beeps a lot, run.", "This apprentice is determined. Mark my words."], "Apprentice")
	c_release_player()
	c_release("player")
