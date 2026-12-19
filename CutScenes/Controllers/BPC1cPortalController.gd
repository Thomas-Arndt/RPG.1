extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	choreography.append([PAUSE_FOR_DIALOGUE, []])
	choreography.append([PAUSE_FOR_DIALOGUE, []])
	choreography.append([PAUSE_FOR_DIALOGUE, []])
	choreography.append([WAIT, 0.5])
	choreography.append([ENTER, Vector2(0, -85)])
	choreography.append([PAUSE_FOR_DIALOGUE, []])
	choreography.append([WAIT, 2])
	choreography.append([CLOSE_PORTAL])
	choreography.append([WAIT, 2])
	choreography.append([EXIT])

func custom_actions(action_name, args):
	match action_name:
		_:
			pass

