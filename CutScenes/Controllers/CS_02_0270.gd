extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["The tunnels have collapsed. We need to surface in Green.", "Red engineers from below, Green scouts from above.", "You'll need to coordinate between the two groups."], "Fabio")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_02_0270.tscn"), "Fabio")
	c_release_player()
	c_release("player")
