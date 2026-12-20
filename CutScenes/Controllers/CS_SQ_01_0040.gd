extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["Sorry — three plants. One smells like copper, one has purple veins, one grows only in shadow.", "I need them for analysis. The void energy is affecting local flora in predictable ways."], "Dr. Dochteur")
	c_give_quest(preload("res://QuestSystem/Quests/SQ_01_0040.tscn"), "Dr. Dochteur")
	c_release_player()
	c_release("player")
