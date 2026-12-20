extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["I've heard there are people in the other dimension. People like us.", "I want to send something — a family heirloom. Would you carry it?", "What do you even say to yourself? 'Nice to meet me'?"], "Green NPC")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_02_0140.tscn"), "Green NPC")
	c_release_player()
	c_release("player")
