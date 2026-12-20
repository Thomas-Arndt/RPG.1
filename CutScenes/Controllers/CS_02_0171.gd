extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_deliver_quest(preload("res://QuestSystem/Quests/MQ_02_0170.tscn"), "Marin")
	c_dialogue(["And this is my assistant, Marin.", "...you look just like someone I know.", "Everyone has a twin on the other side. Who's yours?"], "Marin")
	c_release_player()
	c_release("player")
