extends "res://CutScenes/Controllers/CutSceneController.gd"

func package_choreography():
	register_actor("voidlord", {"reference": actor_reference})
	c_wait(4)
	c_enter("voidlord", Vector2(561, -595))
	c_wait(1)
	c_custom("HOP_UP")
	c_custom("HOP_DOWN")
	c_wait(0.75)
	c_dialogue([
		"**Gasp!** It's worse here than I thought!!",
	], "")
	c_move_to("voidlord", Vector2(503, -598), 0.5, "walk")
	c_custom("EXPLODE")
	c_wait(0.25)
	c_flip_sprite("voidlord", 1)
	c_wait(0.25)
	c_dialogue([
		"You there! You shouldn't be here!",
	], "")
	c_wait(0.75)
	c_move_to("voidlord", Vector2(619, -598), 0.8, "walk")
	c_custom("EXPLODE")
	c_dialogue([
		"This is bad...",
		"EEK! And even worse, I've been spotted! Don't mind me. I'm just a figment of your imagination."
	], "")
	c_wait(1.75)
	c_move_to("voidlord", Vector2(561, -595), 0.5, "walk")
	c_exit("voidlord")

func custom_actions(action_name, args):
	match action_name:
		"HOP_UP":
			tween.interpolate_property(actor.green_sprite_full, "position", Vector2(0, -46), Vector2(0, -57), 0.2, Tween.TRANS_CUBIC, Tween.EASE_OUT)
			is_acting = true
			tween.start()
		"HOP_DOWN":
			tween.interpolate_property(actor.green_sprite_full, "position", Vector2(0, -57), Vector2(0, -46), 0.2, Tween.TRANS_CUBIC, Tween.EASE_OUT)
			is_acting = true
			tween.start()
		"EXPLODE":
			actor.anim_player.play("explode")
			yield(actor.anim_player, "animation_finished")
			actor.anim_player.play("exploding")
			yield(actor.anim_player, "animation_finished")
			actor.anim_player.play("implode")
			yield(actor.anim_player, "animation_finished")
			run_cut_scene()
