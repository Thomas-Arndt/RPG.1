extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	choreography.append([ENTER, get_tree().get_nodes_in_group("Player")[0].global_position])
	choreography.append([WAIT, 0.75])
	choreography.append([CUSTOM, "SHAKE", []])
	choreography.append([HOP_UP])
	choreography.append([HOP_DOWN])
	choreography.append([WAIT, 1.5])
	choreography.append([CUSTOM, "STOP_SHAKE", []])
	choreography.append([CUSTOM, "RELEASE_SERPENT", []])
	choreography.append([RELEASE_ACTOR])
	choreography.append([RELEASE_PLAYER])
func custom_actions(action_name, args):
	match action_name:
		"RELEASE_SERPENT":
			var head = get_tree().get_nodes_in_group("SerpentHead")[0]
			head.state = head.states.STAMPEDE
			run_cut_scene()
		"SHAKE":
			SignalBus.emit_signal("screen_shake", -1, 15, 5, 0)
			run_cut_scene()
		"STOP_SHAKE":
			SignalBus.emit_signal("stop_camera_effect", "screen_shake")
			run_cut_scene()
