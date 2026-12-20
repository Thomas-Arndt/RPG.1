extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["Teams are moving into position at all three rift sites.", "Visit each one. Confirm readiness."], "Maren")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_03_0090.tscn"), "Maren")
	c_release_player()
	c_release("player")
