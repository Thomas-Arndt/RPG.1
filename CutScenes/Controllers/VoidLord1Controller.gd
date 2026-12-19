extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	register_actor("voidlord", {"reference": actor_reference})
	c_wait(3)
	c_enter("voidlord", Vector2(80, 670))
	c_custom("initialize")
	c_custom("monitorable_off")
	c_seek_player("voidlord", Vector2(80, 670), 100, 1, "walk")
	c_dialogue(["Hello!"], "")
	c_dialogue([
		"I am Blib.",
		"Do NOT be alarmed.",
		"IGNORE ME!"
	], "Blib")
	c_wait(1)
	c_dialogue(["All of this energy!"], "Blib")
	c_wait(0.75)
	c_flip_sprite("voidlord", -1)
	c_wait(0.75)
	c_flip_sprite("voidlord", 1)
	c_wait(0.35)
	c_dialogue(["I mUsT hAvE iT!!!"], "Blib")
	c_custom("set_detection_zones")
	c_release_player()
	c_custom("monitorable_on")
	c_release("voidlord")

func custom_actions(action_name, args):
	match action_name:
		"monitorable_on":
			actor.wander_controller.monitorable_on()
			run_cut_scene()
		"monitorable_off":
			actor.wander_controller.monitorable_off()
			run_cut_scene()
		"initialize":
			actor.is_red = false
			actor.spawn_with_cutscene = true
			actor.match_dimension(WorldStats.DIMENSION)
			run_cut_scene()
		"set_detection_zones":
			actor.wander_controller.add_detection_zone(Vector2(-150, -86))
			actor.wander_controller.add_detection_zone(Vector2(0, -86))
			actor.wander_controller.add_detection_zone(Vector2(150, -86))
			actor.wander_controller.add_detection_zone(Vector2(-150, 72))
			actor.wander_controller.add_detection_zone(Vector2(0, 72))
			actor.wander_controller.add_detection_zone(Vector2(150, 72))
			actor.wander_controller.update_target_position()
			run_cut_scene()
