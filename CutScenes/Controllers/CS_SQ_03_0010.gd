extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["I can get halfway from above.", "The tunnel surveyor says they can get halfway from below.", "If someone could connect the two halves..."], "Green Mountain Guide")
	c_give_quest(preload("res://QuestSystem/Quests/SQ_03_0010.tscn"), "Green Mountain Guide")
	c_release_player()
	c_release("player")
