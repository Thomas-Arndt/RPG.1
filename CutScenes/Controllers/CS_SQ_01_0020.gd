extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["Every time I clear the cellar, more come back.", "There's something down there feeding them.", "Can you take a look?"], "Shopkeeper")
	c_give_quest(preload("res://QuestSystem/Quests/SQ_01_0020.tscn"), "Shopkeeper")
	c_release_player()
	c_release("player")
