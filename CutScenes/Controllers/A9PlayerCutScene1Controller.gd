extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	register_actor("player", {"is_player": true})
	c_enter("player", get_tree().get_nodes_in_group("Player")[0].global_position)
	c_wait(0.75)
	c_hop_up("player")
	c_hop_down("player")
	c_custom("SET_DISPLACEMENT")
	c_custom("MOVE_CAMERA", [0.2])
	c_pause_for_dialogue()
	c_pause_for_dialogue()
	c_pause_for_dialogue()
	c_wait(5.5)
	c_custom("REVERT_DISPLACEMENT")
	c_custom("MOVE_CAMERA", [0.2])
	c_wait(0.75)
	c_release("player")
	c_release_player()

func custom_actions(action_name, args):
	match action_name:
		"SET_DISPLACEMENT":
			displacement = (get_node("/root/Game/A9/YSort/NPCs/VoidLordPosition").global_position - (actor.global_position)) *.75
			run_cut_scene()
		"REVERT_DISPLACEMENT":
			displacement = -displacement
			run_cut_scene()
		"MOVE_CAMERA":
			var player = get_tree().get_nodes_in_group("Player")[0]
			var remote_transform : RemoteTransform2D = player.get_node("RemoteTransform2D")
			tween.interpolate_property(remote_transform, "position", remote_transform.position, remote_transform.position + displacement, args[0], Tween.TRANS_LINEAR, Tween.EASE_IN)
			is_acting = true
			tween.start()
