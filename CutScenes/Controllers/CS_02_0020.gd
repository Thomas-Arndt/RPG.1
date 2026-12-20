extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["Our defenses are failing. Breaches in barricades, creatures in the storage areas.", "There's a resident trapped near the east wall.", "Can you help us shore things up?"], "Coastal Leader")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_02_0020.tscn"), "Coastal Leader")
	c_release_player()
	c_release("player")
