extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["You need to meet my associate. Maren.", "She's been tracking the crisis from the ground. If anyone knows where the worst problems are, it's her.", "She's based in WestLakeTown, south of here along the lake.", "She'll be good for you. You need someone who thinks in straight lines."], "Dr. Dochteur")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_01_0130.tscn"), "Dr. Dochteur")
	c_release_player()
	c_release("player")
