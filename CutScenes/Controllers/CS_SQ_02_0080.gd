extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["I've been breeding these for fifteen years. Hardier each generation.", "Meant for real soil. Real sunlight.", "I'll never see the sky. But maybe these can."], "Red Gardener")
	c_give_quest(preload("res://QuestSystem/Quests/SQ_02_0080.tscn"), "Red Gardener")
	c_release_player()
	c_release("player")
