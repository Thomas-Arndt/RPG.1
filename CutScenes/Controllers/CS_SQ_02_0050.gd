extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["Food. Textiles. Dyes. We have surplus.", "What we don't have is metal — proper metal, worked metal.", "You say the other side has forges? I have a business proposition."], "Green Trader")
	c_give_quest(preload("res://QuestSystem/Quests/SQ_02_0050.tscn"), "Green Trader")
	c_release_player()
	c_release("player")
