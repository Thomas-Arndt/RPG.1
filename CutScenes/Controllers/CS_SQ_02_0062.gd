extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/SQ_02_0060.tscn"), "TinyTown Elder")
	c_dialogue(["The elder fits the words to the melody.", "For the first time in generations, the song is whole.", "We were one people, once. Before whatever happened to split us apart."], "TinyTown Elder")
	c_release_player()
	c_release("player")
