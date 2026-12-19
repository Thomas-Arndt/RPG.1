extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	choreography.append([CUSTOM, "ENTER", []])
	choreography.append([EMOTE, "exclamation", "show"])
	choreography.append([HOP_UP])
	choreography.append([HOP_DOWN])
	choreography.append([EMOTE, "exclamation", "hide"])
	choreography.append([WAIT, 0.15])
	choreography.append([RELEASE_ACTOR])
	choreography.append([RELEASE_PLAYER])
	
func custom_actions(action_name, args):
	match action_name:
		"ENTER":
			actor = get_tree().get_nodes_in_group("Player")[0]
			actor.state_machine_pause()
			toggle_visible_on()
			run_cut_scene()
		_:
			pass
		
