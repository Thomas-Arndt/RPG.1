extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_01_0050.tscn"), "Group Leader")
	c_dialogue(["The road toward the forest is completely overrun.", "We've been trying to clear it but we're outmatched.", "If you could help us push through, we'd all be grateful."], "Group Leader")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_01_0060.tscn"), "Group Leader")
	c_release_player()
	c_release("player")
