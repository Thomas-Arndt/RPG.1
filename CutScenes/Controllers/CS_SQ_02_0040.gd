extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["The good doctor means well, but he's been wrong before.", "The rifts may be a natural cycle — intervening could make it worse.", "I need three void samples from specific locations to prove my case."], "Independent Researcher")
	c_give_quest(preload("res://QuestSystem/Quests/SQ_02_0040.tscn"), "Independent Researcher")
	c_release_player()
	c_release("player")
