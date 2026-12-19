extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	register_actor("player", {"is_player": true})
	register_actor("fabio", {"is_fabio": true})
	c_enter("player", player_pos)
	c_close_backpack()
	c_wait(0.5)
	c_dialogue(["Bzzzt bzzzt bzzzt..."], "Fabio")
	c_wait(0.4)
	c_enter("fabio", player_pos + Vector2(22, 12))
	c_wait(0.3)
	c_dialogue([
		"Excellent, you can defend yourself. See how easy the incredible engineers at Fabrio-Tech make survival?",
		"Unfortunately, a majority of my schematics are currently inaccessible, along with some of my other functionality.",
		"Perhaps we should take a look around and while my systems undergo automatic repair procedures.",
	], "Fabio")
	c_wait(0.3)
	c_exit("fabio")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_01_0020.tscn"), "")
	c_release_player()
	c_release("player")
