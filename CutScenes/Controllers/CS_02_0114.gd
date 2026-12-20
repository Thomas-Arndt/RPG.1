extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_02_0110.tscn"), "Red Commander")
	c_dialogue(["You're not considered an immediate threat. For now.", "That way leads to the nothing-place. You came from there, you can go back."], "Red Commander")
	c_release_player()
	c_release("player")
