extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["Trail markers that haven't moved in decades are off by meters.", "The ground is moving. Not tremors — the land itself is shifting.", "I need someone to verify my markers before I lose my mind."], "Cartographer")
	c_give_quest(preload("res://QuestSystem/Quests/SQ_01_0030.tscn"), "Cartographer")
	c_release_player()
	c_release("player")
