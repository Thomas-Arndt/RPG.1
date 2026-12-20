extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	# TODO: Position actors when placed in scene
	register_actor("player", {"is_player": true})
	c_enter("player", player_pos)
	c_wait(0.5)
	c_dialogue(["No parallel version of you exists in any dimension.", "Your interaction with void energy is unique — attracted, not repelled.", "The ancient records describe manifestations. Entities created by reality to heal wounds.", "You are the multiverse's antibody. Your memories of home are fabricated.", "There is no home to return to. There never was."], "Dr. Dochteur")
	c_release_player()
	c_release("player")
