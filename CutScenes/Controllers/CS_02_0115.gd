extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["The Coast is transformed. Blobs are gone. The air is cleaner.", "You did this. I didn't think anyone could.", "I'm glad I was wrong."], "Coastal Leader")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_02_0115.tscn"), "Coastal Leader")
	c_release_player()
	c_release("player")
