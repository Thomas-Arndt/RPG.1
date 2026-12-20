extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_03_0110.tscn"), "Fabio")
	c_dialogue(["All teams activate simultaneously.", "Energy flows — from Green, from Red, through the void, through the PC.", "Light. Overwhelming, warm, and final."], "Fabio")
	c_release_player()
	c_release("player")
