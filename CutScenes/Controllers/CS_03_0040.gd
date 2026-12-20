extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_03_0040.tscn"), "Dr. Dochteur")
	c_dialogue(["Synchronized activation at all three rift sites.", "Energy channeled through a living conduit in the In-Between.", "The conduit will be trapped when the void collapses. There is no way out."], "Dr. Dochteur")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_03_0040.tscn"), "Dr. Dochteur")
	c_release_player()
	c_release("player")
