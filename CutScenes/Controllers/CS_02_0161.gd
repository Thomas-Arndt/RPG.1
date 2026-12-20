extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_02_0140.tscn"), "Red Counterpart")
	c_dialogue(["Someone I've never met sent me my grandmother's ring?", "How is this possible?", "Tell them... tell them I remember."], "Red Counterpart")
	c_release_player()
	c_release("player")
