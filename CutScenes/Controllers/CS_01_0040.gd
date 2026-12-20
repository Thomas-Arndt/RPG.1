extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_01_0030.tscn"), "TinyTown Resident")
	c_dialogue(["These blob things have gotten into my root cellar!", "I've tried everything but they just keep coming.", "Could you help me clear them out?"], "TinyTown Resident")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_01_0040.tscn"), "TinyTown Resident")
	c_release_player()
	c_release("player")
