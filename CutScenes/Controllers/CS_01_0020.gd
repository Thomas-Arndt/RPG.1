extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_01_0010.tscn"), "Farmer")
	c_dialogue(["Another one of those tremors knocked the fence down...", "Hm? Oh — you look lost.", "Head down the road. TinyTown's not far. Maybe someone there can help you."], "Farmer")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_01_0020.tscn"), "Farmer")
	c_release_player()
	c_release("player")
