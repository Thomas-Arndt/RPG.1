extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/SQ_01_0040.tscn"), "Dr. Dochteur")
	c_dialogue(["Yes, yes — the cellular structure is consistent with dimensional bleed.", "The energy follows patterns. If it follows patterns, it can be predicted.", "If it can be predicted...", "Here — help yourself to my supply chest."], "Dr. Dochteur")
	c_release_player()
	c_release("player")
