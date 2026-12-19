extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	choreography.append([ENTER, Vector2(65, 160)])
	choreography.append([WAIT, 2.5])
	choreography.append([HOP_UP])
	choreography.append([HOP_DOWN])
	choreography.append([WAIT, 0.75])
	var monologue = [
		"Oh my, oh me, what's this I see?",
		"Someone has followed most tenaciously.",
		"I'll run away and sweep my tracks,",
		"That should keep them off my backs."
	]
	choreography.append([DIALOGUE, monologue, ""])
	choreography.append([WAIT, 0.75])
	choreography.append([MOVE_TO, Vector2(30, 191), 0.5, "walk_left"])
	choreography.append([EXIT])
	
func custom_actions(action_name, args):
	match action_name:
		_:
			pass
