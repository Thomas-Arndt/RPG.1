extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/SQ_02_0040.tscn"), "Independent Researcher")
	c_dialogue(["The energy gradient is accelerating. That's not cyclical. That's catastrophic.", "I was wrong. I'll send my notes to Dr. Dochteur.", "He may be eccentric, but he was right about the trajectory."], "Independent Researcher")
	c_release_player()
	c_release("player")
