extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["Plenty of dried fruit. No way to preserve meat — it goes bad in a day out here.", "I heard the tunnel people can cure meat that lasts for months.", "You go between. You could ask."], "Green Camp Cook")
	c_give_quest(preload("res://QuestSystem/Quests/SQ_02_0130.tscn"), "Green Camp Cook")
	c_release_player()
	c_release("player")
