extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["The military doesn't hand out access based on a scientist's word.", "A void incursion has breached a tunnel near a residential area.", "Perfect opportunity to show what you can do."], "Marin")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_02_0180.tscn"), "Marin")
	c_release_player()
	c_release("player")
