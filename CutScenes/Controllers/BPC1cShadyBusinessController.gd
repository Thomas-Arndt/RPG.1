extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	register_actor("shady", {"reference": actor_reference})
	c_custom("FLIP_SWITCH", ["2", "open"])
	c_enter("shady", Vector2(-48, -20))
	c_wait(1.0)
	c_custom("FLIP_SWITCH", ["1", "open"])
	c_wait(0.75)
	c_dialogue(["Open a door, what's inside?"], "")
	c_wait(0.75)
	c_move_to("shady", Vector2(48, -20), 1.25, "walk_right")
	c_move_to("shady", Vector2(48, -20), 0.01, "idle_down")
	c_wait(0.25)
	c_custom("FLIP_SWITCH", ["2", "close"])
	c_wait(0.75)
	c_dialogue(["Close a door, nothing to hide."], "")
	c_wait(0.75)
	c_screen_shake()
	c_wait(1.5)
	c_stop_screen_shake()
	c_dialogue(["What is that I hear? Something large I fear!"], "")
	c_wait(2.0)
	c_dialogue(["Time for me to go. Please enjoy the show!"], "")
	c_move_to("shady", Vector2(0, -85), 1.0, "walk_left")
	c_exit("shady")
	c_custom("FLIP_SWITCH", ["1", "close"])

func custom_actions(action_name, args):
	match action_name:
		"FLIP_SWITCH":
			SignalBus.emit_signal("event_switch", args[0], args[1])
			run_cut_scene()
