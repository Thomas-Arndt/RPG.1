extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	register_actor("player", {"is_player": true})
	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_01_0010.tscn"), "")
	c_enter("player", get_tree().get_nodes_in_group("Player")[0].global_position)
	c_wait(0.5)
	var monologue = [
		"Bzzzt bzzzt bzzzt...",
	]
	c_dialogue(monologue, "Fabio")
	c_wait(0.7)
	monologue = [
		"Alright! I see you have enough materials. Let's get cookin'!",
		"Open the Fabrication Menu by pressing <F> and select the Survival Knife from the options.",
		"My energy reserves are low, but I should have plenty for this.",
	]
	c_dialogue(monologue, "Fabio")
	c_release_player()
	c_release("player")
