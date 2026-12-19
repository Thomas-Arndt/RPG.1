extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	register_actor("fabio", {"is_fabio": true})
	c_enter("fabio", get_tree().get_nodes_in_group("Player")[0].global_position)
	c_close_backpack()
	c_wait(0.5)
	var monologue = [
		"Bzzzt bzzzt bzzzt...",
	]
	c_dialogue(monologue, "Fabio")
	c_wait(0.7)
	monologue = [
		"Excellent, you can defend yourself. See how easy the incredible engineers at Fabrio-Tech make survival?",
		"Unfortunately, a majority of my schematics are currently inaccessible, along with some of my other functionality.",
		"Perhaps we should take a look around and while my systems undergo automatic repair procedures.",
	]
	c_dialogue(monologue, "Fabio")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_01_0020.tscn"), "")
	c_release_player()
	c_release("fabio")
