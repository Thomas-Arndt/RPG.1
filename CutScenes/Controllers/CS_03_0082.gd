extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_03_0080.tscn"), "PC")
	c_dialogue(["The weight settles silently.", "The PC doesn't argue.", "They already knew."], "PC")
	c_release_player()
	c_release("player")
