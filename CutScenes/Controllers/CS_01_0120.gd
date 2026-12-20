extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["Before I send you into real danger, I need to observe something.", "There's a small, contained void breach near my property.", "I need you to interact with it while I take readings."], "Dr. Dochteur")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_01_0120.tscn"), "Dr. Dochteur")
	c_release_player()
	c_release("player")
