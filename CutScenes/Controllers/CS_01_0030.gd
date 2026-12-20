extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_01_0020.tscn"), "TinyTown NPC")
	c_dialogue(["Welcome to TinyTown. You're... not from around here, are you?", "Where are you from, exactly?", "...I've never heard of a place like that."], "TinyTown NPC")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_01_0030.tscn"), "TinyTown NPC")
	c_release_player()
	c_release("player")
