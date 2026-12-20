extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/SQ_03_0010.tscn"), "Green Mountain Guide")
	c_dialogue(["I've climbed these mountains my whole life. Never thought the way through was down.", "The tunnel surveyor says: 'We've been digging for generations. Never thought the way out was up.'", "The mountains were a barrier. Now they're a bridge."], "Green Mountain Guide")
	c_release_player()
	c_release("player")
