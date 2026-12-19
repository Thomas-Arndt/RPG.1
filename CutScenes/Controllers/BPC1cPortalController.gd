extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	register_actor("portal", {"reference": actor_reference})
	c_pause_for_dialogue()
	c_pause_for_dialogue()
	c_pause_for_dialogue()
	c_wait(0.5)
	c_enter("portal", Vector2(0, -85))
	c_pause_for_dialogue()
	c_wait(2.0)
	c_close_portal("portal")
	c_wait(2.0)
	c_exit("portal")
