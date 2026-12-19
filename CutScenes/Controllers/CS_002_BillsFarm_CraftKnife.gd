extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	register_actor("player", {"is_player": true})
	register_actor("fabio", {"is_fabio": true})
	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_01_0010.tscn"), "")
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["Bzzzt bzzzt bzzzt..."], "Fabio")
	c_wait(0.4)
	c_enter("fabio", player_pos + Vector2(22, 12))
	c_wait(0.3)
	c_dialogue([
		"Alright! I see you have enough materials. Let's get cookin'!",
		"Open the Fabrication Menu by pressing <F> and select the Survival Knife from the options.",
		"My energy reserves are low, but I should have plenty for this.",
	], "Fabio")
	c_wait(0.3)
	c_exit("fabio")
	c_release_player()
	c_release("player")
