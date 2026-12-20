extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	register_actor("fabio", {"is_fabio": true})
	c_enter("player", player_pos)
	c_enter("fabio", player_pos + Vector2(22, 12))
	c_wait(0.5)
	c_dialogue(["I've mapped the old city for twenty years. But the deep sections...", "I'm a scholar, not a soldier.", "Your companion can translate faster than I can in a lifetime. Four inscriptions. That's all I need."], "Red Historian")
	c_give_quest(preload("res://QuestSystem/Quests/SQ_02_0090.tscn"), "Red Historian")
	c_exit("fabio")
	c_release_player()
	c_release("player")
