extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	register_actor("player", {"reference": actor_reference})
	c_custom("fade_in")
	c_wait(1)
	c_dialogue(["..."], WorldStats.player_name)
	c_enter("player", Vector2(-20, 0))
	c_move_to("player", Vector2(160, 80), 5, "spin_down")
	c_wait(1)
	c_dialogue([
		"...",
		"Where am I?",
		"...",
		"Weird! At first I wasn't, and then I was!",
	], WorldStats.player_name)
	c_wait(1.5)
	c_screen_shake()
	c_dialogue([
		"...",
		"Something's happening...",
	], WorldStats.player_name)
	c_wait(0.75)
	c_custom("disappear")
	c_exit("player")
	c_stop_screen_shake()
	c_wait(0.75)
	c_dialogue([
		"Oh dip! I'm not again...",
		"...",
	], WorldStats.player_name)
	c_custom("change_scene")

func custom_actions(action_name, args):
	match action_name:
		"change_scene":
			SignalBus.emit_signal("scene_link_entered", "res://World/Above/BillsFarm.tscn")
			run_cut_scene()
		"disappear":
			is_acting = true
			tween.interpolate_property(actor, "modulate:a", 1, 0, 2.5, Tween.TRANS_LINEAR, Tween.EASE_IN)
			tween.start()
		"fade_in":
			is_acting = true
			var mask = get_tree().get_nodes_in_group("Mask")[0]
			mask.visible = true
			tween.interpolate_property(mask, "modulate:a", 1, 0, 10, Tween.TRANS_QUART, Tween.EASE_IN)
			tween.start()
