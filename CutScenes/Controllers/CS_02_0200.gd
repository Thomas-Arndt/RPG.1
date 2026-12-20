extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_02_0200.tscn"), "Red Commander")
	c_dialogue(["You can fight. You care about our people. The professor says you can do something about the creature.", "I'm inclined to let you try.", "Marin will guide you."], "Red Commander")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_02_0200.tscn"), "Red Commander")
	c_release_player()
	c_release("player")
