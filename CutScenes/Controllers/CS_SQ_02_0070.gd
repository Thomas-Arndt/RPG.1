extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["Command says it's not critical — nobody's dying.", "But families in Section 7 have been breathing recycled air for three weeks.", "Kids are getting headaches. I need someone to find the blockage."], "Red Engineer")
	c_give_quest(preload("res://QuestSystem/Quests/SQ_02_0070.tscn"), "Red Engineer")
	c_release_player()
	c_release("player")
