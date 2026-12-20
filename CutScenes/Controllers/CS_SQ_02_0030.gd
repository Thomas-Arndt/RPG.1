extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["You can go to the other side. You've met... people there. People like us.", "What do you even say to yourself? 'Dear me, I hope you're doing well'?", "Would you carry this letter? Please."], "Green Coastal Resident")
	c_give_quest(preload("res://QuestSystem/Quests/SQ_02_0030.tscn"), "Green Coastal Resident")
	c_release_player()
	c_release("player")
