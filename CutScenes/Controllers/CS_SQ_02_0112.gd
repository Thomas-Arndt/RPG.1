extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/SQ_02_0110.tscn"), "Red Soldier")
	c_dialogue(["Generations of my family, holding onto half a stone they didn't understand.", "And somewhere up there, another family did the same.", "We were one people. Before whatever split us apart."], "Red Soldier")
	c_release_player()
	c_release("player")
