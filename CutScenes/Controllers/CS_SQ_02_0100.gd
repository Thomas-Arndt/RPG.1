extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["I've been compiling data — tunnel geology, air composition, population health.", "If the surface version of me is anything like me, she'll know what to do with this.", "Take it to her. And bring back whatever she has."], "Marin")
	c_give_quest(preload("res://QuestSystem/Quests/SQ_02_0100.tscn"), "Marin")
	c_release_player()
	c_release("player")
