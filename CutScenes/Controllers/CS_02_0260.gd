extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["The desert is unreachable from the Green surface.", "Red tunnels are the only route. The military will support you.", "First time Red allies are actively contributing to the mission."], "Maren")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_02_0260.tscn"), "Maren")
	c_release_player()
	c_release("player")
