extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["If you're looking for answers about the strange things happening...", "Dr. Dochteur lives deep in the forest. Studies dimensions or something.", "Most folks think he's cracked. But he might be the only one who understands."], "Town Elder")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_01_0050.tscn"), "Town Elder")
	c_release_player()
	c_release("player")
