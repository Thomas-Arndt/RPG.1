extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["You're the one Maren talks about!", "I'm building a portable void detector. Maren says it's ambitious for my skill level.", "She means impossible. But I think it'll work. I just need a few things."], "Apprentice")
	c_give_quest(preload("res://QuestSystem/Quests/SQ_01_0060.tscn"), "Apprentice")
	c_release_player()
	c_release("player")
