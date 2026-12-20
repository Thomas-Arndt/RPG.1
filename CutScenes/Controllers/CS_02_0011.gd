extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_02_0010.tscn"), "Coastal NPC")
	c_dialogue(["You're not from around here, but anyone willing to help is welcome.", "We're fishing families, boat builders. We understand weather, not monsters."], "Coastal NPC")
	c_release_player()
	c_release("player")
