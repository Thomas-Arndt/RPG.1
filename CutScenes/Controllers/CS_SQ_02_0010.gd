extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["Storm season's in a few weeks.", "Without this breakwater, the first big wave will take half the harbor.", "I can rebuild it but not fast enough alone."], "Coastal Builder")
	c_give_quest(preload("res://QuestSystem/Quests/SQ_02_0010.tscn"), "Coastal Builder")
	c_release_player()
	c_release("player")
