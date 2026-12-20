extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/SQ_02_0030.tscn"), "Green Coastal Resident")
	c_dialogue(["They're real. They're actually real.", "The abstract idea becomes viscerally personal."], "Green Coastal Resident")
	c_release_player()
	c_release("player")
