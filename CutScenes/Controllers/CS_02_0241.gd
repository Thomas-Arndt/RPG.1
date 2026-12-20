extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	register_actor("fabio", {"is_fabio": true})
	c_enter("player", player_pos)
	c_enter("fabio", player_pos + Vector2(22, 12))
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_02_0240.tscn"), "Fabio")
	c_dialogue(["The boss is gone. Corruption fades. The standing stones settle.", "The road blockages east of A12 begin to clear.", "New In-Between platforms connected."], "Fabio")
	c_exit("fabio")
	c_release_player()
	c_release("player")
