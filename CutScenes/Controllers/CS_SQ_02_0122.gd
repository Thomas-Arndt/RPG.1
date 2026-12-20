extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/SQ_02_0120.tscn"), "Green Scout Leader")
	c_dialogue(["Water flows — up to the surface, down to the tunnels.", "Both teams drink from the same source.", "A well where there was nothing. Neither culture could have built it alone."], "Green Scout Leader")
	c_release_player()
	c_release("player")
