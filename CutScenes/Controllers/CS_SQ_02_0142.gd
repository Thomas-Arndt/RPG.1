extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/SQ_02_0140.tscn"), "Red Desert Commander")
	c_dialogue(["All accounted for.", "The saboteur wanted them dead to slow us down. You chose to save them instead.", "That's not a soldier's calculation. It's a better one."], "Red Desert Commander")
	c_release_player()
	c_release("player")
