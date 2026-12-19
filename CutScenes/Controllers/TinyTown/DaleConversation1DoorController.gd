extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	register_actor("door", {"path": actor_path})
	c_enter("door", Vector2.ZERO)
	c_pause_for_dialogue()
	c_pause_for_dialogue()
	c_wait(0.5)
	c_custom("OPENDOOR")
	c_pause_for_dialogue()
	c_wait(0.5)
	c_custom("CLOSEDOOR")
	c_release_player()
	c_release("door")

func custom_actions(action_name, args):
	match action_name:
		"OPENDOOR":
			actor.open_door()
			run_cut_scene()
		"CLOSEDOOR":
			actor.close_door()
			run_cut_scene()
