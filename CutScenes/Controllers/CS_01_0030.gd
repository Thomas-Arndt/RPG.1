extends "res://CutScenes/Controllers/CutSceneController.gd"


func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})

	c_enter("player", player_pos)

	c_dialogue(["Where are you from?", "That doesn't match any place I know of..."], "NPC")

	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_01_0020.tscn"), "")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_01_0030.tscn"), "")

	c_release_player()
	c_release("player")
