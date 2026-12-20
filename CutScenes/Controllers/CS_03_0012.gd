extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	register_actor("fabio", {"is_fabio": true})

	c_enter("player", player_pos)
	c_enter("fabio", player_pos + Vector2(20, 10))

	c_dialogue(["Your origin is atypical. Your experiences are not.", "Every choice you have made, every relationship you have built - those events are real.", "They happened. They matter. You matter."], "Fabio")

	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_03_0010.tscn"), "")

	c_exit("fabio")
	c_release_player()
	c_release("player")
