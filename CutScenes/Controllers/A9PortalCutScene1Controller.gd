extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	choreography.append([WAIT, 2.5])
	choreography.append([ENTER, Vector2(561, -595)])
	choreography.append([WAIT, 1.65])
	choreography.append([CLOSE_PORTAL])
	choreography.append([PAUSE_FOR_DIALOGUE, []])
	choreography.append([PAUSE_FOR_DIALOGUE, []])
	choreography.append([PAUSE_FOR_DIALOGUE, []])
	choreography.append([WAIT, 0.5])
	choreography.append([OPEN_PORTAL])
	choreography.append([WAIT, 3])
	choreography.append([CLOSE_PORTAL])
	choreography.append([WAIT, 2])
	choreography.append([EXIT])

func custom_actions(action_name, args):
	match action_name:
		_:
			pass

