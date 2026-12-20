extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	register_actor("fabio", {"is_fabio": true})
	c_enter("player", player_pos)
	c_enter("fabio", player_pos + Vector2(22, 12))
	c_wait(0.5)
	c_dialogue(["The inner sections. Stronger creatures. More complex puzzles.", "Unstable structures, electrical traps from old infrastructure.", "Previous civilizations failed to stop this cycle."], "Fabio")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_02_0220.tscn"), "Fabio")
	c_exit("fabio")
	c_release_player()
	c_release("player")
