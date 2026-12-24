extends "res://CutScenes/Controllers/CutSceneController.gd"

const brynn_scene = preload("res://NPC/NPCs/ElderBrynn.tscn")
const hut_door = Vector2(238, 110)
const just_outside = Vector2(238, 125)

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position

	register_actor("player", {"is_player": true})
	register_actor("brynn", {"reference": brynn_scene})

	c_enter("player", player_pos)
	c_enter("brynn", hut_door)
	c_custom("DISABLE_COLLISION")
	c_move_to("brynn", just_outside, 0.5, "walk_down")
	c_wait(0.3)

	c_move_camera("player", just_outside, 0.6)
	c_wait(0.3)

	c_dialogue(["Well done! You've driven them off. Come speak with me inside — we have much to discuss."], "Elder Brynn")
	c_wait(0.3)

	c_return_camera(0.6)
	c_custom("RESET_CAMERA")
	c_move_to("brynn", hut_door, 0.5, "walk_up")
	c_exit("brynn")

	c_release_player()
	c_release("player")

func custom_actions(action_name, _args):
	match action_name:
		"DISABLE_COLLISION":
			if actors.has("brynn") and actors["brynn"] != null:
				actors["brynn"].collision_layer = 0
				actors["brynn"].collision_mask = 0
			run_cut_scene()
		"RESET_CAMERA":
			set_camera_position(Vector2.ZERO)

