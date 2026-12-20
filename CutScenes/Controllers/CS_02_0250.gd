extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["The monster is gone! You did it!", "We don't have much, but please — rest here.", "The road west is clear now."], "Hut-dweller")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_02_0250.tscn"), "Hut-dweller")
	c_release_player()
	c_release("player")
