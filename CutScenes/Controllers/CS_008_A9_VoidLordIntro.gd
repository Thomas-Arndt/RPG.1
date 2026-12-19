extends "res://CutScenes/Controllers/CutSceneController.gd"

const voidlord_scene = preload("res://Enemies/Bosses/VoidLord.tscn")
const portal_scene = preload("res://World/Portals/Portal.tscn")
const bat_scene = preload("res://Enemies/Bat.tscn")

var bat1 = null
var bat2 = null

func package_choreography():
	var player_pos = get_tree().get_nodes_in_group("Player")[0].global_position
	register_actor("player", {"is_player": true})
	register_actor("voidlord", {"reference": voidlord_scene})
	register_actor("portal", {"reference": portal_scene})
	c_enter("player", player_pos)
	c_wait(0.75)
	c_hop_up("player")
	c_hop_down("player")
	c_custom("SET_DISPLACEMENT")
	c_custom("MOVE_CAMERA", [0.2])
	c_custom("spawn_bats")
	c_enter("portal", Vector2(561, -595))
	c_wait(1.5)
	c_enter("voidlord", Vector2(561, -595))
	c_wait(0.15)
	c_close_portal("portal")
	c_wait(1)
	c_custom("VOIDLORD_HOP_UP")
	c_custom("VOIDLORD_HOP_DOWN")
	c_wait(0.75)
	c_dialogue(["**Gasp!** It's worse here than I thought!!"], "")
	c_move_to("voidlord", Vector2(503, -598), 0.5, "walk")
	c_custom("EXPLODE")
	c_custom("BAT_ONE_DIE")
	c_wait(0.25)
	c_flip_sprite("voidlord", 1)
	c_wait(0.25)
	c_dialogue(["You there! You shouldn't be here!"], "")
	c_wait(0.75)
	c_move_to("voidlord", Vector2(619, -598), 0.8, "walk")
	c_custom("EXPLODE")
	c_custom("BAT_TWO_DIE")
	c_dialogue([
		"This is bad...",
		"EEK! And even worse, I've been spotted! Don't mind me. I'm just a figment of your imagination."
	], "")
	c_wait(0.5)
	c_open_portal("portal")
	c_wait(1.25)
	c_move_to("voidlord", Vector2(561, -595), 0.5, "walk")
	c_exit("voidlord")
	c_wait(1.25)
	c_close_portal("portal")
	c_wait(2.0)
	c_exit("portal")
	c_custom("REVERT_DISPLACEMENT")
	c_custom("MOVE_CAMERA", [0.2])
	c_wait(0.75)
	c_release("player")
	c_release_player()

func custom_actions(action_name, args):
	match action_name:
		"SET_DISPLACEMENT":
			displacement = (get_node("/root/Game/A9/YSort/NPCs/VoidLordPosition").global_position - actors["player"].global_position) * .75
			run_cut_scene()
		"REVERT_DISPLACEMENT":
			displacement = -displacement
			run_cut_scene()
		"MOVE_CAMERA":
			var player = get_tree().get_nodes_in_group("Player")[0]
			var remote_transform = player.get_node("RemoteTransform2D")
			tween.interpolate_property(remote_transform, "position", remote_transform.position, remote_transform.position + displacement, args[0], Tween.TRANS_LINEAR, Tween.EASE_IN)
			is_acting = true
			tween.start()
		"spawn_bats":
			bat1 = bat_scene.instance()
			bat1.state_machine_paused = true
			bat1.global_position = Vector2(500, -600)
			get_tree().get_nodes_in_group("Mobs")[0].add_child(bat1)
			bat2 = bat_scene.instance()
			bat2.state_machine_paused = true
			bat2.global_position = Vector2(620, -600)
			get_tree().get_nodes_in_group("Mobs")[0].add_child(bat2)
			run_cut_scene()
		"VOIDLORD_HOP_UP":
			var vl = actors["voidlord"]
			tween.interpolate_property(vl.green_sprite_full, "position", Vector2(0, -46), Vector2(0, -57), 0.2, Tween.TRANS_CUBIC, Tween.EASE_OUT)
			is_acting = true
			tween.start()
		"VOIDLORD_HOP_DOWN":
			var vl = actors["voidlord"]
			tween.interpolate_property(vl.green_sprite_full, "position", Vector2(0, -57), Vector2(0, -46), 0.2, Tween.TRANS_CUBIC, Tween.EASE_OUT)
			is_acting = true
			tween.start()
		"EXPLODE":
			var vl = actors["voidlord"]
			vl.anim_player.play("explode")
			yield(vl.anim_player, "animation_finished")
			vl.anim_player.play("exploding")
			yield(vl.anim_player, "animation_finished")
			vl.anim_player.play("implode")
			yield(vl.anim_player, "animation_finished")
			run_cut_scene()
		"BAT_ONE_DIE":
			if bat1 != null:
				bat1.leave_dimension()
			run_cut_scene()
		"BAT_TWO_DIE":
			if bat2 != null:
				bat2.leave_dimension()
			run_cut_scene()
