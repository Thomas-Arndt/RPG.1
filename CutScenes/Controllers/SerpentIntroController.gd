extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	register_actor("player", {"is_player": true})
	c_enter("player", get_tree().get_nodes_in_group("Player")[0].global_position)
	c_wait(0.75)
	c_screen_shake()
	c_hop_up("player")
	c_hop_down("player")
	c_wait(1.5)
	c_stop_screen_shake()
	c_custom("RELEASE_SERPENT")
	c_release("player")
	c_release_player()

func custom_actions(action_name, args):
	match action_name:
		"RELEASE_SERPENT":
			var head = get_tree().get_nodes_in_group("SerpentHead")[0]
			head.state = head.states.STAMPEDE
			run_cut_scene()
