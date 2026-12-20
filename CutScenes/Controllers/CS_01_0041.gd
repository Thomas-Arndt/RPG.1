extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	register_actor("fabio", {"is_fabio": true})
	c_enter("player", player_pos)
	c_enter("fabio", player_pos + Vector2(22, 12))
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_01_0040.tscn"), "TinyTown Resident")
	c_dialogue(["Thank you! I don't know what I would have done."], "TinyTown Resident")
	c_dialogue(["This place... it feels like home but it isn't.", "The similarities are statistically significant but I cannot explain why."], "Fabio")
	c_exit("fabio")
	c_release_player()
	c_release("player")
