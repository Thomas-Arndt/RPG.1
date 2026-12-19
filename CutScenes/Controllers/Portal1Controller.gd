extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	register_actor("portal", {"reference": actor_reference})
	c_enter("portal", Vector2(80, 670))
	c_custom("initialize")
	c_custom("open_and_hold")
	c_wait(4)
	c_custom("close")
	c_exit("portal")
	c_delete("portal")

func custom_actions(action_name, args):
	match action_name:
		"open_and_hold":
			toggle_visible_on()
			actor.open_and_hold()
			run_cut_scene()
		"close":
			actor.close()
			run_cut_scene()
		"initialize":
			actor.get_parent().move_child(actor, 0)
			actor.match_dimension(WorldStats.DIMENSION)
			run_cut_scene()
