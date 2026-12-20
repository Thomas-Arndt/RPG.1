extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/SQ_01_0010.tscn"), "Farmer")
	c_dialogue(["You didn't have to do any of this.", "The fences are holding. The animals are back.", "You've got a standing place to rest here. Always."], "Farmer")
	c_release_player()
	c_release("player")
