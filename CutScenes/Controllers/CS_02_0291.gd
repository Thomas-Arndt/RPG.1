extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_02_0290.tscn"), "Fabio")
	c_dialogue(["The underground people know what they're doing."], "Green Scout")
	c_dialogue(["The surface-dwellers are tougher than they look."], "Red Soldier")
	c_release_player()
	c_release("player")
