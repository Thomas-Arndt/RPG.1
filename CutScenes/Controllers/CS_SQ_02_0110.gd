extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["My family's had this stone for generations. One edge jagged where it was broken.", "My grandmother said there was another half. Up there.", "If you're going back... look for it."], "Red Soldier")
	c_give_quest(preload("res://QuestSystem/Quests/SQ_02_0110.tscn"), "Red Soldier")
	c_release_player()
	c_release("player")
