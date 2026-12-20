extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["Please! My partner went out foraging and hasn't come back!", "They went toward the old cave... I'm so worried!"], "Frantic NPC")
	c_give_quest(preload("res://QuestSystem/Quests/MQ_01_0080.tscn"), "Frantic NPC")
	c_release_player()
	c_release("player")
