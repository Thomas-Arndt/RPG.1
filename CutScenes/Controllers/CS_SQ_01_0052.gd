extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/SQ_01_0050.tscn"), "Lakeside Fisher")
	c_dialogue(["So the lake isn't going to swallow us. That's good.", "The world is changing, but not all of it is bad."], "Lakeside Fisher")
	c_release_player()
	c_release("player")
