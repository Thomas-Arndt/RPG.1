extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_02_0120.tscn"), "Dr. Dochteur")
	c_dialogue(["These soldiers who detained you — tell me about them.", "A whole civilization underground. A parallel of ours, shaped by different pressures.", "Everyone has a counterpart. When you do meet them... pay attention."], "Dr. Dochteur")
	c_release_player()
	c_release("player")
